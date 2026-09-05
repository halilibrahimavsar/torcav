import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'network_scanner_radar.dart';

/// Live status strip while a LAN scan runs: elapsed time, hosts found, rate.
///
/// It used to own the full width of its row. Since the list/map switch moved
/// alongside it, it shares that width — so its metrics flex and ellipsize
/// instead of pushing the row past the screen edge.
class LiveScanBanner extends StatefulWidget {
  const LiveScanBanner({
    super.key,
    required this.startedAt,
    required this.foundCount,
  });

  final DateTime startedAt;
  final int foundCount;

  @override
  State<LiveScanBanner> createState() => _LiveScanBannerState();
}

class _LiveScanBannerState extends State<LiveScanBanner> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _formatElapsed(int seconds) {
    if (seconds < 60) return '${seconds}s';
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m}m ${s}s';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final elapsed = DateTime.now().difference(widget.startedAt).inSeconds;
    final safeElapsed = elapsed < 1 ? 1 : elapsed;
    final rate = (widget.foundCount / safeElapsed).toStringAsFixed(1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            height: 30,
            child: NetworkScannerRadar(isScanning: true, color: scheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Metric(
              label: l10n.scanElapsedLabel,
              value: _formatElapsed(elapsed),
              color: scheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Metric(
              label: l10n.nodesLabel,
              value: '${widget.foundCount}',
              color: scheme.tertiary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Metric(
              label: l10n.scanRateLabel,
              value: '$rate/s',
              color: scheme.secondary,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.type.label.copyWith(
            fontWeight: FontWeight.bold,
            color: color.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.shareTechMono(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
