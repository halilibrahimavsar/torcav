import 'package:equatable/equatable.dart';

import 'band_analysis_stat.dart';
import 'channel_occupancy_stat.dart';
import 'wifi_network.dart';
import 'wifi_observation.dart';

class ScanSnapshot extends Equatable {
  final DateTime timestamp;
  final String backendUsed;
  final String interfaceName;
  final List<WifiObservation> networks;
  final List<ChannelOccupancyStat> channelStats;
  final List<BandAnalysisStat> bandStats;
  final bool isFromCache;

  const ScanSnapshot({
    required this.timestamp,
    required this.backendUsed,
    required this.interfaceName,
    required this.networks,
    required this.channelStats,
    required this.bandStats,
    this.isFromCache = false,
  });

  List<WifiNetwork> toLegacyNetworks() {
    return networks.map((entry) => entry.toWifiNetwork()).toList();
  }

  /// Strongest first — the order every producer stores snapshots in, so
  /// consumers of [ScanSessionStore] see one consistent ordering regardless of
  /// which feature ran the scan.
  ScanSnapshot sortedBySignal() {
    final sorted =
        networks.toList()
          ..sort((a, b) => b.avgSignalDbm.compareTo(a.avgSignalDbm));
    return ScanSnapshot(
      timestamp: timestamp,
      backendUsed: backendUsed,
      interfaceName: interfaceName,
      networks: sorted,
      channelStats: channelStats,
      bandStats: bandStats,
      isFromCache: isFromCache,
    );
  }

  @override
  List<Object?> get props => [
    timestamp,
    backendUsed,
    interfaceName,
    networks,
    channelStats,
    bandStats,
    isFromCache,
  ];
}
