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
        padding: const EdgeInsets.all(24),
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
                  style: GoogleFonts.schibstedGrotesk(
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
    // The recommendation leaves the user's own radios out of the crowd and
    // only names channels worth switching to; the tiles below show all.
    final mine =
        networks
            .where(
              (n) => n.bssid.toLowerCase() == connectedBssid?.toLowerCase(),
            )
            .firstOrNull;
    final neutral =
        mine == null
            ? ratings
            : ChannelRatingEngine()
                .calculateRatings(
                  ChannelRatingEngine.neighboursOf(
                    networks,
                    bssid: mine.bssid,
                    ssid: mine.ssid,
                  ),
                )
                .where(
                  (r) =>
                      bandFromFrequency(r.frequency) ==
                      bandFromFrequency(ratings.first.frequency),
                )
                .toList();
    final candidates =
        neutral
            .where(
              (r) =>
                  allow.isAllowed(r.channel, r.frequency) &&
                  ChannelRatingEngine.isRecommendable(r.channel, r.frequency),
            )
            .toList()
          ..sort((a, b) => b.rating.compareTo(a.rating));
    final best = candidates.isNotEmpty ? candidates.first : ratings.first;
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
    final neutralCurrent =
        connectedRating == null
            ? null
            : neutral
                    .where((r) => r.frequency == connectedRating.frequency)
                    .firstOrNull ??
                connectedRating;
    final isSiblingHit = connectedHit?.isSibling ?? false;
    final is6Ghz = bandFromFrequency(ratings.first.frequency) == WifiBand.ghz6;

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
      padding: EdgeInsets.fromLTRB(
        24,
        20,
        24,
        32 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        if (connectedRating != null)
          _CurrentChannelBanner(
            current: neutralCurrent!,
            recommended: best,
            isSibling: isSiblingHit,
            bandLabel: bandLabel,
          )
        else
          _RecommendationCard(
            rating: best,
            previousRating: previousRatings[best.channel],
          ),
        if (best.isDfs) ...[
          const SizedBox(height: 8),
          Text(
            l10n.dfsCacWarning,
            style: context.type.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 16),
        RouterAdminGuideCard(networkInfo: getIt<NetworkInfo>()),
        PlainHeading(
          l10n.spectrumOverlapTitle,
          info: InfoIconButton(
            title: l10n.spectrumOverlapInfoTitle,
            body: l10n.spectrumOverlapInfoBody,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        SpectrumOverlapChart(
          networks: bandNetworks,
          accentColor: accentColor,
          connectedBssid: connectedBssid,
        ),
        const SizedBox(height: 16),
        PlainFold(
          title: l10n.channelsMore,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PlainHeading(
                l10n.bandSpectrumTitle,
                info: InfoIconButton(
                  title: l10n.bandSpectrumInfoTitle,
                  body: l10n.bandSpectrumInfoBody,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              ChannelSpectralChart(ratings: ratings, accentColor: accentColor),
              const SizedBox(height: 16),
              if (consistentlyBest != null &&
                  consistentlyBest.key != best.channel)
                _HistoricalBestCard(
                  channel: consistentlyBest.key,
                  avgRating: consistentlyBest.value,
                ),
              if (is6Ghz)
                _InfoChip(
                  icon: Icons.bolt_rounded,
                  label: l10n.afcInfoTitle,
                  color: accentColor,
                  sheetTitle: l10n.afcInfoTitle,
                  sheetBody: l10n.afcInfoBody,
                ),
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
              PlainHeading(l10n.bandChannels(bandLabel)),
              _DensityTrendChip(
                ratings: ratings,
                previousRatings: previousRatings,
              ),
              const SizedBox(height: 8),
              ...ratings.map((r) {
                final isConnected =
                    connectedRating != null &&
                    r.channel == connectedRating.channel &&
                    r.frequency == connectedRating.frequency;
                return _ChannelTile(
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
                          (a, b) =>
                              b.signalStrength.compareTo(a.signalStrength),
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
              const SizedBox(height: 16),
              const AboutSpectrumPanel(),
            ],
          ),
        ),
      ],
    );
  }
}

/// The channel that has been quietest over the recorded weeks.
class _HistoricalBestCard extends StatelessWidget {
  const _HistoricalBestCard({required this.channel, required this.avgRating});

  final int channel;
  final double avgRating;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PlainRow(
      title: l10n.consistentlyBestChannel,
      value: l10n.channelLabel(channel),
      subtitle: '${l10n.avgScore}: ${avgRating.fixed(1)}/10',
      trailing: InfoIconButton(
        title: l10n.consistentChannelInfoTitle,
        body: l10n.consistentChannelInfoBody,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// Shown when the phone is not on this band: which channel would be the
/// quietest here.
class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.rating, this.previousRating});

  final ChannelRating rating;
  final double? previousRating;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final before = previousRating;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ChannelVerdict(
          title: l10n.channelQuietest(rating.channel),
          body:
              '${rating.rating.fixed(1)}/10 · '
              '${_qualityString(l10n, rating.quality)}',
        ),
        if (before != null) ...[
          const SizedBox(height: 4),
          _DeltaLine(delta: rating.rating - before),
        ],
      ],
    );
  }
}

class _ChannelVerdict extends StatelessWidget {
  const _ChannelVerdict({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: context.type.hero.copyWith(color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          body,
          style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _DeltaLine extends StatelessWidget {
  final double delta;
  const _DeltaLine({required this.delta});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final abs = delta.abs();
    if (abs < 0.3) {
      return Text(
        l10n.scanComparisonStable,
        style: GoogleFonts.schibstedGrotesk(
          fontSize: 12,
          color: onSurface.withValues(alpha: 0.55),
          fontStyle: FontStyle.italic,
        ),
      );
    }
    final improved = delta > 0;
    final fmt = '${improved ? '+' : '−'}${abs.fixed(1)}';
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
            style: GoogleFonts.schibstedGrotesk(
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
