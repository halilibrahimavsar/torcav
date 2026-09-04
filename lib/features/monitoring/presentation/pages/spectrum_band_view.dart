// Tek bir bandın görünümü ve öneri kartı.
//
// `part of` ile bölündü: sınıflar private kalsın diye — depodaki
// heatmap_canvas bölünmesiyle aynı kalıp (051239a).
part of 'spectrum_optimization_page.dart';

class _BandView extends StatefulWidget {
  final List<ChannelRating> ratings;
  final List<ChannelRating> allRatings;
  final Map<int, double> historicalAverages;
  final Map<int, double> previousRatings;
  final String bandLabel;
  final Color accentColor;
  final String emptyHint;
  final List<WifiNetwork> networks;
  final String? connectedBssid;
  final WifiRegion region;

  const _BandView({
    required this.ratings,
    required this.allRatings,
    required this.historicalAverages,
    required this.previousRatings,
    required this.bandLabel,
    required this.accentColor,
    required this.emptyHint,
    required this.networks,
    required this.connectedBssid,
    required this.region,
  });

  @override
  State<_BandView> createState() => _BandViewState();
}

class _BandViewState extends State<_BandView> {
  final GlobalKey _connectedTileKey = GlobalKey();
  bool _didAutoScroll = false;

  /// Returns the channel the user's own router is broadcasting on within this
  /// band. Two cases produce a hit:
  ///
  /// 1. **Direct** — the connected BSSID itself sits on this band.
  /// 2. **Dual-band sibling** — the connected BSSID is on another band but
  ///    the same physical router exposes a sibling radio on this band
  ///    (matched via SSID + BSSID prefix). The hit is flagged so the UI can
  ///    label it differently — the user is not actually using this radio
  ///    right now.
  ({ChannelRating rating, bool isSibling})? _findConnectedHit() {
    final connectedBssid = widget.connectedBssid;
    if (connectedBssid == null) return null;
    final target = connectedBssid.toUpperCase();
    final idx = widget.networks.indexWhere(
      (n) => n.bssid.toUpperCase() == target,
    );
    if (idx < 0) return null;
    final connectedNet = widget.networks[idx];

    ChannelRating? matchInBand(int channel, int frequency) {
      for (final r in widget.ratings) {
        if (r.channel == channel && (r.frequency - frequency).abs() <= 5) {
          return r;
        }
      }
      return null;
    }

    final direct = matchInBand(connectedNet.channel, connectedNet.frequency);
    if (direct != null) return (rating: direct, isSibling: false);

    for (final s in crossBandSiblingsOf(connectedNet, widget.networks)) {
      final hit = matchInBand(s.channel, s.frequency);
      if (hit != null) return (rating: hit, isSibling: true);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    // Local aliases for the widget's fields keep the rest of this large
    // build method readable without `widget.` noise on every reference.
    final ratings = widget.ratings;
    final allRatings = widget.allRatings;
    final historicalAverages = widget.historicalAverages;
    final previousRatings = widget.previousRatings;
    final bandLabel = widget.bandLabel;
    final accentColor = widget.accentColor;
    final emptyHint = widget.emptyHint;
    final networks = widget.networks;
    final connectedBssid = widget.connectedBssid;
    final region = widget.region;

    if (ratings.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AboutSpectrumPanel(),
          const SizedBox(height: 24),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.wifi_off,
                  color: onSurface.withValues(alpha: 0.35),
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  emptyHint,
                  style: GoogleFonts.rajdhani(
                    color: onSurface.withValues(alpha: 0.58),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Region allowlist controls (a) which channels we recommend and (b)
    // how individual channel tiles are styled.
    final allow = RegionAllowlist.forRegion(region);
    final allowedRatings =
        ratings.where((r) => allow.isAllowed(r.channel, r.frequency)).toList();
    // Recommend from allowed-only; if region disallows everything we have,
    // fall back to the global best to avoid an empty card.
    final best = (allowedRatings.isNotEmpty ? allowedRatings : ratings).first;
    final bandChannels = ratings.map((r) => r.channel).toSet();
    final historicalBest =
        historicalAverages.entries
            .where((e) => bandChannels.contains(e.key))
            .toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    final consistentlyBest =
        historicalBest.isNotEmpty ? historicalBest.first : null;
    final connectedHit = _findConnectedHit();
    final connectedRating = connectedHit?.rating;
    final isSiblingHit = connectedHit?.isSibling ?? false;
    final is6Ghz = bandFromFrequency(ratings.first.frequency) == WifiBand.ghz6;

    // First-paint auto-scroll: bring the user's connected channel tile into
    // view so they don't have to hunt for it in a long list.
    if (!_didAutoScroll && connectedRating != null) {
      _didAutoScroll = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _connectedTileKey.currentContext;
        if (ctx != null && mounted) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            alignment: 0.3,
          );
        }
      });
    }

    // Networks belonging to *this* band (filtered by frequency, mirroring
    // the band-split rule used for the rating list).
    final bandNetworks =
        ratings.isEmpty
            ? <WifiNetwork>[]
            : () {
              final tabBand = bandFromFrequency(ratings.first.frequency);
              return networks
                  .where(
                    (n) =>
                        n.frequency > 0 &&
                        bandFromFrequency(n.frequency) == tabBand,
                  )
                  .toList();
            }();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const AboutSpectrumPanel(),
        if (connectedRating != null) ...[
          _CurrentChannelBanner(
            current: connectedRating,
            recommended: best,
            accentColor: accentColor,
            isSibling: isSiblingHit,
            bandLabel: bandLabel,
          ),
          const SizedBox(height: 16),
        ],
        if (is6Ghz) ...[
          _InfoChip(
            icon: Icons.bolt_rounded,
            label: l10n.afcInfoTitle,
            color: accentColor,
            sheetTitle: l10n.afcInfoTitle,
            sheetBody: l10n.afcInfoBody,
          ),
          const SizedBox(height: 16),
        ],
        // ── Network Overlap (classic spectrum analyzer) ──
        Row(
          children: [
            Icon(Icons.show_chart_rounded, color: accentColor, size: 18),
            const SizedBox(width: 8),
            Text(
              l10n.spectrumOverlapTitle,
              style: GoogleFonts.orbitron(
                color: accentColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            InfoIconButton(
              title: l10n.spectrumOverlapInfoTitle,
              body: l10n.spectrumOverlapInfoBody,
              color: accentColor,
            ),
          ],
        ),
        const SizedBox(height: 8),
        SpectrumOverlapChart(
          networks: bandNetworks,
          accentColor: accentColor,
          connectedBssid: connectedBssid,
        ),
        const SizedBox(height: 20),
        // ── Channel Spectrum bar chart with header + info ──
        Row(
          children: [
            Icon(Icons.equalizer_rounded, color: accentColor, size: 18),
            const SizedBox(width: 8),
            Text(
              l10n.bandSpectrumTitle,
              style: GoogleFonts.orbitron(
                color: accentColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            InfoIconButton(
              title: l10n.bandSpectrumInfoTitle,
              body: l10n.bandSpectrumInfoBody,
              color: accentColor,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ChannelSpectralChart(ratings: ratings, accentColor: accentColor),
        const SizedBox(height: 24),
        if (consistentlyBest != null &&
            consistentlyBest.key != best.channel) ...[
          _HistoricalBestCard(
            channel: consistentlyBest.key,
            avgRating: consistentlyBest.value,
            accentColor: accentColor,
          ),
          const SizedBox(height: 16),
        ],
        _RecommendationCard(
          rating: best,
          accentColor: accentColor,
          previousRating: previousRatings[best.channel],
        ),
        if (best.isDfs) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.semantic.warning.withValues(alpha: 0.08),
              border: Border.all(
                color: context.semantic.warning.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              l10n.dfsCacWarning,
              style: GoogleFonts.rajdhani(
                fontSize: 12,
                height: 1.4,
                color: onSurface.withValues(alpha: 0.85),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        RouterAdminGuideCard(networkInfo: getIt<NetworkInfo>()),
        // ── Cross-band router groups (dual-band detection) ──
        Builder(
          builder: (ctx) {
            final groups = groupDualBandRouters(networks);
            if (groups.isEmpty) return const SizedBox.shrink();
            return RouterGroupsCard(
              groups: groups,
              ratingFor: (radio) {
                final r = allRatings.firstWhere(
                  (cr) =>
                      cr.channel == radio.channel &&
                      (cr.frequency - radio.frequency).abs() <= 5,
                  orElse:
                      () => const ChannelRating(
                        channel: -1,
                        frequency: 0,
                        rating: 0,
                        networkCount: 0,
                        quality: ChannelQuality.fair,
                      ),
                );
                final key = switch (bandFromFrequency(radio.frequency)) {
                  WifiBand.ghz24 => '2.4',
                  WifiBand.ghz5 => '5',
                  WifiBand.ghz6 => '6',
                };
                return {key: r.channel < 0 ? null : r};
              },
              onJumpToBand: (idx) {
                DefaultTabController.of(ctx).animateTo(idx);
              },
            );
          },
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.bandChannels(bandLabel),
                style: GoogleFonts.orbitron(
                  color: onSurface.withValues(alpha: 0.82),
                  fontSize: 13,
                  letterSpacing: 1,
                ),
              ),
            ),
            _DensityTrendChip(
              ratings: ratings,
              previousRatings: previousRatings,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...ratings.map((r) {
          final isConnected =
              connectedRating != null &&
              r.channel == connectedRating.channel &&
              r.frequency == connectedRating.frequency;
          return _ChannelTile(
            key: isConnected ? _connectedTileKey : null,
            rating: r,
            accentColor: accentColor,
            isConnected: isConnected,
            isSibling: isConnected && isSiblingHit,
            isAllowedInRegion: allow.isAllowed(r.channel, r.frequency),
            networksOnChannel:
                bandNetworks
                    .where(
                      (n) =>
                          n.channel == r.channel &&
                          (n.frequency - r.frequency).abs() <= 5,
                    )
                    .toList()
                  ..sort(
                    (a, b) => b.signalStrength.compareTo(a.signalStrength),
                  ),
            allNetworks: networks,
            allRatings: allRatings,
          );
        }),
        _ChannelBondingSection(
          ratings: ratings,
          networks: networks,
          accentColor: accentColor,
        ),
      ],
    );
  }
}

class _HistoricalBestCard extends StatelessWidget {
  final int channel;
  final double avgRating;
  final Color accentColor;

  const _HistoricalBestCard({
    required this.channel,
    required this.avgRating,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.history, color: accentColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.consistentlyBestChannel,
                        style: context.type.caption.copyWith(
                          color: accentColor.withValues(alpha: 0.7),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    InfoIconButton(
                      title: l10n.consistentChannelInfoTitle,
                      body: l10n.consistentChannelInfoBody,
                      color: accentColor,
                    ),
                  ],
                ),
                Text(
                  l10n.channelLabel(channel),
                  style: GoogleFonts.orbitron(
                    fontSize: 18,
                    color: onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                l10n.avgScore,
                style: GoogleFonts.rajdhani(
                  fontSize: 12,
                  color: onSurface.withValues(alpha: 0.7),
                ),
              ),
              Text(
                avgRating.toStringAsFixed(1),
                style: GoogleFonts.orbitron(
                  fontSize: 18,
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final ChannelRating rating;
  final Color accentColor;
  final double? previousRating;

  const _RecommendationCard({
    required this.rating,
    required this.accentColor,
    this.previousRating,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          colors: [
            accentColor.withValues(alpha: 0.15),
            accentColor.withValues(alpha: 0.05),
          ],
        ),
        border: Border.all(color: accentColor.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accentColor.withValues(alpha: 0.2),
            ),
            child: Center(
              child: Text(
                '${rating.channel}',
                style: GoogleFonts.orbitron(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.recommendedChannel,
                        style: context.type.caption.copyWith(
                          color: accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    InfoIconButton(
                      title: l10n.recommendationInfoTitle,
                      body: l10n.recommendationInfoBody,
                      color: accentColor,
                    ),
                  ],
                ),
                Text(
                  l10n.channelInfo(rating.channel, rating.frequency),
                  style: GoogleFonts.orbitron(
                    color: onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${rating.rating.toStringAsFixed(1)}/10 · ${_qualityString(l10n, rating.quality)}',
                  style: GoogleFonts.rajdhani(
                    color: onSurface.withValues(alpha: 0.7),
                    fontSize: 14,
                  ),
                ),
                if (previousRating != null) ...[
                  const SizedBox(height: 4),
                  _DeltaLine(
                    delta: rating.rating - previousRating!,
                    color: accentColor,
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.star_rounded, color: accentColor, size: 28),
        ],
      ),
    );
  }
}

class _DeltaLine extends StatelessWidget {
  final double delta;
  final Color color;
  const _DeltaLine({required this.delta, required this.color});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final abs = delta.abs();
    if (abs < 0.3) {
      return Text(
        l10n.scanComparisonStable,
        style: GoogleFonts.rajdhani(
          fontSize: 12,
          color: onSurface.withValues(alpha: 0.55),
          fontStyle: FontStyle.italic,
        ),
      );
    }
    final improved = delta > 0;
    final fmt = '${improved ? '+' : '−'}${abs.toStringAsFixed(1)}';
    final text =
        improved
            ? l10n.scanComparisonImproved(fmt)
            : l10n.scanComparisonWorsened(fmt);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          improved ? Icons.trending_up_rounded : Icons.trending_down_rounded,
          size: 14,
          color: context.semantic.of(
            improved ? SemanticTone.good : SemanticTone.critical,
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: GoogleFonts.rajdhani(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: context.semantic.of(
                improved ? SemanticTone.good : SemanticTone.critical,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
