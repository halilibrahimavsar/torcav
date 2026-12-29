import 'package:torcav/core/utils/local_number.dart';
import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../features/ai/data/stores/device_label_override_store.dart';
import '../../../../features/ai/domain/services/device_classifier.dart';
import '../../data/stores/device_nickname_store.dart';
import '../../domain/entities/host_scan_result.dart';
import '../../domain/entities/host_trust_assessment.dart';
import '../../domain/entities/service_fingerprint.dart';
import '../../domain/services/host_trust_classifier.dart';
import 'host_trust_badge.dart';
import 'package:torcav/core/theme/semantic_colors.dart';
import 'port_scan_panel.dart';

class HostDeviceCard extends StatefulWidget {
  final HostScanResult host;

  /// This phone itself — named as such instead of by its address.
  final bool isSelf;

  const HostDeviceCard({super.key, required this.host, this.isSelf = false});

  @override
  State<HostDeviceCard> createState() => _HostDeviceCardState();
}

class _HostDeviceCardState extends State<HostDeviceCard> {
  bool _isExpanded = false;

  final _overrideStore = getIt<DeviceLabelOverrideStore>();
  final _nicknameStore = getIt<DeviceNicknameStore>();
  String? _customLabel;
  String? _nickname;

  /// What a port scan run from this card found; null until one finished.
  List<ServiceFingerprint>? _scanned;

  /// The host as the card knows it now: the sweep's data plus that scan.
  HostScanResult get _host {
    final scanned = _scanned;
    if (scanned == null) return widget.host;
    return widget.host.copyWith(
      services: scanned,
      portsChecked: true,
      exposureScore: (scanned.length * 7).toDouble().clamp(0, 100),
    );
  }

  @override
  void initState() {
    super.initState();
    _readNames();
  }

  @override
  void didUpdateWidget(HostDeviceCard old) {
    super.didUpdateWidget(old);
    if (old.host.identity != widget.host.identity) {
      _customLabel = null;
      _readNames();
    }
  }

  void _readNames() {
    final id = widget.host.identity;
    _nickname = id == null ? null : _nicknameStore.get(id);
    _loadOverride();
  }

  Future<void> _showNicknameDialog(BuildContext context) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _NicknameDialog(initial: _nickname),
    );
    final id = widget.host.identity;
    if (result == null || id == null) return;
    await _nicknameStore.set(id, result);
    if (mounted) {
      setState(() => _nickname = _nicknameStore.get(id));
    }
  }

  Future<void> _loadOverride() async {
    final id = widget.host.identity;
    if (id == null) return;
    final label = await _overrideStore.get(id);
    if (label != null && mounted) setState(() => _customLabel = label);
  }

  Future<void> _showLabelPicker(BuildContext context) async {
    final scheme = Theme.of(context).colorScheme;
    final picked = await showDialog<String>(
      context: context,
      builder:
          (ctx) => SimpleDialog(
            backgroundColor: scheme.surfaceContainerHigh,
            title: Text(
              context.l10n.setDeviceType,
              style: GoogleFonts.schibstedGrotesk(
                fontSize: 12,
                color: scheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              for (final category in DeviceFeatureExtractor.deviceCategories)
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(ctx, category),
                  child: Text(
                    context.translateDeviceType(category),
                    style: GoogleFonts.schibstedGrotesk(
                      color:
                          category == (_customLabel ?? widget.host.deviceType)
                              ? scheme.primary
                              : scheme.onSurface,
                      fontSize: 14,
                      fontWeight:
                          category == (_customLabel ?? widget.host.deviceType)
                              ? FontWeight.bold
                              : FontWeight.normal,
                    ),
                  ),
                ),
              SimpleDialogOption(
                onPressed: () => Navigator.pop(ctx, '__clear__'),
                child: Text(
                  context.l10n.resetToAiLabel,
                  style: GoogleFonts.schibstedGrotesk(
                    color: scheme.error,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
    );
    final id = widget.host.identity;
    if (picked == null || id == null) return;
    if (picked == '__clear__') {
      await _overrideStore.remove(id);
      if (mounted) setState(() => _customLabel = null);
    } else {
      await _overrideStore.set(id, picked);
      if (mounted) setState(() => _customLabel = picked);
    }
  }

  /// The card's accent follows the badge, so the two never disagree.
  Color getRiskColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return switch (const HostTrustClassifier().classify(_host).level) {
      HostTrustLevel.risky => scheme.error,
      HostTrustLevel.caution => context.semantic.warning,
      HostTrustLevel.safe => scheme.tertiary,
      HostTrustLevel.unchecked => scheme.outline,
    };
  }

  /// The user's own nickname, then "This phone", the device's own hostname,
  /// then its address and kind.
  String _title(BuildContext context) {
    if (_nickname != null) return _nickname!;
    if (widget.isSelf) return context.l10n.deviceThisPhone;
    if (widget.host.hostName.isNotEmpty) return widget.host.hostName;
    return '${widget.host.ip} (${context.translateDeviceType(_customLabel ?? widget.host.deviceType)})';
  }

  IconData get _deviceIcon {
    if (widget.isSelf) return Icons.smartphone_rounded;
    final type = widget.host.deviceType.toLowerCase();
    if (type.contains('router') || type.contains('gateway')) {
      return Icons.router_rounded;
    }
    if (type.contains('smart tv')) {
      return Icons.tv_rounded;
    }
    if (type.contains('audio') || type.contains('speaker')) {
      return Icons.speaker_group_rounded;
    }
    if (type.contains('printer')) {
      return Icons.print_rounded;
    }
    if (type.contains('workstation')) {
      return Icons.computer_rounded;
    }
    if (type.contains('mobile') || type.contains('phone')) {
      return Icons.smartphone_rounded;
    }
    if (type.contains('nas') || type.contains('storage')) {
      return Icons.dns_rounded;
    }

    final name = widget.host.hostName.toLowerCase();
    final vendor = widget.host.vendor.toLowerCase();
    if (name.contains('phone') ||
        name.contains('android') ||
        name.contains('iphone')) {
      return Icons.smartphone_rounded;
    }
    if (name.contains('tablet') || name.contains('ipad')) {
      return Icons.tablet_mac_rounded;
    }
    if (name.contains('laptop') ||
        name.contains('macbook') ||
        vendor.contains('apple')) {
      return Icons.laptop_chromebook_rounded;
    }
    return Icons.settings_input_component_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final riskColor = getRiskColor(context);
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: NeonCard(
        glowColor: riskColor,
        glowIntensity: 0.08,
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header Row ──
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: riskColor.withValues(alpha: 0.1),
                    border: Border.all(color: riskColor.withValues(alpha: 0.2)),
                  ),
                  child: Icon(_deviceIcon, color: riskColor, size: 20),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              _title(context),
                              style: GoogleFonts.schibstedGrotesk(
                                color: scheme.onSurface,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (widget.host.isGateway) ...[
                            const SizedBox(width: 6),
                            _Badge(
                              label: context.l10n.gatewayCaps,
                              color: scheme.tertiary,
                            ),
                          ],
                          if (widget.host.deviceType != 'Unknown') ...[
                            const SizedBox(width: 6),
                            _Badge(
                              label: context.l10n.identifiedCaps,
                              color: scheme.primary,
                            ),
                          ],
                          if (widget.host.isAiClassified) ...[
                            const SizedBox(width: 6),
                            const _AiBadge(),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            widget.host.ip,
                            style: GoogleFonts.shareTechMono(
                              color: scheme.primary.withValues(alpha: 0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // Without a way to tell this device apart, there
                          // is nothing to pin a type to.
                          if (widget.host.identity != null ||
                              widget.host.deviceType != 'Unknown') ...[
                            Text(
                              ' • ',
                              style: TextStyle(
                                color: scheme.onSurface.withValues(alpha: 0.3),
                              ),
                            ),
                            GestureDetector(
                              onTap:
                                  widget.host.identity == null
                                      ? null
                                      : () => _showLabelPicker(context),
                              child: Text(
                                context.translateDeviceType(
                                  _customLabel ?? widget.host.deviceType,
                                ),
                                style: context.type.caption.copyWith(
                                  color:
                                      _customLabel != null
                                          ? scheme.tertiary
                                          : scheme.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (widget.host.identity != null) ...[
                              const SizedBox(width: 4),
                              GestureDetector(
                                onTap: () => _showLabelPicker(context),
                                child: Icon(
                                  Icons.edit_rounded,
                                  size: 12,
                                  color: scheme.onSurface.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                _RiskIndicator(score: _host.exposureScore),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 1,
              width: double.infinity,
              color: scheme.onSurface.withValues(alpha: 0.1),
            ),
            const SizedBox(height: 12),

            // ── Footer Row ──
            Row(
              children: [
                _TechDetail(
                  label:
                      widget.host.mac == '00:00:00:00:00:00'
                          ? context.l10n.unknownMacRestricted
                          : widget.host.mac.toUpperCase(),
                  icon: Icons.fingerprint_rounded,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                if (widget.host.vendor.isNotEmpty) ...[
                  Expanded(
                    child: _TechDetail(
                      label: context.translateVendor(widget.host.vendor),
                      icon: Icons.factory_rounded,
                      color: scheme.secondary,
                    ),
                  ),
                ] else
                  const Spacer(),
                if (_host.services.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  _PortsCountBadge(
                    count: _host.services.length,
                    color: riskColor,
                  ),
                ],
                const SizedBox(width: 8),
                HostTrustBadge(
                  assessment: const HostTrustClassifier().classify(_host),
                ),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.5),
                  size: 20,
                ),
              ],
            ),

            // ── Expanded Port Scan Section ──
            if (_isExpanded) ...[
              const SizedBox(height: 16),
              const NeonDivider(height: 0.5),
              if (widget.host.identity != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => _showNicknameDialog(context),
                    icon: const Icon(
                      Icons.drive_file_rename_outline_rounded,
                      size: 18,
                    ),
                    label: Text(
                      _nickname == null
                          ? context.l10n.deviceNicknameAdd
                          : context.l10n.deviceNicknameEdit,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              PortScanPanel(
                ip: widget.host.ip,
                initialServices: _host.services,
                onScanned: (services) => setState(() => _scanned = services),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Shared sub-widgets ────────────────────────────────────────────

/// Owns its controller so it outlives the dialog's exit animation; the
/// result is the new name, '' to clear, or null when cancelled.
class _NicknameDialog extends StatefulWidget {
  final String? initial;
  const _NicknameDialog({required this.initial});

  @override
  State<_NicknameDialog> createState() => _NicknameDialogState();
}

class _NicknameDialogState extends State<_NicknameDialog> {
  late final _controller = TextEditingController(text: widget.initial ?? '');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.deviceNicknameDialogTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: DeviceNicknameStore.maxLength,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(hintText: context.l10n.deviceNicknameHint),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        if (widget.initial != null)
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: Text(context.l10n.deviceNicknameClear),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(context.l10n.save),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: context.type.label.copyWith(
          fontWeight: FontWeight.w900,
          color: color,
        ),
      ),
    );
  }
}

class _AiBadge extends StatelessWidget {
  const _AiBadge();

  @override
  Widget build(BuildContext context) {
    final tertiary = Theme.of(context).colorScheme.tertiary;
    return NeonGlowBox(
      glowColor: tertiary,
      minOpacity: 0.1,
      maxOpacity: 0.3,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              tertiary.withValues(alpha: 0.2),
              tertiary.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: tertiary.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_awesome_rounded, size: 8, color: tertiary),
            const SizedBox(width: 4),
            Text(
              context.l10n.aiBadgeLabel,
              style: context.type.label.copyWith(
                fontWeight: FontWeight.w900,
                color: tertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PortsCountBadge extends StatelessWidget {
  final int count;
  final Color color;
  const _PortsCountBadge({required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        context.l10n.portsCountLabel(count),
        style: context.type.label.copyWith(
          color: color,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _RiskIndicator extends StatelessWidget {
  final double score;
  const _RiskIndicator({required this.score});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color =
        score > 7
            ? scheme.error
            : (score > 3 ? scheme.outline : scheme.tertiary);
    return Column(
      children: [
        NeonText(
          score.fixed(1),
          style: GoogleFonts.schibstedGrotesk(
            color: color,
            fontWeight: FontWeight.w900,
            fontSize: 16,
          ),
          glowColor: color,
          glowRadius: 4,
        ),
        Text(
          context.l10n.riskLabel,
          style: context.type.caption.copyWith(
            color: color.withValues(alpha: 0.7),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _TechDetail extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _TechDetail({
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color.withValues(alpha: 0.6)),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: GoogleFonts.schibstedGrotesk(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
