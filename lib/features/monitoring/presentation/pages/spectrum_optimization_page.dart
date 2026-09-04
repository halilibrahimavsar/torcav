import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../wifi_scan/domain/entities/channel_rating.dart';
import '../../../wifi_scan/domain/entities/channel_rating_sample.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/repositories/channel_rating_repository.dart';
import '../../../wifi_scan/presentation/bloc/wifi_scan_bloc.dart';
import '../../domain/router_grouping.dart';
import '../../domain/wifi_region.dart';
import '../bloc/monitoring_bloc.dart';
import '../widgets/about_spectrum_panel.dart';
import '../widgets/channel_history_chart.dart';
import '../widgets/channel_spectral_chart.dart';
import '../widgets/hour_of_day_heatmap.dart';
import '../widgets/router_admin_guide_card.dart';
import '../widgets/router_groups_card.dart';
import '../widgets/spectrum_colors.dart';
import '../widgets/spectrum_overlap_chart.dart';
import '../../../wifi_scan/domain/entities/wifi_band.dart';
import '../../../../core/errors/failure_labels.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// Operations Hub entry-point for the Spectrum / Channel Optimization tool.
///
/// Triggers a fresh Wi-Fi scan on open and pipes the result into
/// [MonitoringBloc] for channel rating analysis. Hosts a 4-tab view:
/// 2.4 GHz · 5 GHz · 6 GHz · History.

part 'spectrum_history_tab.dart';
part 'spectrum_band_view.dart';
part 'spectrum_channel_tile.dart';
part 'spectrum_annotations.dart';

class SpectrumOptimizationPage extends StatelessWidget {
  const SpectrumOptimizationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // `create:` (not `.value`) because both blocs are registered as DI
    // factories: BlocProvider owns them and closes them on dispose. With
    // `.value` nothing ever called close(), so every rebuild leaked a
    // MonitoringBloc still subscribed to the scan stream.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<MonitoringBloc>()),
        BlocProvider(create: (_) => getIt<WifiScanBloc>()),
      ],
      child: const _SpectrumView(),
    );
  }
}

class _SpectrumView extends StatefulWidget {
  const _SpectrumView();

  @override
  State<_SpectrumView> createState() => _SpectrumViewState();
}

class _SpectrumViewState extends State<_SpectrumView> {
  static const double _alertThreshold = 6.0;
  String? _connectedBssid;
  WifiRegion? _region;
  // Channel for which we already fired an alert in this page session — we
  // only re-alert if the user moves to a different channel and that one
  // drops too. This prevents alert spam while staying on the page.
  int? _alertedChannel;

  @override
  void initState() {
    super.initState();
    _detectConnectedBssid();
    // Trigger a scan as soon as the page mounts. If the bloc already has a
    // recent loaded snapshot, the BlocListener below will analyse it
    // immediately; otherwise the listener fires when the new scan finishes.
    final scanBloc = context.read<WifiScanBloc>();
    final state = scanBloc.state;
    if (state is WifiScanLoaded) {
      _analyse(state);
    }
    scanBloc.add(const WifiScanRefreshed());
  }

  void _maybeAlertOnLowQuality(ChannelAnalysisReady state) {
    final bssid = _connectedBssid?.toUpperCase();
    if (bssid == null) return;
    final scanState = context.read<WifiScanBloc>().state;
    if (scanState is! WifiScanLoaded) return;
    final networks = scanState.snapshot.networks;
    final connectedIdx = networks.indexWhere(
      (n) => n.bssid.toUpperCase() == bssid,
    );
    if (connectedIdx < 0) return;
    final connected = networks[connectedIdx];
    ChannelRating? ratingForConnected;
    for (final r in state.ratings) {
      if (r.channel == connected.channel &&
          (r.frequency - connected.frequency).abs() <= 5) {
        ratingForConnected = r;
        break;
      }
    }
    if (ratingForConnected == null) return;
    if (ratingForConnected.rating >= _alertThreshold) {
      _alertedChannel = null;
      return;
    }
    if (_alertedChannel == ratingForConnected.channel) return;
    _alertedChannel = ratingForConnected.channel;

    // Find the best alternative for the same band.
    final connectedBand = bandFromFrequency(ratingForConnected.frequency);
    final sameBand =
        state.ratings
            .where((r) => bandFromFrequency(r.frequency) == connectedBand)
            .toList()
          ..sort((a, b) => b.rating.compareTo(a.rating));
    if (sameBand.isEmpty) return;
    final best = sameBand.first;
    if (best.channel == ratingForConnected.channel) return;
    if (best.rating - ratingForConnected.rating < 1.0) return;

    // OS notifications are reserved for the native background workers that
    // survive process death (MonitoringWorker, StabilizerAlertEngine); on
    // this live page the recommendation surfaces as an in-app SnackBar.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.l10n.wifiChannelQualityDroppedBody(
            ratingForConnected.channel,
            ratingForConnected.rating.toStringAsFixed(1),
            best.channel,
            best.rating.toStringAsFixed(1),
          ),
        ),
        duration: const Duration(seconds: 6),
      ),
    );
  }

  Future<void> _detectConnectedBssid() async {
    try {
      final bssid = await getIt<NetworkInfo>().getWifiBSSID();
      if (mounted) setState(() => _connectedBssid = bssid);
    } catch (_) {
      // Permission denied or platform error — silently ignore; the page
      // still works, just without the "ON NOW" current-channel indicator.
    }
  }

  void _analyse(WifiScanLoaded state) {
    final networks =
        state.snapshot.networks.map((n) => n.toWifiNetwork()).toList();
    context.read<MonitoringBloc>().add(AnalyzeChannels(networks));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final region =
        _region ??
        RegionAllowlist.fromCountryCode(
          Localizations.localeOf(context).countryCode,
        );
    return MultiBlocListener(
      listeners: [
        BlocListener<WifiScanBloc, WifiScanState>(
          // Re-analyse whenever a fresh non-refreshing scan snapshot lands.
          listenWhen: (prev, curr) {
            if (curr is! WifiScanLoaded) return false;
            if (curr.isRefreshing) return false;
            if (prev is WifiScanLoaded) {
              return prev.snapshot != curr.snapshot ||
                  prev.isRefreshing != curr.isRefreshing;
            }
            return true;
          },
          listener: (context, state) {
            if (state is WifiScanLoaded) _analyse(state);
          },
        ),
        BlocListener<MonitoringBloc, MonitoringState>(
          listenWhen:
              (_, curr) =>
                  curr is ChannelAnalysisReady && _connectedBssid != null,
          listener: (context, state) {
            if (state is! ChannelAnalysisReady) return;
            _maybeAlertOnLowQuality(state);
          },
        ),
      ],
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              l10n.spectrumOptimizationCaps,
              style: GoogleFonts.orbitron(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 2,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              BlocBuilder<WifiScanBloc, WifiScanState>(
                builder: (context, state) {
                  final loading =
                      state is WifiScanLoading ||
                      (state is WifiScanLoaded && state.isRefreshing);
                  if (loading) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    );
                  }
                  return IconButton(
                    icon: const Icon(Icons.refresh),
                    tooltip: l10n.refreshScanTooltip,
                    onPressed: () {
                      context.read<WifiScanBloc>().add(
                        const WifiScanRefreshed(),
                      );
                    },
                  );
                },
              ),
              PopupMenuButton<WifiRegion>(
                icon: const Icon(Icons.public_rounded),
                tooltip: l10n.countryAllowlistHeader,
                onSelected: (r) => setState(() => _region = r),
                itemBuilder:
                    (ctx) => [
                      for (final r in WifiRegion.values)
                        PopupMenuItem(
                          value: r,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (region == r)
                                const Icon(Icons.check_rounded, size: 16)
                              else
                                const SizedBox(width: 16),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  _regionLabel(l10n, r),
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: false,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
              ),
            ],
            bottom: TabBar(
              indicatorColor: Theme.of(context).colorScheme.primary,
              labelColor: Theme.of(context).colorScheme.primary,
              unselectedLabelColor: onSurface.withValues(alpha: 0.5),
              labelStyle: GoogleFonts.orbitron(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
              tabs: [
                Tab(text: l10n.band24Ghz),
                Tab(text: l10n.band5Ghz),
                Tab(text: l10n.band6Ghz),
                Tab(text: l10n.historyCaps),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              for (final band in [0, 1, 2])
                _BandTab(
                  band: band,
                  bandLabel:
                      [l10n.band24Ghz, l10n.band5Ghz, l10n.band6Ghz][band],
                  accentColor: bandAccentColor(WifiBand.values[band]),
                  emptyHint:
                      [
                        l10n.no24GhzChannels,
                        l10n.no5GhzChannels,
                        l10n.no6GhzChannels,
                      ][band],
                  connectedBssid: _connectedBssid,
                  region: region,
                ),
              _HistoryTab(connectedBssid: _connectedBssid),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Per-band tab ────────────────────────────────────────────────────────

class _BandTab extends StatelessWidget {
  final int band; // 0 = 2.4, 1 = 5, 2 = 6
  final String bandLabel;
  final Color accentColor;
  final String emptyHint;
  final String? connectedBssid;
  final WifiRegion region;

  const _BandTab({
    required this.band,
    required this.bandLabel,
    required this.accentColor,
    required this.emptyHint,
    required this.connectedBssid,
    required this.region,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MonitoringBloc, MonitoringState>(
      builder: (context, state) {
        if (state is MonitoringLoading || state is MonitoringInitial) {
          return _ScanningPlaceholder(label: l10n.initiatingSpectrumScan);
        }
        if (state is MonitoringFailure) {
          return NeonErrorCard(
            // The technical detail is English; show the localized
            // sentence and leave the detail for the logs.
            message: FailureLabels.forKey(l10n, state.messageKey),
            onRetry: () {
              final scanState = context.read<WifiScanBloc>().state;
              if (scanState is WifiScanLoaded) {
                final networks =
                    scanState.snapshot.networks
                        .map((n) => n.toWifiNetwork())
                        .toList();
                context.read<MonitoringBloc>().add(AnalyzeChannels(networks));
                return;
              }
              // No snapshot to re-analyse — the scan itself is what failed
              // (permission denied, Wi-Fi off). Re-run it instead of doing
              // nothing, which read as a broken button.
              context.read<WifiScanBloc>().add(const WifiScanRefreshed());
            },
          );
        }
        if (state is ChannelAnalysisReady) {
          final tabBand = WifiBand.values[band];
          final ratings =
              state.ratings
                  .where((r) => bandFromFrequency(r.frequency) == tabBand)
                  .toList()
                ..sort((a, b) => b.rating.compareTo(a.rating));

          final scanState = context.watch<WifiScanBloc>().state;
          final networks =
              scanState is WifiScanLoaded
                  ? scanState.snapshot.networks
                      .map((n) => n.toWifiNetwork())
                      .toList()
                  : <WifiNetwork>[];

          return _BandView(
            ratings: ratings,
            allRatings: state.ratings,
            historicalAverages: state.historicalAverages,
            previousRatings: state.previousRatings,
            bandLabel: bandLabel,
            accentColor: accentColor,
            emptyHint: emptyHint,
            networks: networks,
            connectedBssid: connectedBssid,
            region: region,
          );
        }
        return _ScanningPlaceholder(label: l10n.analyzing);
      },
    );
  }
}

class _ScanningPlaceholder extends StatelessWidget {
  final String label;
  const _ScanningPlaceholder({required this.label});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const AboutSpectrumPanel(),
        const SizedBox(height: 32),
        Center(
          child: Column(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                label,
                style: context.type.label.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── History tab (loads samples from repository) ────────────────────────
