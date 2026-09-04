// Katlanabilir bölüm kabuğu, ağ kimliği şeridi ve skor açıklaması.
//
// `part of` ile bölündü: sınıflar private kalsın diye — spektrum ve
// heatmap_canvas ile aynı kalıp.
part of 'dashboard_page.dart';

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({
    required this.label,
    required this.icon,
    required this.color,
    required this.children,
  });

  final String label;
  final IconData icon;
  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 8, bottom: 12),
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: color,
        collapsedIconColor: Theme.of(context).colorScheme.onSurfaceVariant,
        title: NeonSectionHeader(label: label, color: color, icon: icon),
        children: children,
      ),
    );
  }
}

// ── Compact identity strip ───────────────────────────────────────────
//
// IP and gateway only: the SSID is the connection bar's, and repeating it
// here was one of four places the same name appeared on this screen.

class _NetworkIdStrip extends StatelessWidget {
  final String ip;
  final String gateway;

  const _NetworkIdStrip({required this.ip, required this.gateway});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return GlassmorphicContainer(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderColor: scheme.primary.withValues(alpha: 0.2),
      child: Row(
        children: [
          Expanded(
            child: _InlineId(
              icon: Icons.lan_outlined,
              label: l10n.ipLabel,
              value: ip,
              color: scheme.secondary,
            ),
          ),
          Container(
            width: 1,
            height: 30,
            color: scheme.onSurface.withValues(alpha: 0.08),
          ),
          Expanded(
            child: _InlineId(
              icon: Icons.router_outlined,
              label: l10n.gatewayLabel,
              value: gateway,
              color: scheme.tertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineId extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InlineId({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 11),
              const SizedBox(width: 4),
              Text(
                label.toUpperCase(),
                style: context.type.label.copyWith(
                  color: color.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.rajdhani(
              color: scheme.onSurface,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Score Explanation Sheet (kept from previous design) ──────────────

class _ScoreExplanationSheet extends StatelessWidget {
  final SecurityAssessment assessment;
  const _ScoreExplanationSheet({required this.assessment});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final findings = assessment.evidenceFindings;

    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.3,
      maxChildSize: 0.85,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(color: scheme.primary.withValues(alpha: 0.2)),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    NeonText(
                      context.l10n.securityScoreTitle.toUpperCase(),
                      style: GoogleFonts.orbitron(
                        color: scheme.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                      glowRadius: 6,
                    ),
                    const Spacer(),
                    NeonText(
                      '${assessment.score}%',
                      style: GoogleFonts.orbitron(
                        color: _scoreColor(scheme),
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                      glowColor: _scoreColor(scheme),
                      glowRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              Expanded(
                child:
                    findings.isEmpty
                        ? Center(
                          child: Text(
                            context.l10n.noSecurityFindings,
                            style: GoogleFonts.rajdhani(
                              color: scheme.onSurfaceVariant,
                              fontSize: 14,
                            ),
                          ),
                        )
                        : ListView.separated(
                          controller: scrollController,
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                          itemCount: findings.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, i) {
                            final f = findings[i];
                            final vulnerability = f.toVulnerability();
                            final title = vulnerability.localizedTitle(context);
                            final recommendation = vulnerability
                                .localizedRecommendation(context);
                            final color = _severityColor(
                              f.severity.name,
                              scheme,
                            );
                            return GlassmorphicContainer(
                              borderColor: color.withValues(alpha: 0.25),
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    margin: const EdgeInsets.only(top: 4),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: color,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          style: context.type.label.copyWith(
                                            color: scheme.onSurface,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          recommendation,
                                          style: GoogleFonts.rajdhani(
                                            color: scheme.onSurfaceVariant,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _scoreColor(ColorScheme scheme) {
    if (assessment.score >= 85) return scheme.primary;
    if (assessment.score >= 60) return const Color(0xFFFFB300);
    return scheme.error;
  }

  Color _severityColor(String severity, ColorScheme scheme) {
    switch (severity) {
      case 'critical':
        return scheme.error;
      case 'high':
        return Colors.orange;
      case 'medium':
        return const Color(0xFFFFB300);
      default:
        return scheme.primary;
    }
  }
}

// ── Channel recommendation card (kept from previous design) ──────────

class _ChannelRecommendationCard extends StatelessWidget {
  final ChannelRating best;
  final int? currentChannel;
  final VoidCallback onTap;

  const _ChannelRecommendationCard({
    required this.best,
    required this.currentChannel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final color = scheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: GlassmorphicContainer(
        borderColor: color.withValues(alpha: 0.3),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.1),
                border: Border.all(color: color.withValues(alpha: 0.3)),
              ),
              child: Icon(Icons.tune_rounded, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.channelRecommendation,
                    style: context.type.label.copyWith(
                      color: color.withValues(alpha: 0.7),
                    ),
                  ),
                  Text(
                    l10n.switchToChannel(best.channel),
                    style: GoogleFonts.rajdhani(
                      color: scheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (currentChannel != null)
                    Text(
                      l10n.channelCongestionHint,
                      style: context.type.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            NeonText(
              l10n.channelShort(best.channel),
              style: GoogleFonts.orbitron(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
              glowColor: color,
              glowRadius: 5,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Network context badge + override sheet ──────────────────────────
