// Bant birleştirme, rozetler ve bilgi çipleri.
//
// `part of` ile bölündü: sınıflar private kalsın diye — depodaki
// heatmap_canvas bölünmesiyle aynı kalıp (051239a).
part of 'spectrum_optimization_page.dart';

class _ChannelBondingSection extends StatefulWidget {
  final List<ChannelRating> ratings;
  final List<WifiNetwork> networks;
  final Color accentColor;

  const _ChannelBondingSection({
    required this.ratings,
    required this.networks,
    required this.accentColor,
  });

  @override
  State<_ChannelBondingSection> createState() => _ChannelBondingSectionState();
}

class _ChannelBondingSectionState extends State<_ChannelBondingSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final bandChannels = widget.ratings.map((r) => r.channel).toSet();
    final bonded =
        widget.networks
            .where(
              (n) =>
                  bandChannels.contains(n.channel) &&
                  n.channelWidthMhz != null &&
                  n.channelWidthMhz! > 20,
            )
            .toList();

    if (bonded.isEmpty) return const SizedBox.shrink();

    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Icon(
                  _expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: widget.accentColor,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.channelBondingHeader(bonded.length),
                  style: GoogleFonts.schibstedGrotesk(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: widget.accentColor,
                  ),
                ),
                const SizedBox(width: 4),
                InfoIconButton(
                  title: l10n.channelBondingTitle,
                  body: l10n.channelBondingDesc,
                  color: widget.accentColor,
                ),
              ],
            ),
          ),
        ),
        if (_expanded)
          ...bonded.map((n) {
            final width = n.channelWidthMhz!;
            return Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: widget.accentColor.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: widget.accentColor.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                children: [
                  Text(
                    l10n.channelLabel(n.channel),
                    style: GoogleFonts.schibstedGrotesk(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: widget.accentColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    n.ssid.isEmpty ? l10n.hiddenSsidLabel : n.ssid,
                    style: GoogleFonts.schibstedGrotesk(
                      fontSize: 13,
                      color: onSurface.withValues(alpha: 0.7),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: widget.accentColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      l10n.bandwidthLabel(width),
                      style: context.type.label.copyWith(
                        fontWeight: FontWeight.bold,
                        color: widget.accentColor,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}

/// Compact chip indicating whether the channel-rating distribution moved
/// significantly since the previous scan — a proxy for AP density volatility.
class _DensityTrendChip extends StatelessWidget {
  final List<ChannelRating> ratings;
  final Map<int, double> previousRatings;
  const _DensityTrendChip({
    required this.ratings,
    required this.previousRatings,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (previousRatings.isEmpty) return const SizedBox.shrink();

    double maxAbsDelta = 0;
    for (final r in ratings) {
      final prev = previousRatings[r.channel];
      if (prev == null) continue;
      final d = (r.rating - prev).abs();
      if (d > maxAbsDelta) maxAbsDelta = d;
    }
    final volatile = maxAbsDelta >= 1.5;
    final label =
        volatile
            ? l10n.densityTrendVolatile(maxAbsDelta.fixed(1))
            : l10n.densityTrendStable;
    final color = context.semantic.of(
      volatile ? SemanticTone.warning : SemanticTone.good,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            volatile ? Icons.show_chart_rounded : Icons.horizontal_rule_rounded,
            size: 12,
            color: color,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.type.caption.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact pill that opens a full info bottom sheet when tapped — used for
/// contextual education chips (AFC, mesh, band-steering, …).
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String sheetTitle;
  final String sheetBody;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.sheetTitle,
    required this.sheetBody,
  });

  void _openSheet(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (_) => GlassmorphicContainer(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            borderColor: color,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Icon(icon, color: color, size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          sheetTitle,
                          style: GoogleFonts.schibstedGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    sheetBody,
                    style: GoogleFonts.schibstedGrotesk(
                      fontSize: 14,
                      height: 1.55,
                      color: onSurface.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openSheet(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color.withValues(alpha: 0.08),
          border: Border.all(color: color.withValues(alpha: 0.32)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: context.type.label.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            Icon(
              Icons.info_outline_rounded,
              size: 14,
              color: color.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }
}

/// Is the channel the user is on good enough, and if not, which one is worth
/// the trip to the modem's settings?
class _CurrentChannelBanner extends StatelessWidget {
  const _CurrentChannelBanner({
    required this.current,
    required this.recommended,
    this.isSibling = false,
    this.bandLabel = '',
  });

  final ChannelRating current;
  final ChannelRating recommended;
  final bool isSibling;
  final String bandLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final delta = recommended.rating - current.rating;
    final stay =
        current.channel == recommended.channel ||
        delta < ChannelRatingEngine.recommendMargin;
    final now = l10n.channelWithRating(
      current.channel,
      current.rating.fixed(1),
    );
    return _ChannelVerdict(
      title: stay ? l10n.channelStay : l10n.channelSwitch(recommended.channel),
      body: [
        isSibling
            ? l10n.dualBandSiblingBanner(bandLabel, now)
            : l10n.currentChannelBannerYouAreOn(now),
        if (stay)
          current.channel == recommended.channel
              ? l10n.currentChannelBannerOptimal
              : l10n.currentChannelBannerNoGain
        else
          l10n.channelSwitchWhy(
            recommended.channel,
            recommended.rating.fixed(1),
          ),
      ].map((sentence) => '$sentence.').join(' '),
    );
  }
}

/// Marks the channel the user's own router is on.
class _NowBadge extends StatelessWidget {
  const _NowBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.onSurface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: context.type.label.copyWith(
          fontWeight: FontWeight.bold,
          color: scheme.surface,
        ),
      ),
    );
  }
}

/// Inline hint shown under a network row when the same router is also
/// broadcasting on a different band — tap to jump to that band's tab.
class _CrossBandSiblingHint extends StatelessWidget {
  final WifiNetwork sibling;
  final List<ChannelRating> allRatings;

  const _CrossBandSiblingHint({
    required this.sibling,
    required this.allRatings,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final ratingIdx = allRatings.indexWhere(
      (r) =>
          r.channel == sibling.channel &&
          (r.frequency - sibling.frequency).abs() <= 5,
    );
    final ratingText =
        ratingIdx < 0 ? '—' : allRatings[ratingIdx].rating.fixed(1);
    return Padding(
      padding: const EdgeInsets.fromLTRB(21, 2, 0, 0),
      child: InkWell(
        onTap: () {
          final controller = DefaultTabController.maybeOf(context);
          controller?.animateTo(
            bandIndex(bandFromFrequency(sibling.frequency)),
          );
        },
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
          child: Row(
            children: [
              Icon(
                Icons.swap_horiz_rounded,
                size: 12,
                color: onSurface.withValues(alpha: 0.55),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  l10n.crossBandSiblingHint(
                    bandShortLabel(bandFromFrequency(sibling.frequency)),
                    '${sibling.channel}',
                    ratingText,
                  ),
                  overflow: TextOverflow.ellipsis,
                  style: context.type.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 14,
                color: onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// DFS rozeti — dokunulduğunda detaylı açıklama bottomsheet'i açar.
class _DfsBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Tooltip(
      message: l10n.dfsBadgeTooltip,
      child: InkWell(
        onTap: () => _showDfsInfo(context),
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: context.semantic.warning.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: context.semantic.warning.withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.dfsBadgeLabel,
                style: context.type.label.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.semantic.warning,
                ),
              ),
              const SizedBox(width: 3),
              Icon(
                Icons.info_outline_rounded,
                size: 10,
                color: context.semantic.warning.withValues(alpha: 0.85),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDfsInfo(BuildContext context) {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (_) => GlassmorphicContainer(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            borderColor: context.semantic.warning,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.semantic.warning.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Icon(
                      Icons.radar_rounded,
                      color: context.semantic.warning,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.dfsInfoTitle,
                        style: GoogleFonts.schibstedGrotesk(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: context.semantic.warning,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.dfsInfoBody,
                  style: GoogleFonts.schibstedGrotesk(
                    fontSize: 14,
                    height: 1.5,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}

String _regionLabel(dynamic l10n, WifiRegion r) {
  switch (r) {
    case WifiRegion.us:
      return l10n.regionUS;
    case WifiRegion.eu:
      return l10n.regionEU;
    case WifiRegion.jp:
      return l10n.regionJP;
    case WifiRegion.world:
      return l10n.regionWorld;
  }
}

String _qualityString(dynamic l10n, ChannelQuality quality) {
  switch (quality) {
    case ChannelQuality.excellent:
      return l10n.qualityExcellent;
    case ChannelQuality.veryGood:
      return l10n.qualityVeryGood;
    case ChannelQuality.good:
      return l10n.qualityGood;
    case ChannelQuality.fair:
      return l10n.qualityFair;
    case ChannelQuality.congested:
      return l10n.qualityCongested;
  }
}
