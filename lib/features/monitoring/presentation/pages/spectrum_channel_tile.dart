// Kanal karosu, detay paneli ve komşu ağ satırı.
//
// `part of` ile bölündü: sınıflar private kalsın diye — depodaki
// heatmap_canvas bölünmesiyle aynı kalıp (051239a).
part of 'spectrum_optimization_page.dart';

class _ChannelTile extends StatefulWidget {
  final ChannelRating rating;
  final Color accentColor;
  final bool isConnected;
  final bool isSibling;
  final bool isAllowedInRegion;
  final List<WifiNetwork> networksOnChannel;
  final List<WifiNetwork> allNetworks;
  final List<ChannelRating> allRatings;

  const _ChannelTile({
    required this.rating,
    required this.accentColor,
    this.isConnected = false,
    this.isSibling = false,
    this.isAllowedInRegion = true,
    this.networksOnChannel = const [],
    this.allNetworks = const [],
    this.allRatings = const [],
  });

  @override
  State<_ChannelTile> createState() => _ChannelTileState();
}

class _ChannelTileState extends State<_ChannelTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final rating = widget.rating;
    final color = context.semantic.of(ratingScoreTone(rating.rating));
    final fraction = (rating.rating / 10).clamp(0.0, 1.0);
    final hasNetworks = widget.networksOnChannel.isNotEmpty;

    final disallowed = !widget.isAllowedInRegion;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow.withValues(
          alpha: disallowed ? 0.5 : 1.0,
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color:
              widget.isConnected
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.7)
                  : color.withValues(alpha: disallowed ? 0.18 : 0.35),
          width: widget.isConnected ? 1.5 : 1,
        ),
      ),
      child: Opacity(
        opacity: disallowed ? 0.55 : 1.0,
        child: Column(
          children: [
            InkWell(
              onTap:
                  hasNetworks
                      ? () => setState(() => _expanded = !_expanded)
                      : null,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 14,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 38,
                      child: Text(
                        '${rating.channel}',
                        style: GoogleFonts.schibstedGrotesk(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${rating.frequency} MHz',
                                style: GoogleFonts.schibstedGrotesk(
                                  color: onSurface.withValues(alpha: 0.68),
                                  fontSize: 13,
                                ),
                              ),
                              if (widget.isConnected) ...[
                                const SizedBox(width: 8),
                                _NowBadge(
                                  label:
                                      widget.isSibling
                                          ? l10n.dualBandSiblingLabel
                                          : l10n.currentChannelLabel,
                                ),
                              ],
                              if (rating.isDfs) ...[
                                const SizedBox(width: 8),
                                _DfsBadge(),
                              ],
                              if (disallowed) ...[
                                const SizedBox(width: 8),
                                Tooltip(
                                  message: l10n.channelIllegalTooltip,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: context.semantic.critical
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: context.semantic.critical
                                            .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    child: Text(
                                      l10n.channelIllegalBadge,
                                      style: context.type.label.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: context.semantic.critical,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              const Spacer(),
                              if (hasNetworks)
                                Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: Text(
                                    '${widget.networksOnChannel.length}×',
                                    style: context.type.caption.copyWith(
                                      color: onSurface.withValues(alpha: 0.55),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              Text(
                                _qualityString(l10n, rating.quality),
                                style: GoogleFonts.schibstedGrotesk(
                                  color: color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: fraction,
                              backgroundColor: color.withValues(alpha: 0.12),
                              valueColor: AlwaysStoppedAnimation<Color>(color),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 46,
                      child: Text(
                        rating.rating.fixed(1),
                        textAlign: TextAlign.right,
                        style: GoogleFonts.schibstedGrotesk(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (hasNetworks)
                      Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: onSurface.withValues(alpha: 0.45),
                      ),
                  ],
                ),
              ),
            ),
            if (_expanded && hasNetworks)
              _ChannelDrilldown(
                networks: widget.networksOnChannel,
                accentColor: color,
                allNetworks: widget.allNetworks,
                allRatings: widget.allRatings,
              ),
          ],
        ),
      ),
    );
  }
}

class _ChannelDrilldown extends StatelessWidget {
  final List<WifiNetwork> networks;
  final Color accentColor;
  final List<WifiNetwork> allNetworks;
  final List<ChannelRating> allRatings;
  const _ChannelDrilldown({
    required this.networks,
    required this.accentColor,
    this.allNetworks = const [],
    this.allRatings = const [],
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.04),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6, top: 2),
            child: Text(
              l10n.channelDrilldownHeader,
              style: context.type.label.copyWith(
                fontWeight: FontWeight.bold,
                color: accentColor.withValues(alpha: 0.9),
              ),
            ),
          ),
          ...networks.map(
            (n) => _NetworkRow(
              network: n,
              crossBandSiblings:
                  allNetworks.isEmpty
                      ? const []
                      : crossBandSiblingsOf(n, allNetworks),
              allRatings: allRatings,
            ),
          ),
          if (networks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                l10n.channelDrilldownEmpty,
                style: GoogleFonts.schibstedGrotesk(
                  fontSize: 12,
                  color: onSurface.withValues(alpha: 0.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NetworkRow extends StatelessWidget {
  final WifiNetwork network;
  final List<WifiNetwork> crossBandSiblings;
  final List<ChannelRating> allRatings;

  const _NetworkRow({
    required this.network,
    this.crossBandSiblings = const [],
    this.allRatings = const [],
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final width = network.channelWidthMhz ?? 20;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.wifi_rounded,
                size: 13,
                color: context.semantic.of(_signalTone(network.signalStrength)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  network.ssid.isEmpty
                      ? l10n.hiddenSsidPlaceholder
                      : network.ssid,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.schibstedGrotesk(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color:
                        network.isHidden || network.ssid.isEmpty
                            ? onSurface.withValues(alpha: 0.55)
                            : onSurface.withValues(alpha: 0.9),
                    fontStyle:
                        network.ssid.isEmpty
                            ? FontStyle.italic
                            : FontStyle.normal,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _miniBadge('$width MHz', Theme.of(context).colorScheme.primary),
              const SizedBox(width: 4),
              _miniBadge(
                _securityLabel(context, network.security),
                AppColors.adaptive(
                  AppColors.neonPurple,
                  Theme.of(context).brightness,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${network.signalStrength} dBm',
                style: context.type.data.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.semantic.of(
                    _signalTone(network.signalStrength),
                  ),
                ),
              ),
            ],
          ),
          for (final sibling in crossBandSiblings)
            _CrossBandSiblingHint(sibling: sibling, allRatings: allRatings),
        ],
      ),
    );
  }

  Widget _miniBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: AppTypography.standard.label.copyWith(
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  SemanticTone _signalTone(int dbm) {
    if (dbm >= -55) return SemanticTone.good;
    if (dbm >= -75) return SemanticTone.warning;
    return SemanticTone.critical;
  }

  String _securityLabel(BuildContext context, SecurityType s) {
    switch (s) {
      case SecurityType.open:
        return context.l10n.wifiSecurityOpen;
      case SecurityType.wep:
        return 'WEP';
      case SecurityType.wpa:
        return 'WPA';
      case SecurityType.wpa2:
        return 'WPA2';
      case SecurityType.wpa3:
        return 'WPA3';
      case SecurityType.unknown:
        return '?';
    }
  }
}

// ── Channel Bonding Section ──────────────────────────────────────────
