import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';
import '../../data/stores/device_nickname_store.dart';
import '../../domain/entities/host_scan_result.dart';
import '../../domain/services/host_trust_classifier.dart';
import '../device_identity.dart';
import 'host_trust_badge.dart';
import 'port_scan_panel.dart';

/// The user's answer to "what is this?": one of the six kinds, or "let me
/// type it".
sealed class DeviceAnswer {
  const DeviceAnswer();
}

class DeviceKindAnswer extends DeviceAnswer {
  const DeviceKindAnswer(this.kind);

  final DeviceKind kind;
}

class DeviceNameAnswer extends DeviceAnswer {
  const DeviceNameAnswer();
}

/// "What is ESP_4F21?" — six kinds and a free name.
Future<DeviceAnswer?> askWhatDeviceIs(
  BuildContext context,
  DeviceIdentity device,
) {
  final l10n = context.l10n;
  return showPlainSheet<DeviceAnswer>(
    context,
    title: l10n.deviceAskTitle(device.title(context)),
    message: l10n.deviceAskBody,
    children: (sheetContext) {
      final scheme = Theme.of(sheetContext).colorScheme;
      Widget option(DeviceKind kind) => Expanded(
        child: Semantics(
          button: true,
          child: Material(
            color: scheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: ValueKey('device-kind-${kind.name}'),
              onTap:
                  () => Navigator.of(sheetContext).pop(DeviceKindAnswer(kind)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(kind.icon, size: 26, color: scheme.onSurface),
                    const SizedBox(height: 10),
                    Text(
                      sheetContext.translateDeviceType(kind.type),
                      style: sheetContext.type.section.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      const kinds = DeviceKind.values;
      return [
        for (var i = 0; i < kinds.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  option(kinds[i]),
                  const SizedBox(width: 8),
                  option(kinds[i + 1]),
                ],
              ),
            ),
          ),
        TextButton(
          onPressed:
              () => Navigator.of(sheetContext).pop(const DeviceNameAnswer()),
          child: Text(l10n.deviceAskOther),
        ),
      ];
    },
  );
}

/// A device nothing can be pinned to: how to find out which one it is.
/// Resolves to true when the user has switched their suspect off.
Future<bool> showFindDeviceSheet(
  BuildContext context,
  DeviceIdentity device,
) async {
  final l10n = context.l10n;
  final go = await showPlainSheet<bool>(
    context,
    title: l10n.deviceFindTitle,
    message: l10n.deviceFindBody,
    children:
        (sheetContext) => [
          FilledButton(
            key: const ValueKey('device-find-rescan'),
            onPressed: () => Navigator.of(sheetContext).pop(true),
            child: Text(l10n.deviceFindCta),
          ),
        ],
  );
  return go ?? false;
}

enum DeviceDetailAction { rename, changeKind }

/// Everything known about one device, and the port check that finds out
/// more.
Future<DeviceDetailAction?> showDeviceDetails(
  BuildContext context,
  DeviceIdentity device,
) {
  final l10n = context.l10n;
  return showPlainSheet<DeviceDetailAction>(
    context,
    title: device.title(context),
    message: device.subtitle(context),
    children:
        (sheetContext) => [
          if (device.canBeNamed && !device.isSelf) ...[
            PlainRow(
              title:
                  device.note.name == null
                      ? l10n.deviceNicknameAdd
                      : l10n.deviceNicknameEdit,
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap:
                  () =>
                      Navigator.of(sheetContext).pop(DeviceDetailAction.rename),
            ),
            if (!device.host.isGateway)
              PlainRow(
                title: l10n.deviceChangeKind,
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap:
                    () => Navigator.of(
                      sheetContext,
                    ).pop(DeviceDetailAction.changeKind),
              ),
          ],
          if (!device.isSelf) _PortCheck(host: device.host),
        ],
  );
}

/// The verdict on the device's open ports, and the scan that produces it.
/// "Not checked" stays "not checked" until somebody looks.
class _PortCheck extends StatefulWidget {
  const _PortCheck({required this.host});

  final HostScanResult host;

  @override
  State<_PortCheck> createState() => _PortCheckState();
}

class _PortCheckState extends State<_PortCheck> {
  late HostScanResult _host = widget.host;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlainRow(
          title: context.l10n.devicePortsTitle,
          subtitle: context.l10n.devicePortsBody,
          divider: false,
          // Under the title: beside it the badge squeezed the sentence into
          // a column one word wide.
          below: Align(
            alignment: AlignmentDirectional.centerStart,
            child: HostTrustBadge(
              assessment: const HostTrustClassifier().classify(_host),
            ),
          ),
        ),
        const SizedBox(height: 8),
        PortScanPanel(
          ip: _host.ip,
          initialServices: _host.services,
          onScanned:
              (services) => setState(() {
                _host = _host.copyWith(
                  services: services,
                  portsChecked: true,
                  exposureScore:
                      (services.length * 7).toDouble().clamp(0, 100).toDouble(),
                );
              }),
        ),
      ],
    );
  }
}

/// Asks for a free-text name. Returns the new name, '' to clear, or null
/// when cancelled.
Future<String?> askDeviceName(BuildContext context, {String? initial}) =>
    showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: initial),
    );

/// Owns its controller so it outlives the dialog's exit animation.
class _NameDialog extends StatefulWidget {
  const _NameDialog({this.initial});

  final String? initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _controller = TextEditingController(text: widget.initial ?? '');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.deviceNicknameDialogTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: DeviceNicknameStore.maxLength,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(hintText: l10n.deviceNicknameHint),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        if (widget.initial != null)
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: Text(l10n.deviceNicknameClear),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
