import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';

import 'package:torcav/features/network_scan/domain/repositories/lan_scan_history_repository.dart';
import '../../../network_scan/domain/entities/host_scan_result.dart';
import '../../../performance/domain/services/current_link_result.dart';
import '../../../performance/domain/repositories/speed_test_history_repository.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../../domain/entities/home_health_report.dart';
import '../../domain/services/home_health_report_builder.dart';
import '../../../security/domain/repositories/security_repository.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../security/domain/usecases/security_analyzer.dart';

class HomeHealthState extends Equatable {
  const HomeHealthState({this.loading = false, this.report});

  final bool loading;

  /// Null until a scan exists to build from — the report summarises what the
  /// other tools measured, it does not measure anything itself.
  final HomeHealthReport? report;

  HomeHealthState copyWith({bool? loading, HomeHealthReport? report}) =>
      HomeHealthState(
        loading: loading ?? this.loading,
        report: report ?? this.report,
      );

  @override
  List<Object?> get props => [loading, report];
}

/// Gathers the four signals the home-health report scores and hands them to
/// [HomeHealthReportBuilder].
///
/// Every input is optional by design: the builder leaves a missing dial
/// unscored rather than refusing to produce a report, so a user who has only
/// run a Wi-Fi scan still sees something useful.
@injectable
class HomeHealthCubit extends Cubit<HomeHealthState> {
  HomeHealthCubit(
    this._builder,
    this._scanStore,
    this._speedRepository,
    this._lanHistory,
    this._networkInfo,
    this._securityAnalyzer,
    this._contexts,
    this._securityRepository,
  ) : super(const HomeHealthState());

  final HomeHealthReportBuilder _builder;
  final ScanSessionStore _scanStore;
  final SpeedTestHistoryRepository _speedRepository;
  final LanScanHistoryRepository _lanHistory;
  final NetworkInfo _networkInfo;
  final SecurityAnalyzer _securityAnalyzer;
  final NetworkContextResolver _contexts;
  final SecurityRepository _securityRepository;

  Future<void> load() async {
    emit(state.copyWith(loading: true));

    final snapshot = _scanStore.latest;
    if (snapshot == null || snapshot.networks.isEmpty) {
      emit(const HomeHealthState());
      return;
    }

    final networks = snapshot.networks.map((n) => n.toWifiNetwork()).toList();
    final connected = await _connectedNetwork(networks);

    // The home report speaks about this Wi-Fi: only a result measured on it
    // — never a mobile-data test.
    final latest = latestOnCurrentLink(
      await _speedRepository.getRecent(limit: 50),
      onWifi: true,
      bssid: connected?.bssid,
      ssid: connected?.ssid,
    );
    final securityScore =
        connected == null ? null : await _securityScore(connected, networks);
    final lanHosts = await _latestLanHosts();

    if (isClosed) return;
    emit(
      HomeHealthState(
        report: _builder.build(
          connectedSsid: connected?.ssid ?? '',
          connectedNetwork: connected,
          speedTest: latest,
          securityScore: securityScore,
          lanHosts: lanHosts,
        ),
      ),
    );
  }

  /// The access point in use — by address, then by name. Never a guess: the
  /// strongest network in the air may well be a neighbour's.
  Future<WifiNetwork?> _connectedNetwork(List<WifiNetwork> networks) async {
    try {
      final bssid = (await _networkInfo.getWifiBSSID())?.toUpperCase();
      for (final n in networks) {
        if (n.bssid.toUpperCase() == bssid) return n;
      }
      final ssid = (await _networkInfo.getWifiName())?.replaceAll('"', '');
      if (ssid != null && ssid.isNotEmpty) {
        for (final n in networks) {
          if (n.ssid == ssid) return n;
        }
      }
    } catch (_) {
      // Location permission denied or platform error: not identified.
    }
    return null;
  }

  /// The same assessment the Status screen makes of the connected network.
  Future<int?> _securityScore(
    WifiNetwork connected,
    List<WifiNetwork> networks,
  ) async {
    try {
      final trusted = (await _securityRepository.getTrustedNetworkProfiles())
          .getOrElse(() => const []);
      return _securityAnalyzer
          .assess(
            connected,
            localBaseline: networks,
            context: await _contexts.resolve(connected),
            trustedProfile:
                trusted
                    .where(
                      (p) =>
                          p.bssid.toLowerCase() ==
                          connected.bssid.toLowerCase(),
                    )
                    .firstOrNull,
            trustedBssids: {for (final p in trusted) p.bssid},
          )
          .score;
    } catch (_) {
      return null;
    }
  }

  Future<List<HostScanResult>> _latestLanHosts() async {
    try {
      final session = await _lanHistory.getLatestSession();
      return session?.hosts ?? const [];
    } catch (_) {
      return const [];
    }
  }
}
