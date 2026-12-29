import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/errors/failure_labels.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/notifications/app_notifier.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/prominent_disclosure_dialog.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../ai/data/stores/device_label_override_store.dart';
import '../../../app_shell/presentation/pages/tab_scroll_inset.dart';
import '../../data/stores/device_nickname_store.dart';
import '../../domain/entities/host_scan_result.dart';
import '../../domain/entities/host_trust_assessment.dart';
import '../../domain/services/host_trust_classifier.dart';
import '../bloc/network_scan_bloc.dart';
import '../device_identity.dart';
import '../lan_target.dart';
import '../widgets/device_sheets.dart';

/// "Who is on my Wi-Fi?" — a count, the ones nobody has explained yet, and
/// the ones already known.
///
/// Subnets, scan profiles and risk scores live in the network map tool; a
/// person asking this question needs none of them.
class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NetworkScanBloc>(
      create: (_) => getIt<NetworkScanBloc>(),
      child: const _DevicesView(),
    );
  }
}

class _DevicesView extends StatefulWidget {
  const _DevicesView();

  @override
  State<_DevicesView> createState() => _DevicesViewState();
}

class _DevicesViewState extends State<_DevicesView> {
  final _nicknames = getIt<DeviceNicknameStore>();
  final _types = getIt<DeviceLabelOverrideStore>();

  /// What the user told us, by device identity.
  final _notes = <String, DeviceNote>{};
  String? _selfIp;
  String? _ssid;

  /// The address the user is hunting by switching a suspect off, until the
  /// next scan answers.
  String? _hunted;

  @override
  void initState() {
    super.initState();
    // Once the user has agreed to scanning, the tab answers by itself.
    if (getIt<AppSettingsStore>().value.lanScanConsentGiven) {
      WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_scan()));
    }
  }

  Future<void> _scan() async {
    if (!mounted) return;
    final bloc = context.read<NetworkScanBloc>();
    // Re-read every time: the phone may have changed networks since.
    final target = await LanTarget.detect() ?? LanTarget.fallback;
    unawaited(_readSelf());
    if (!bloc.isClosed) bloc.add(StartNetworkScan(target: target));
  }

  Future<void> _readSelf() async {
    try {
      final info = getIt<NetworkInfo>();
      final ip = await info.getWifiIP();
      final ssid = await info.getWifiName();
      if (!mounted) return;
      setState(() {
        _selfIp = ip;
        _ssid = ssid?.replaceAll('"', '');
      });
    } catch (_) {
      // The list only loses "This phone" and the network's name.
    }
  }

  Future<void> _readNotes(List<HostScanResult> hosts) async {
    final notes = <String, DeviceNote>{};
    for (final host in hosts) {
      final id = host.identity;
      if (id == null) continue;
      notes[id] = (name: _nicknames.get(id), type: await _types.get(id));
    }
    if (mounted) setState(() => _notes.addAll(notes));
  }

  DeviceIdentity _identify(HostScanResult host) {
    final id = host.identity;
    return DeviceIdentity(
      host,
      note: (id == null ? null : _notes[id]) ?? (name: null, type: null),
      isSelf: host.ip == _selfIp,
    );
  }

  Future<void> _onState(BuildContext context, NetworkScanState state) async {
    if (state is NetworkScanConsentRequired) {
      final accepted = await _askConsent(context);
      if (context.mounted) {
        context.read<NetworkScanBloc>().add(AcknowledgeLegalRisk(accepted));
      }
      return;
    }
    if (state is! NetworkScanLoaded) return;
    unawaited(_readNotes(state.hosts));
    if (state.isScanning) return;

    final hunted = _hunted;
    if (hunted != null) {
      _hunted = null;
      final gone = state.hosts.every((h) => h.ip != hunted);
      AppNotifier.info(
        gone
            ? context.l10n.deviceFindGone(hunted)
            : context.l10n.deviceFindStill(hunted),
        duration: const Duration(seconds: 8),
      );
    } else if (state.newDevices.isNotEmpty) {
      final count = state.newDevices.length;
      AppNotifier.info(
        count == 1
            ? context.l10n.newDeviceFound(state.newDevices.first.ip)
            : context.l10n.newDevicesFound(count),
      );
    }
  }

  Future<bool> _askConsent(BuildContext context) async {
    final l10n = context.l10n;
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder:
              (ctx) => ProminentDisclosureDialog(
                title: l10n.networkAuditConsentTitle,
                description: l10n.networkAuditConsentDesc,
                icon: Icons.devices_other_rounded,
                privacyPoints: [
                  l10n.consentScanNodes,
                  l10n.consentFingerprint,
                  l10n.consentIdentifyVulns,
                  l10n.consentConfirmAuth,
                ],
                actionLabel: l10n.iUnderstand,
                onAccept: () => Navigator.of(ctx).pop(true),
                onCancel: () => Navigator.of(ctx).pop(false),
              ),
        ) ??
        false;
  }

  // ── What the user can say about a device ──────────────────────────────

  Future<void> _ask(DeviceIdentity device) async {
    if (!device.canBeNamed) {
      if (await showFindDeviceSheet(context, device)) {
        _hunted = device.host.ip;
        await _scan();
      }
      return;
    }
    final answer = await askWhatDeviceIs(context, device);
    if (!mounted) return;
    switch (answer) {
      case DeviceKindAnswer(:final kind):
        await _saveKind(device, kind);
      case DeviceNameAnswer():
        await _rename(device);
      case null:
        break;
    }
  }

  Future<void> _saveKind(DeviceIdentity device, DeviceKind kind) async {
    final id = device.host.identity!;
    final before = await _types.get(id);
    await _types.set(id, kind.type);
    await _readNotes([device.host]);
    if (!mounted) return;
    final l10n = context.l10n;
    AppNotifier.success(
      l10n.deviceSavedAs(context.translateDeviceType(kind.type)),
      action: SnackBarAction(
        label: l10n.oneTapUndo,
        onPressed: () async {
          before == null
              ? await _types.remove(id)
              : await _types.set(id, before);
          await _readNotes([device.host]);
        },
      ),
    );
  }

  Future<void> _rename(DeviceIdentity device) async {
    final name = await askDeviceName(context, initial: device.note.name);
    if (name == null) return;
    await _nicknames.set(device.host.identity!, name);
    await _readNotes([device.host]);
  }

  Future<void> _openDetails(DeviceIdentity device) async {
    final action = await showDeviceDetails(context, device);
    if (!mounted) return;
    switch (action) {
      case DeviceDetailAction.rename:
        await _rename(device);
      case DeviceDetailAction.changeKind:
        final answer = await askWhatDeviceIs(context, device);
        if (!mounted) return;
        if (answer is DeviceKindAnswer) await _saveKind(device, answer.kind);
        if (answer is DeviceNameAnswer) await _rename(device);
      case null:
        break;
    }
  }

  // ── Layout ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocConsumer<NetworkScanBloc, NetworkScanState>(
        listener: _onState,
        builder: (context, state) {
          return SafeArea(
            bottom: false,
            child: RefreshIndicator(
              onRefresh: _scan,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  24,
                  20,
                  24,
                  TabScrollInset.of(context),
                ),
                children: _children(context, state),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _children(BuildContext context, NetworkScanState state) {
    final l10n = context.l10n;
    switch (state) {
      case NetworkScanLoaded():
        return _list(context, l10n, state);
      case NetworkScanLoading():
        return [
          _Heading(title: l10n.devicesLooking, body: l10n.interrogatingSubnet),
          const SizedBox(height: 20),
          const LinearProgressIndicator(),
        ];
      case NetworkScanError(:final messageKey):
        return [
          _Heading(
            title: l10n.devicesCouldNotLook,
            body: FailureLabels.forKey(l10n, messageKey),
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _scan, child: Text(l10n.retry)),
        ];
      default:
        return [
          _Heading(title: l10n.devicesIntroTitle, body: l10n.devicesIntroBody),
          const SizedBox(height: 20),
          FilledButton(
            key: const ValueKey('devices-intro-scan'),
            onPressed: _scan,
            child: Text(l10n.devicesIntroCta),
          ),
        ];
    }
  }

  List<Widget> _list(
    BuildContext context,
    AppLocalizations l10n,
    NetworkScanLoaded state,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final devices = state.hosts.map(_identify).toList();
    // Judged only on the finished scan: names arrive after a device is first
    // seen, and one that is about to introduce itself is not a stranger.
    final strangers =
        state.isScanning
            ? const <DeviceIdentity>[]
            : devices.where((d) => !d.isRecognised).toList();
    final known =
        state.isScanning
            ? devices
            : devices.where((d) => d.isRecognised).toList();
    int rank(DeviceIdentity d) => d.isSelf ? 0 : (d.host.isGateway ? 1 : 2);
    known.sort((a, b) => rank(a).compareTo(rank(b)));

    final at = state.scanStartedAt;
    final when =
        state.isScanning || at == null
            ? l10n.devicesStillLooking
            : _ssid == null || _ssid!.isEmpty
            ? l10n.devicesScannedAgo(RelativeTime.format(l10n, at))
            : l10n.devicesScannedOn(_ssid!, RelativeTime.format(l10n, at));

    return [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _Heading(
              title: l10n.devicesOnNetworkCount(devices.length),
              body: when,
            ),
          ),
          const SizedBox(width: 12),
          _RescanButton(scanning: state.isScanning, onTap: _scan),
        ],
      ),
      if (Platform.isIOS) ...[
        const SizedBox(height: 16),
        Text(
          l10n.iosLanDiscoveryLimited,
          style: context.type.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
      if (strangers.isNotEmpty) ...[
        const SizedBox(height: 24),
        _Strangers(devices: strangers, onAsk: _ask),
      ],
      if (known.isNotEmpty) ...[
        const SizedBox(height: 24),
        if (!state.isScanning)
          Semantics(
            header: true,
            child: Text(
              l10n.devicesKnownTitle,
              style: context.type.title.copyWith(color: scheme.onSurface),
            ),
          ),
        for (final d in known)
          _KnownDevice(
            key: ValueKey(d.host.ip),
            device: d,
            onTap: () => _openDetails(d),
          ),
      ],
      if (strangers.isNotEmpty) ...[
        const SizedBox(height: 20),
        Text(
          l10n.devicesStrangerAdvice,
          style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    ];
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            key: const ValueKey('devices-title'),
            style: context.type.display.copyWith(color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _RescanButton extends StatelessWidget {
  const _RescanButton({required this.scanning, required this.onTap});

  final bool scanning;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IconButton(
      key: const ValueKey('devices-rescan'),
      tooltip: context.l10n.devicesRescan,
      onPressed: scanning ? null : onTap,
      style: IconButton.styleFrom(
        minimumSize: const Size(48, 48),
        backgroundColor: scheme.surfaceContainer,
        foregroundColor: scheme.onSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      icon:
          scanning
              ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: scheme.onSurface,
                ),
              )
              : const Icon(Icons.refresh_rounded),
    );
  }
}

/// The devices nobody has explained yet, each with the one thing to do
/// about it.
class _Strangers extends StatelessWidget {
  const _Strangers({required this.devices, required this.onAsk});

  final List<DeviceIdentity> devices;
  final Future<void> Function(DeviceIdentity device) onAsk;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.devicesUnknownCount(devices.length),
            style: context.type.title.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 6),
          for (final d in devices)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(child: _NameAndDetail(device: d)),
                  const SizedBox(width: 12),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      minimumSize: const Size(64, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () => unawaited(onAsk(d)),
                    child: Text(
                      d.canBeNamed ? l10n.deviceAskCta : l10n.deviceFindShort,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _NameAndDetail extends StatelessWidget {
  const _NameAndDetail({required this.device});

  final DeviceIdentity device;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final detail = device.subtitle(context);
    final level = const HostTrustClassifier().classify(device.host).level;
    final risky =
        level == HostTrustLevel.risky || level == HostTrustLevel.caution;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          device.title(context),
          style: context.type.section.copyWith(color: scheme.onSurface),
        ),
        if (detail.isNotEmpty)
          Text(
            detail,
            style: context.type.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        if (risky)
          Text(
            context.l10n.deviceNeedsLook,
            style: context.type.bodySmall.copyWith(
              color: context.semantic.of(
                level == HostTrustLevel.risky
                    ? SemanticTone.critical
                    : SemanticTone.warning,
              ),
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class _KnownDevice extends StatelessWidget {
  const _KnownDevice({super.key, required this.device, required this.onTap});

  final DeviceIdentity device;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 58),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Row(
            children: [
              Icon(device.icon, size: 24, color: scheme.onSurface),
              const SizedBox(width: 16),
              Expanded(child: _NameAndDetail(device: device)),
            ],
          ),
        ),
      ),
    );
  }
}
