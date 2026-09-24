import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../cellular/presentation/widgets/connection_compare_card.dart';
import '../../../diagnostics/presentation/pages/speed_doctor_page.dart';
import '../widgets/plan_comparison_card.dart';
import 'performance_page.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// Unified Speed hub.
///
/// Combines the raw [PerformancePage] speed test and the [SpeedDoctorPage]
/// root-cause diagnosis into a single destination with two modes, so the user
/// no longer has to pick between two near-identical "test my speed" features.
class SpeedHubPage extends StatefulWidget {
  const SpeedHubPage({super.key, this.initialDiagnose = false});

  /// When true the hub opens directly on the Diagnose (Speed Doctor) mode.
  final bool initialDiagnose;

  @override
  State<SpeedHubPage> createState() => _SpeedHubPageState();
}

class _SpeedHubPageState extends State<SpeedHubPage> {
  late bool _diagnose = widget.initialDiagnose;

  /// Plan/bağlantı karşılaştırma kartları varsayılan olarak kapalı — asıl
  /// test/teşhis alanını ekranın altına itmesinler (kullanıcı şikayeti).
  bool _compareOpen = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCompact = MediaQuery.sizeOf(context).height < 800;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: isCompact ? 44.0 : 56.0,
        title: Text(
          l10n.speedHubTitle,
          style: GoogleFonts.orbitron(
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
            fontSize: isCompact ? 16 : 18,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(isCompact ? 40.0 : 48.0),
          child: _ModeToggle(
            diagnose: _diagnose,
            onChanged: (v) => setState(() => _diagnose = v),
          ),
        ),
      ),
      body: Column(
        children: [
          _CompareSection(
            open: _compareOpen,
            onToggle: () => setState(() => _compareOpen = !_compareOpen),
          ),
          Expanded(
            child: IndexedStack(
              index: _diagnose ? 1 : 0,
              children: const [
                PerformancePage(showAppBar: false),
                SpeedDoctorPage(showAppBar: false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Kapalıyken tek satırlık şerit, açıkken plan + Wi-Fi/mobil karşılaştırma
/// kartlarını gösterir. Test alanını gömen iki büyük kartın yerine geçer.
class _CompareSection extends StatelessWidget {
  const _CompareSection({required this.open, required this.onToggle});

  final bool open;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final isCompact = MediaQuery.sizeOf(context).height < 800;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16, isCompact ? 4 : 8, 16, 0),
          child: Material(
            color: scheme.surfaceContainer.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: scheme.primary.withValues(alpha: 0.12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.receipt_long_rounded,
                      size: 16,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.speedHubCompareSection,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.rajdhani(
                          color: scheme.onSurface,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: open ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: scheme.primary,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child:
              open
                  ? const Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: PlanComparisonCard(),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                        child: ConnectionCompareCard(),
                      ),
                    ],
                  )
                  : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _ModeToggle extends StatelessWidget {
  const _ModeToggle({required this.diagnose, required this.onChanged});

  final bool diagnose;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final isCompact = MediaQuery.sizeOf(context).height < 800;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: isCompact ? 2 : 4,
      ),
      height: isCompact ? 36 : 40,
      decoration: BoxDecoration(
        color: scheme.surfaceContainer.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          _Segment(
            icon: Icons.speed_rounded,
            label: l10n.speedModeQuickTest,
            selected: !diagnose,
            onTap: () => onChanged(false),
          ),
          _Segment(
            icon: Icons.medical_services_rounded,
            label: l10n.speedModeDiagnose,
            selected: diagnose,
            onTap: () => onChanged(true),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              gradient:
                  selected
                      ? LinearGradient(
                        colors: [
                          scheme.primary.withValues(alpha: 0.2),
                          scheme.primary.withValues(alpha: 0.05),
                        ],
                      )
                      : null,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color:
                    selected
                        ? scheme.primary.withValues(alpha: 0.4)
                        : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.type.label.copyWith(
                      fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
