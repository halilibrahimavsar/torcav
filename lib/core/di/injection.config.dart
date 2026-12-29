// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:network_info_plus/network_info_plus.dart' as _i846;
import 'package:wifi_scan/wifi_scan.dart' as _i797;

import '../../features/ai/data/services/onnx_device_classifier_service.dart'
    as _i265;
import '../../features/ai/data/stores/device_label_override_store.dart'
    as _i391;
import '../../features/cellular/data/services/connection_snapshot_service.dart'
    as _i230;
import '../../features/cellular/presentation/bloc/connection_compare_cubit.dart'
    as _i632;
import '../../features/dashboard/data/datasources/score_history_local_data_source.dart'
    as _i955;
import '../../features/dashboard/presentation/bloc/dashboard_cubit.dart'
    as _i58;
import '../../features/diagnostics/data/repositories/diagnosis_history_repository_impl.dart'
    as _i565;
import '../../features/diagnostics/data/repositories/diagnostics_repository_impl.dart'
    as _i901;
import '../../features/diagnostics/domain/repositories/diagnosis_history_repository.dart'
    as _i394;
import '../../features/diagnostics/domain/repositories/diagnostics_repository.dart'
    as _i13;
import '../../features/diagnostics/domain/services/diagnosis_explainer.dart'
    as _i972;
import '../../features/diagnostics/domain/services/diagnosis_report_composer.dart'
    as _i520;
import '../../features/diagnostics/domain/services/latest_check.dart' as _i647;
import '../../features/diagnostics/domain/usecases/diagnose_usecase.dart'
    as _i350;
import '../../features/diagnostics/domain/usecases/get_network_health_score_usecase.dart'
    as _i856;
import '../../features/diagnostics/presentation/bloc/diagnostics_bloc.dart'
    as _i516;
import '../../features/heatmap/data/datasources/barometer_datasource.dart'
    as _i761;
import '../../features/heatmap/data/datasources/heatmap_local_data_source.dart'
    as _i652;
import '../../features/heatmap/data/datasources/position_datasource.dart'
    as _i989;
import '../../features/heatmap/data/repositories/heatmap_repository_impl.dart'
    as _i531;
import '../../features/heatmap/domain/repositories/barometer_source.dart'
    as _i233;
import '../../features/heatmap/domain/repositories/heatmap_repository.dart'
    as _i747;
import '../../features/heatmap/domain/repositories/position_source.dart'
    as _i822;
import '../../features/heatmap/domain/services/connected_signal_service.dart'
    as _i192;
import '../../features/heatmap/domain/services/connected_signal_smoother.dart'
    as _i106;
import '../../features/heatmap/domain/services/heatmap_manager.dart' as _i869;
import '../../features/heatmap/domain/services/heatmap_placement_service.dart'
    as _i858;
import '../../features/heatmap/domain/services/position_tracker.dart' as _i104;
import '../../features/heatmap/domain/services/signal_tracker.dart' as _i1072;
import '../../features/heatmap/domain/services/survey_guidance_service.dart'
    as _i904;
import '../../features/heatmap/domain/usecases/get_heatmap_sessions_usecase.dart'
    as _i716;
import '../../features/heatmap/domain/usecases/record_heatmap_point_usecase.dart'
    as _i737;
import '../../features/heatmap/presentation/bloc/heatmap_bloc.dart' as _i931;
import '../../features/monitoring/data/datasources/background_watch_log.dart'
    as _i553;
import '../../features/monitoring/data/repositories/monitoring_repository_impl.dart'
    as _i592;
import '../../features/monitoring/data/repositories/topology_repository_impl.dart'
    as _i21;
import '../../features/monitoring/data/services/background_monitor_impl.dart'
    as _i190;
import '../../features/monitoring/domain/repositories/monitoring_repository.dart'
    as _i365;
import '../../features/monitoring/domain/repositories/topology_repository.dart'
    as _i244;
import '../../features/monitoring/domain/services/background_findings_importer.dart'
    as _i72;
import '../../features/monitoring/domain/services/background_monitor.dart'
    as _i167;
import '../../features/monitoring/domain/services/topology_builder.dart'
    as _i892;
import '../../features/monitoring/domain/usecases/get_topology_usecase.dart'
    as _i422;
import '../../features/monitoring/domain/usecases/ping_node_usecase.dart'
    as _i534;
import '../../features/monitoring/presentation/bloc/monitoring_bloc.dart'
    as _i613;
import '../../features/monitoring/presentation/bloc/topology_bloc.dart' as _i95;
import '../../features/network_scan/data/datasources/arp_data_source.dart'
    as _i1066;
import '../../features/network_scan/data/datasources/lan_scan_history_local_data_source.dart'
    as _i190;
import '../../features/network_scan/data/datasources/mdns_data_source.dart'
    as _i165;
import '../../features/network_scan/data/datasources/netbios_data_source.dart'
    as _i200;
import '../../features/network_scan/data/datasources/port_scan_data_source.dart'
    as _i978;
import '../../features/network_scan/data/datasources/upnp_data_source.dart'
    as _i119;
import '../../features/network_scan/data/repositories/network_scan_repository_impl.dart'
    as _i551;
import '../../features/network_scan/data/repositories/port_scan_repository_impl.dart'
    as _i27;
import '../../features/network_scan/data/stores/device_nickname_store.dart'
    as _i15;
import '../../features/network_scan/domain/repositories/arp_table_reader.dart'
    as _i220;
import '../../features/network_scan/domain/repositories/lan_scan_history_repository.dart'
    as _i512;
import '../../features/network_scan/domain/repositories/network_scan_repository.dart'
    as _i1073;
import '../../features/network_scan/domain/repositories/port_scan_repository.dart'
    as _i269;
import '../../features/network_scan/domain/services/host_trust_classifier.dart'
    as _i970;
import '../../features/network_scan/domain/services/new_device_detector.dart'
    as _i505;
import '../../features/network_scan/domain/usecases/port_scan_usecase.dart'
    as _i160;
import '../../features/network_scan/presentation/bloc/network_scan_bloc.dart'
    as _i739;
import '../../features/one_tap/presentation/bloc/one_tap_cubit.dart' as _i198;
import '../../features/performance/data/repositories/speed_test_history_repository_impl.dart'
    as _i77;
import '../../features/performance/data/repositories/speed_test_repository_impl.dart'
    as _i275;
import '../../features/performance/data/services/scheduled_speed_probe_impl.dart'
    as _i858;
import '../../features/performance/domain/repositories/speed_test_history_repository.dart'
    as _i885;
import '../../features/performance/domain/repositories/speed_test_repository.dart'
    as _i389;
import '../../features/performance/domain/services/home_line_samples.dart'
    as _i37;
import '../../features/performance/domain/services/home_network_registry.dart'
    as _i554;
import '../../features/performance/domain/services/isp_evidence_composer.dart'
    as _i863;
import '../../features/performance/domain/services/measurement_context_service.dart'
    as _i601;
import '../../features/performance/domain/services/scheduled_probe_importer.dart'
    as _i250;
import '../../features/performance/domain/services/scheduled_speed_probe.dart'
    as _i901;
import '../../features/performance/domain/usecases/compare_plan_speed_usecase.dart'
    as _i565;
import '../../features/performance/domain/usecases/run_speed_test_usecase.dart'
    as _i510;
import '../../features/performance/presentation/bloc/performance_bloc.dart'
    as _i58;
import '../../features/performance/presentation/bloc/plan_comparison_cubit.dart'
    as _i455;
import '../../features/ping_stabilizer/data/datasources/ping_stabilizer_channel.dart'
    as _i1014;
import '../../features/ping_stabilizer/data/datasources/ping_stabilizer_settings_store.dart'
    as _i544;
import '../../features/ping_stabilizer/data/datasources/stun_probe_datasource.dart'
    as _i151;
import '../../features/ping_stabilizer/data/repositories/call_health_repository_impl.dart'
    as _i251;
import '../../features/ping_stabilizer/data/repositories/ping_stabilizer_repository_impl.dart'
    as _i934;
import '../../features/ping_stabilizer/domain/repositories/call_health_repository.dart'
    as _i347;
import '../../features/ping_stabilizer/domain/repositories/ping_stabilizer_repository.dart'
    as _i852;
import '../../features/ping_stabilizer/domain/usecases/apply_dns_usecase.dart'
    as _i577;
import '../../features/ping_stabilizer/domain/usecases/assess_call_health_usecase.dart'
    as _i579;
import '../../features/ping_stabilizer/domain/usecases/baseline_ping_usecase.dart'
    as _i646;
import '../../features/ping_stabilizer/domain/usecases/benchmark_dns_usecase.dart'
    as _i886;
import '../../features/ping_stabilizer/domain/usecases/observe_live_stats_usecase.dart'
    as _i761;
import '../../features/ping_stabilizer/domain/usecases/start_stabilization_usecase.dart'
    as _i875;
import '../../features/ping_stabilizer/domain/usecases/stop_stabilization_usecase.dart'
    as _i932;
import '../../features/ping_stabilizer/presentation/bloc/call_health_cubit.dart'
    as _i840;
import '../../features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart'
    as _i548;
import '../../features/play_session/data/datasources/play_session_channel.dart'
    as _i434;
import '../../features/play_session/data/repositories/play_session_repository_impl.dart'
    as _i586;
import '../../features/play_session/domain/repositories/play_session_repository.dart'
    as _i308;
import '../../features/play_session/presentation/bloc/play_session_cubit.dart'
    as _i336;
import '../../features/reports/data/repositories/report_export_repository_impl.dart'
    as _i953;
import '../../features/reports/data/services/local_data_export_service_impl.dart'
    as _i731;
import '../../features/reports/domain/repositories/report_export_repository.dart'
    as _i119;
import '../../features/reports/domain/services/home_health_report_builder.dart'
    as _i648;
import '../../features/reports/domain/services/local_data_export_service.dart'
    as _i743;
import '../../features/reports/domain/usecases/generate_report_usecase.dart'
    as _i367;
import '../../features/reports/presentation/bloc/home_health_cubit.dart'
    as _i529;
import '../../features/reports/presentation/bloc/reports_bloc.dart' as _i554;
import '../../features/security/data/datasources/breach_data_source.dart'
    as _i876;
import '../../features/security/data/datasources/dns_test_data_source.dart'
    as _i991;
import '../../features/security/data/datasources/network_probe_data_source.dart'
    as _i646;
import '../../features/security/data/datasources/security_local_data_source.dart'
    as _i499;
import '../../features/security/data/datasources/vulnerability_data_source.dart'
    as _i5;
import '../../features/security/data/datasources/vulnerability_db_meta_data_source.dart'
    as _i656;
import '../../features/security/data/repositories/security_repository_impl.dart'
    as _i997;
import '../../features/security/data/stores/network_context_override_store.dart'
    as _i256;
import '../../features/security/data/stores/router_hardening_store.dart'
    as _i172;
import '../../features/security/domain/repositories/security_repository.dart'
    as _i578;
import '../../features/security/domain/services/auto_trust_policy.dart'
    as _i1025;
import '../../features/security/domain/services/captive_portal_detector.dart'
    as _i363;
import '../../features/security/domain/services/evil_twin_classifier.dart'
    as _i333;
import '../../features/security/domain/services/evil_twin_explainer.dart'
    as _i618;
import '../../features/security/domain/services/gateway_drift_detector.dart'
    as _i187;
import '../../features/security/domain/services/mesh_vendor_database.dart'
    as _i641;
import '../../features/security/domain/services/network_context_inferrer.dart'
    as _i241;
import '../../features/security/domain/services/network_context_resolver.dart'
    as _i640;
import '../../features/security/domain/services/notification_throttle.dart'
    as _i167;
import '../../features/security/domain/usecases/analyze_network_security_usecase.dart'
    as _i87;
import '../../features/security/domain/usecases/arp_spoofing_detector.dart'
    as _i151;
import '../../features/security/domain/usecases/check_password_breach_usecase.dart'
    as _i130;
import '../../features/security/domain/usecases/check_router_vulnerability_usecase.dart'
    as _i923;
import '../../features/security/domain/usecases/dns_leak_test_usecase.dart'
    as _i315;
import '../../features/security/domain/usecases/dns_security_usecase.dart'
    as _i927;
import '../../features/security/domain/usecases/security_analyzer.dart'
    as _i471;
import '../../features/security/presentation/bloc/breach_monitor_cubit.dart'
    as _i712;
import '../../features/security/presentation/bloc/notification/notification_bloc.dart'
    as _i796;
import '../../features/security/presentation/bloc/security_bloc.dart' as _i676;
import '../../features/security/presentation/bloc/wifi_details_bloc.dart'
    as _i361;
import '../../features/wifi_scan/data/datasources/android_wifi_data_source.dart'
    as _i672;
import '../../features/wifi_scan/data/datasources/channel_rating_local_data_source.dart'
    as _i305;
import '../../features/wifi_scan/data/datasources/linux_wifi_data_source.dart'
    as _i653;
import '../../features/wifi_scan/data/datasources/scan_snapshot_builder.dart'
    as _i113;
import '../../features/wifi_scan/data/datasources/wifi_data_source.dart'
    as _i1012;
import '../../features/wifi_scan/data/datasources/wifi_scan_history_local_data_source.dart'
    as _i239;
import '../../features/wifi_scan/data/repositories/channel_rating_repository_impl.dart'
    as _i671;
import '../../features/wifi_scan/data/repositories/wifi_repository_impl.dart'
    as _i433;
import '../../features/wifi_scan/data/services/favorites_store.dart' as _i696;
import '../../features/wifi_scan/domain/repositories/channel_rating_repository.dart'
    as _i332;
import '../../features/wifi_scan/domain/repositories/wifi_repository.dart'
    as _i1027;
import '../../features/wifi_scan/domain/services/channel_rating_engine.dart'
    as _i969;
import '../../features/wifi_scan/domain/services/live_scan_service.dart'
    as _i543;
import '../../features/wifi_scan/domain/services/scan_session_store.dart'
    as _i797;
import '../../features/wifi_scan/domain/usecases/get_historical_best_channel.dart'
    as _i519;
import '../../features/wifi_scan/domain/usecases/scan_wifi.dart' as _i451;
import '../../features/wifi_scan/presentation/bloc/wifi_scan_bloc.dart'
    as _i968;
import '../l10n/locale_cubit.dart' as _i171;
import '../network/connectivity_watcher.dart' as _i149;
import '../network/local_link.dart' as _i576;
import '../notifications/in_app_alert_listener.dart' as _i726;
import '../router/launch_routes.dart' as _i598;
import '../services/data_retention_service.dart' as _i533;
import '../services/device_traces.dart' as _i386;
import '../services/image_watermark_service.dart' as _i429;
import '../services/notification_service.dart' as _i941;
import '../settings/app_settings_store.dart' as _i6;
import '../storage/app_database.dart' as _i690;
import '../storage/hive_storage_service.dart' as _i131;
import '../storage/oui_database_service.dart' as _i1050;
import '../storage/secure_storage_service.dart' as _i666;
import '../theme/theme_cubit.dart' as _i611;
import '../utils/oui_lookup.dart' as _i683;
import 'di_module.dart' as _i211;
import 'storage_module.dart' as _i371;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final storageModule = _$StorageModule();
    gh.lazySingleton<_i846.NetworkInfo>(() => appModule.networkInfo);
    gh.lazySingleton<_i797.WiFiScan>(() => appModule.wifiScan);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage,
    );
    gh.lazySingleton<_i149.ConnectivityWatcher>(
      () => _i149.ConnectivityWatcher(),
    );
    gh.lazySingleton<_i576.LocalLink>(() => _i576.LocalLink());
    gh.lazySingleton<_i726.InAppAlertListener>(
      () => _i726.InAppAlertListener(),
    );
    gh.lazySingleton<_i598.LaunchRoutes>(() => _i598.LaunchRoutes());
    gh.lazySingleton<_i386.DeviceTraces>(() => _i386.DeviceTraces());
    gh.lazySingleton<_i429.ImageWatermarkService>(
      () => _i429.ImageWatermarkService(),
    );
    gh.lazySingleton<_i941.NotificationService>(
      () => _i941.NotificationService(),
    );
    gh.lazySingleton<_i131.HiveStorageService>(
      () => _i131.HiveStorageService(),
    );
    gh.lazySingleton<_i1050.OuiDatabaseService>(
      () => _i1050.OuiDatabaseService(),
    );
    gh.lazySingleton<_i230.ConnectionSnapshotService>(
      () => _i230.ConnectionSnapshotService(),
    );
    gh.lazySingleton<_i972.DiagnosisExplainer>(
      () => const _i972.DiagnosisExplainer(),
    );
    gh.lazySingleton<_i520.DiagnosisReportComposer>(
      () => const _i520.DiagnosisReportComposer(),
    );
    gh.lazySingleton<_i647.LatestCheck>(() => _i647.LatestCheck());
    gh.lazySingleton<_i856.GetNetworkHealthScoreUseCase>(
      () => _i856.GetNetworkHealthScoreUseCase(),
    );
    gh.lazySingleton<_i106.ConnectedSignalSmoother>(
      () => const _i106.ConnectedSignalSmoother(),
    );
    gh.lazySingleton<_i858.HeatmapPlacementService>(
      () => const _i858.HeatmapPlacementService(),
    );
    gh.lazySingleton<_i904.SurveyGuidanceService>(
      () => const _i904.SurveyGuidanceService(),
    );
    gh.lazySingleton<_i892.TopologyBuilder>(() => _i892.TopologyBuilder());
    gh.lazySingleton<_i165.MdnsDataSource>(() => _i165.MdnsDataSource());
    gh.lazySingleton<_i200.NetbiosDataSource>(() => _i200.NetbiosDataSource());
    gh.lazySingleton<_i119.UpnpDataSource>(() => _i119.UpnpDataSource());
    gh.lazySingleton<_i970.HostTrustClassifier>(
      () => const _i970.HostTrustClassifier(),
    );
    gh.lazySingleton<_i863.IspEvidenceComposer>(
      () => const _i863.IspEvidenceComposer(),
    );
    gh.lazySingleton<_i1014.PingStabilizerChannel>(
      () => _i1014.PingStabilizerChannel(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i434.PlaySessionChannel>(
      () => _i434.PlaySessionChannel(),
    );
    gh.lazySingleton<_i876.BreachDataSource>(() => _i876.BreachDataSource());
    gh.lazySingleton<_i991.DnsDataSource>(() => _i991.DnsDataSource());
    gh.lazySingleton<_i646.NetworkProbeDataSource>(
      () => const _i646.NetworkProbeDataSource(),
    );
    gh.lazySingleton<_i656.VulnerabilityDbMetaDataSource>(
      () => _i656.VulnerabilityDbMetaDataSource(),
    );
    gh.lazySingleton<_i1025.AutoTrustPolicy>(
      () => const _i1025.AutoTrustPolicy(),
    );
    gh.lazySingleton<_i618.EvilTwinExplainer>(
      () => const _i618.EvilTwinExplainer(),
    );
    gh.lazySingleton<_i187.GatewayDriftDetector>(
      () => const _i187.GatewayDriftDetector(),
    );
    gh.lazySingleton<_i641.MeshVendorDatabase>(
      () => const _i641.MeshVendorDatabase(),
    );
    gh.lazySingleton<_i241.NetworkContextInferrer>(
      () => const _i241.NetworkContextInferrer(),
    );
    gh.lazySingleton<_i167.NotificationThrottle>(
      () => _i167.NotificationThrottle(),
    );
    gh.lazySingleton<_i969.ChannelRatingEngine>(
      () => _i969.ChannelRatingEngine(),
    );
    gh.lazySingleton<_i852.PingStabilizerRepository>(
      () => _i934.PingStabilizerRepositoryImpl(
        gh<_i1014.PingStabilizerChannel>(),
      ),
    );
    gh.lazySingleton<_i683.OuiLookup>(
      () => _i683.OuiLookup(gh<_i1050.OuiDatabaseService>()),
    );
    gh.lazySingleton<_i233.BarometerDataSource>(
      () => _i761.BarometerDataSourceImpl(),
    );
    gh.lazySingleton<_i119.ReportExportRepository>(
      () => _i953.ReportExportRepositoryImpl(),
    );
    gh.factory<_i113.ScanSnapshotBuilder>(
      () => _i113.ScanSnapshotBuilder(gh<_i683.OuiLookup>()),
    );
    gh.lazySingleton<_i5.VulnerabilityDataSource>(
      () => _i5.VulnerabilityDataSourceImpl(),
    );
    gh.lazySingleton<_i151.StunProbeDataSource>(
      () => _i151.StunProbeDataSourceImpl(),
    );
    gh.lazySingleton<_i192.ConnectedSignalService>(
      () => _i192.ConnectedSignalServiceImpl(),
    );
    gh.lazySingleton<_i505.NewDeviceDetector>(
      () => _i505.NewDeviceDetector(
        gh<_i131.HiveStorageService>(),
        gh<_i846.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i901.ScheduledSpeedProbe>(
      () => _i858.ScheduledSpeedProbeImpl(),
    );
    gh.lazySingleton<_i167.BackgroundMonitor>(
      () => _i190.BackgroundMonitorImpl(),
    );
    gh.lazySingleton<_i389.SpeedTestRepository>(
      () => const _i275.SpeedTestRepositoryImpl(),
    );
    gh.lazySingleton<_i653.LinuxWifiDataSource>(
      () => _i653.LinuxWifiDataSource(gh<_i113.ScanSnapshotBuilder>()),
    );
    gh.lazySingleton<_i822.PositionDataSource>(
      () => _i989.PositionDataSourceImpl(),
    );
    gh.lazySingleton<_i308.PlaySessionRepository>(
      () => _i586.PlaySessionRepositoryImpl(
        gh<_i434.PlaySessionChannel>(),
        gh<_i1014.PingStabilizerChannel>(),
        gh<_i131.HiveStorageService>(),
      ),
    );
    gh.lazySingleton<_i333.EvilTwinClassifier>(
      () => _i333.EvilTwinClassifier(meshDb: gh<_i641.MeshVendorDatabase>()),
    );
    gh.lazySingleton<_i544.PingStabilizerSettingsStore>(
      () => _i544.PingStabilizerSettingsStore(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i130.CheckPasswordBreachUsecase>(
      () => _i130.CheckPasswordBreachUsecase(gh<_i876.BreachDataSource>()),
    );
    gh.lazySingleton<_i171.LocaleCubit>(
      () => _i171.LocaleCubit(gh<_i131.HiveStorageService>()),
    );
    await gh.lazySingletonAsync<_i6.AppSettingsStore>(
      () {
        final i = _i6.AppSettingsStore(gh<_i131.HiveStorageService>());
        return i.init().then((_) => i);
      },
      preResolve: true,
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i611.ThemeCubit>(
      () => _i611.ThemeCubit(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i391.DeviceLabelOverrideStore>(
      () => _i391.DeviceLabelOverrideStore(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i652.HeatmapLocalDataSource>(
      () => _i652.HeatmapLocalDataSource(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i553.BackgroundWatchLog>(
      () => _i553.BackgroundWatchLog(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i15.DeviceNicknameStore>(
      () => _i15.DeviceNicknameStore(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i256.NetworkContextOverrideStore>(
      () => _i256.NetworkContextOverrideStore(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i172.RouterHardeningStore>(
      () => _i172.RouterHardeningStore(gh<_i131.HiveStorageService>()),
    );
    gh.lazySingleton<_i696.FavoritesStore>(
      () => _i696.FavoritesStore(gh<_i131.HiveStorageService>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i577.ApplyDnsUseCase>(
      () => _i577.ApplyDnsUseCase(gh<_i852.PingStabilizerRepository>()),
    );
    gh.lazySingleton<_i886.BenchmarkDnsUseCase>(
      () => _i886.BenchmarkDnsUseCase(gh<_i852.PingStabilizerRepository>()),
    );
    gh.lazySingleton<_i761.ObserveLiveStatsUseCase>(
      () => _i761.ObserveLiveStatsUseCase(gh<_i852.PingStabilizerRepository>()),
    );
    gh.lazySingleton<_i875.StartStabilizationUseCase>(
      () =>
          _i875.StartStabilizationUseCase(gh<_i852.PingStabilizerRepository>()),
    );
    gh.lazySingleton<_i932.StopStabilizationUseCase>(
      () =>
          _i932.StopStabilizationUseCase(gh<_i852.PingStabilizerRepository>()),
    );
    gh.lazySingleton<_i978.PortScanDataSource>(
      () => _i978.PortScanDataSource(gh<_i6.AppSettingsStore>()),
    );
    gh.lazySingleton<_i666.SecureStorageService>(
      () => _i666.SecureStorageService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i640.NetworkContextResolver>(
      () => _i640.NetworkContextResolver(
        gh<_i241.NetworkContextInferrer>(),
        gh<_i256.NetworkContextOverrideStore>(),
        gh<_i6.AppSettingsStore>(),
      ),
    );
    gh.lazySingleton<_i265.OnnxDeviceClassifierService>(
      () => _i265.OnnxDeviceClassifierService(
        gh<_i391.DeviceLabelOverrideStore>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i632.ConnectionCompareCubit>(
      () => _i632.ConnectionCompareCubit(gh<_i230.ConnectionSnapshotService>()),
    );
    gh.lazySingleton<_i367.GenerateReportUseCase>(
      () => _i367.GenerateReportUseCase(gh<_i119.ReportExportRepository>()),
    );
    gh.lazySingleton<_i1066.ArpDataSource>(
      () =>
          _i1066.ArpDataSource(gh<_i683.OuiLookup>(), gh<_i846.NetworkInfo>()),
    );
    gh.lazySingleton<_i927.DnsSecurityUseCase>(
      () => _i927.DnsSecurityUseCase(gh<_i646.NetworkProbeDataSource>()),
    );
    gh.lazySingleton<_i672.AndroidWifiDataSource>(
      () => _i672.AndroidWifiDataSource(
        gh<_i113.ScanSnapshotBuilder>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i797.WiFiScan>(),
      ),
    );
    gh.lazySingleton<_i350.DiagnoseUseCase>(
      () => _i350.DiagnoseUseCase(gh<_i969.ChannelRatingEngine>()),
    );
    gh.lazySingleton<_i554.HomeNetworkRegistry>(
      () => _i554.HomeNetworkRegistry(
        gh<_i131.HiveStorageService>(),
        gh<_i901.ScheduledSpeedProbe>(),
      ),
    );
    gh.lazySingleton<_i648.HomeHealthReportBuilder>(
      () => _i648.HomeHealthReportBuilder(gh<_i970.HostTrustClassifier>()),
    );
    gh.factory<_i554.ReportsBloc>(
      () => _i554.ReportsBloc(gh<_i367.GenerateReportUseCase>()),
    );
    gh.lazySingleton<_i747.HeatmapRepository>(
      () => _i531.HeatmapRepositoryImpl(gh<_i652.HeatmapLocalDataSource>()),
    );
    gh.lazySingleton<_i347.CallHealthRepository>(
      () => _i251.CallHealthRepositoryImpl(gh<_i151.StunProbeDataSource>()),
    );
    gh.lazySingleton<_i315.DnsLeakTestUsecase>(
      () => _i315.DnsLeakTestUsecase(gh<_i991.DnsDataSource>()),
    );
    gh.factory<_i336.PlaySessionCubit>(
      () => _i336.PlaySessionCubit(gh<_i308.PlaySessionRepository>()),
    );
    gh.lazySingleton<_i363.CaptivePortalDetector>(
      () => _i363.CaptivePortalDetector(
        gh<_i846.NetworkInfo>(),
        gh<_i646.NetworkProbeDataSource>(),
      ),
    );
    gh.factory<_i712.BreachMonitorCubit>(
      () => _i712.BreachMonitorCubit(gh<_i130.CheckPasswordBreachUsecase>()),
    );
    gh.lazySingleton<_i510.RunSpeedTestUseCase>(
      () => _i510.RunSpeedTestUseCase(gh<_i389.SpeedTestRepository>()),
    );
    gh.lazySingleton<_i104.PositionTracker>(
      () => _i104.PositionTracker(gh<_i822.PositionDataSource>()),
    );
    gh.lazySingleton<_i269.PortScanRepository>(
      () => _i27.PortScanRepositoryImpl(gh<_i978.PortScanDataSource>()),
    );
    gh.lazySingleton<_i220.ArpTableReader>(
      () => appModule.arpTableReader(gh<_i1066.ArpDataSource>()),
    );
    gh.lazySingleton<_i471.SecurityAnalyzer>(
      () => _i471.SecurityAnalyzer(gh<_i333.EvilTwinClassifier>()),
    );
    gh.lazySingleton<_i151.ArpSpoofingDetector>(
      () => _i151.ArpSpoofingDetector(
        gh<_i220.ArpTableReader>(),
        gh<_i846.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i1012.WifiDataSource>(
      () => appModule.wifiDataSource(
        gh<_i672.AndroidWifiDataSource>(),
        gh<_i653.LinuxWifiDataSource>(),
      ),
    );
    gh.lazySingleton<_i579.AssessCallHealthUseCase>(
      () => _i579.AssessCallHealthUseCase(gh<_i347.CallHealthRepository>()),
    );
    gh.lazySingleton<_i690.AppDatabase>(
      () => _i690.AppDatabase(
        gh<_i666.SecureStorageService>(),
        gh<_i131.HiveStorageService>(),
      ),
    );
    gh.lazySingleton<_i239.WifiScanHistoryLocalDataSource>(
      () => _i239.WifiScanHistoryLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i1073.NetworkScanRepository>(
      () => _i551.NetworkScanRepositoryImpl(
        gh<_i1066.ArpDataSource>(),
        gh<_i165.MdnsDataSource>(),
        gh<_i119.UpnpDataSource>(),
        gh<_i200.NetbiosDataSource>(),
        gh<_i265.OnnxDeviceClassifierService>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i576.LocalLink>(),
      ),
    );
    gh.factory<_i840.CallHealthCubit>(
      () => _i840.CallHealthCubit(gh<_i579.AssessCallHealthUseCase>()),
    );
    gh.lazySingleton<_i716.GetHeatmapSessionsUsecase>(
      () => _i716.GetHeatmapSessionsUsecase(gh<_i747.HeatmapRepository>()),
    );
    gh.lazySingleton<_i737.RecordHeatmapPointUsecase>(
      () => _i737.RecordHeatmapPointUsecase(gh<_i747.HeatmapRepository>()),
    );
    gh.lazySingleton<_i1027.WifiRepository>(
      () => _i433.WifiRepositoryImpl(gh<_i1012.WifiDataSource>()),
    );
    gh.lazySingleton<_i365.MonitoringRepository>(
      () => _i592.MonitoringRepositoryImpl(
        gh<_i1027.WifiRepository>(),
        gh<_i192.ConnectedSignalService>(),
      ),
    );
    gh.lazySingleton<_i797.ScanSessionStore>(
      () => _i797.ScanSessionStore(gh<_i239.WifiScanHistoryLocalDataSource>()),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i160.PortScanUseCase>(
      () => _i160.PortScanUseCase(gh<_i269.PortScanRepository>()),
    );
    gh.lazySingleton<_i244.TopologyRepository>(
      () => _i21.TopologyRepositoryImpl(
        gh<_i846.NetworkInfo>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i1073.NetworkScanRepository>(),
        gh<_i892.TopologyBuilder>(),
        gh<_i576.LocalLink>(),
      ),
    );
    gh.lazySingleton<_i422.GetTopologyUseCase>(
      () => _i422.GetTopologyUseCase(gh<_i244.TopologyRepository>()),
    );
    gh.lazySingleton<_i534.PingNodeUseCase>(
      () => _i534.PingNodeUseCase(gh<_i244.TopologyRepository>()),
    );
    gh.factory<_i739.NetworkScanBloc>(
      () => _i739.NetworkScanBloc(
        gh<_i1073.NetworkScanRepository>(),
        gh<_i505.NewDeviceDetector>(),
        gh<_i6.AppSettingsStore>(),
      ),
    );
    gh.lazySingleton<_i646.BaselinePingUseCase>(
      () => _i646.BaselinePingUseCase(gh<_i534.PingNodeUseCase>()),
    );
    gh.lazySingleton<_i955.ScoreHistoryLocalDataSource>(
      () => _i955.ScoreHistoryLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i499.SecurityLocalDataSource>(
      () => _i499.SecurityLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i885.SpeedTestHistoryRepository>(
      () => _i77.SpeedTestHistoryRepositoryImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i601.MeasurementContextService>(
      () => _i601.MeasurementContextService(
        gh<_i149.ConnectivityWatcher>(),
        gh<_i192.ConnectedSignalService>(),
        gh<_i230.ConnectionSnapshotService>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i256.NetworkContextOverrideStore>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i554.HomeNetworkRegistry>(),
      ),
    );
    gh.lazySingleton<_i451.ScanWifi>(
      () => _i451.ScanWifi(gh<_i1027.WifiRepository>()),
    );
    gh.lazySingleton<_i512.LanScanHistoryRepository>(
      () => _i190.LanScanHistoryLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i305.ChannelRatingLocalDataSource>(
      () => _i305.ChannelRatingLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i13.DiagnosticsRepository>(
      () => _i901.DiagnosticsRepositoryImpl(
        gh<_i510.RunSpeedTestUseCase>(),
        gh<_i991.DnsDataSource>(),
        gh<_i192.ConnectedSignalService>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i534.PingNodeUseCase>(),
        gh<_i846.NetworkInfo>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i451.ScanWifi>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i601.MeasurementContextService>(),
        gh<_i852.PingStabilizerRepository>(),
      ),
    );
    gh.lazySingleton<_i394.DiagnosisHistoryRepository>(
      () => _i565.DiagnosisHistoryRepositoryImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i1072.SignalTracker>(
      () => _i1072.SignalTracker(
        gh<_i192.ConnectedSignalService>(),
        gh<_i106.ConnectedSignalSmoother>(),
        gh<_i451.ScanWifi>(),
        gh<_i846.NetworkInfo>(),
      ),
    );
    gh.factory<_i968.WifiScanBloc>(
      () => _i968.WifiScanBloc(
        gh<_i451.ScanWifi>(),
        gh<_i696.FavoritesStore>(),
        gh<_i797.ScanSessionStore>(),
      ),
    );
    gh.lazySingleton<_i250.ScheduledProbeImporter>(
      () => _i250.ScheduledProbeImporter(
        gh<_i901.ScheduledSpeedProbe>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i554.HomeNetworkRegistry>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i95.TopologyBloc>(
      () => _i95.TopologyBloc(
        gh<_i422.GetTopologyUseCase>(),
        gh<_i534.PingNodeUseCase>(),
        gh<_i244.TopologyRepository>(),
      ),
    );
    gh.lazySingleton<_i543.LiveScanService>(
      () => _i543.LiveScanService(
        gh<_i451.ScanWifi>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i6.AppSettingsStore>(),
      ),
    );
    gh.lazySingleton<_i548.PingStabilizerCubit>(
      () => _i548.PingStabilizerCubit(
        gh<_i875.StartStabilizationUseCase>(),
        gh<_i932.StopStabilizationUseCase>(),
        gh<_i761.ObserveLiveStatsUseCase>(),
        gh<_i886.BenchmarkDnsUseCase>(),
        gh<_i577.ApplyDnsUseCase>(),
        gh<_i646.BaselinePingUseCase>(),
        gh<_i852.PingStabilizerRepository>(),
        gh<_i544.PingStabilizerSettingsStore>(),
        gh<_i647.LatestCheck>(),
      ),
    );
    gh.factory<_i58.PerformanceBloc>(
      () => _i58.PerformanceBloc(
        gh<_i510.RunSpeedTestUseCase>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i601.MeasurementContextService>(),
      ),
    );
    gh.lazySingleton<_i743.LocalDataExportService>(
      () => _i731.LocalDataExportServiceImpl(
        gh<_i239.WifiScanHistoryLocalDataSource>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i394.DiagnosisHistoryRepository>(),
        gh<_i499.SecurityLocalDataSource>(),
        gh<_i305.ChannelRatingLocalDataSource>(),
        gh<_i652.HeatmapLocalDataSource>(),
        gh<_i512.LanScanHistoryRepository>(),
        gh<_i955.ScoreHistoryLocalDataSource>(),
        gh<_i391.DeviceLabelOverrideStore>(),
        gh<_i696.FavoritesStore>(),
        gh<_i131.HiveStorageService>(),
      ),
    );
    gh.lazySingleton<_i37.HomeLineSamples>(
      () => _i37.HomeLineSamples(
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i256.NetworkContextOverrideStore>(),
      ),
    );
    gh.lazySingleton<_i578.SecurityRepository>(
      () => _i997.SecurityRepositoryImpl(
        gh<_i499.SecurityLocalDataSource>(),
        gh<_i941.NotificationService>(),
        gh<_i471.SecurityAnalyzer>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i991.DnsDataSource>(),
        gh<_i5.VulnerabilityDataSource>(),
        gh<_i151.ArpSpoofingDetector>(),
        gh<_i927.DnsSecurityUseCase>(),
        gh<_i1073.NetworkScanRepository>(),
        gh<_i187.GatewayDriftDetector>(),
        gh<_i363.CaptivePortalDetector>(),
        gh<_i846.NetworkInfo>(),
        gh<_i167.NotificationThrottle>(),
        gh<_i1025.AutoTrustPolicy>(),
      ),
    );
    gh.lazySingleton<_i533.DataRetentionService>(
      () => _i533.DataRetentionService(
        gh<_i690.AppDatabase>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i499.SecurityLocalDataSource>(),
        gh<_i305.ChannelRatingLocalDataSource>(),
        gh<_i239.WifiScanHistoryLocalDataSource>(),
        gh<_i652.HeatmapLocalDataSource>(),
        gh<_i512.LanScanHistoryRepository>(),
        gh<_i391.DeviceLabelOverrideStore>(),
        gh<_i696.FavoritesStore>(),
        gh<_i955.ScoreHistoryLocalDataSource>(),
        gh<_i256.NetworkContextOverrideStore>(),
        gh<_i172.RouterHardeningStore>(),
        gh<_i394.DiagnosisHistoryRepository>(),
        gh<_i15.DeviceNicknameStore>(),
        gh<_i505.NewDeviceDetector>(),
        gh<_i553.BackgroundWatchLog>(),
        gh<_i554.HomeNetworkRegistry>(),
        gh<_i386.DeviceTraces>(),
      ),
    );
    gh.lazySingleton<_i869.HeatmapManager>(
      () => _i869.HeatmapManager(
        gh<_i1072.SignalTracker>(),
        gh<_i104.PositionTracker>(),
        gh<_i747.HeatmapRepository>(),
        gh<_i233.BarometerDataSource>(),
      ),
    );
    gh.lazySingleton<_i332.ChannelRatingRepository>(
      () => _i671.ChannelRatingRepositoryImpl(
        gh<_i305.ChannelRatingLocalDataSource>(),
      ),
    );
    gh.factory<_i516.DiagnosticsBloc>(
      () => _i516.DiagnosticsBloc(
        gh<_i13.DiagnosticsRepository>(),
        gh<_i350.DiagnoseUseCase>(),
        gh<_i972.DiagnosisExplainer>(),
        gh<_i394.DiagnosisHistoryRepository>(),
        gh<_i647.LatestCheck>(),
      ),
    );
    gh.lazySingleton<_i519.GetBestHistoricalChannel>(
      () => _i519.GetBestHistoricalChannel(gh<_i332.ChannelRatingRepository>()),
    );
    gh.lazySingleton<_i87.AnalyzeNetworkSecurityUseCase>(
      () => _i87.AnalyzeNetworkSecurityUseCase(gh<_i578.SecurityRepository>()),
    );
    gh.lazySingleton<_i923.CheckRouterVulnerabilityUseCase>(
      () =>
          _i923.CheckRouterVulnerabilityUseCase(gh<_i578.SecurityRepository>()),
    );
    gh.factory<_i796.NotificationBloc>(
      () => _i796.NotificationBloc(gh<_i578.SecurityRepository>()),
    );
    gh.factory<_i198.OneTapCubit>(
      () => _i198.OneTapCubit(
        gh<_i548.PingStabilizerCubit>(),
        gh<_i6.AppSettingsStore>(),
      ),
    );
    gh.factory<_i676.SecurityBloc>(
      () => _i676.SecurityBloc(
        gh<_i578.SecurityRepository>(),
        gh<_i87.AnalyzeNetworkSecurityUseCase>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i315.DnsLeakTestUsecase>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i846.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i72.BackgroundFindingsImporter>(
      () => _i72.BackgroundFindingsImporter(
        gh<_i167.BackgroundMonitor>(),
        gh<_i553.BackgroundWatchLog>(),
        gh<_i578.SecurityRepository>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i931.HeatmapBloc>(
      () => _i931.HeatmapBloc(
        gh<_i716.GetHeatmapSessionsUsecase>(),
        gh<_i747.HeatmapRepository>(),
        gh<_i869.HeatmapManager>(),
        gh<_i1072.SignalTracker>(),
        gh<_i904.SurveyGuidanceService>(),
      ),
    );
    gh.factory<_i361.WifiDetailsBloc>(
      () => _i361.WifiDetailsBloc(gh<_i578.SecurityRepository>()),
    );
    gh.factory<_i58.DashboardCubit>(
      () => _i58.DashboardCubit(
        gh<_i846.NetworkInfo>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i471.SecurityAnalyzer>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i955.ScoreHistoryLocalDataSource>(),
        gh<_i969.ChannelRatingEngine>(),
        gh<_i192.ConnectedSignalService>(),
        gh<_i578.SecurityRepository>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i350.DiagnoseUseCase>(),
        gh<_i856.GetNetworkHealthScoreUseCase>(),
        gh<_i543.LiveScanService>(),
        gh<_i149.ConnectivityWatcher>(),
        gh<_i230.ConnectionSnapshotService>(),
        gh<_i250.ScheduledProbeImporter>(),
        gh<_i72.BackgroundFindingsImporter>(),
        gh<_i553.BackgroundWatchLog>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i647.LatestCheck>(),
      ),
    );
    gh.lazySingleton<_i565.ComparePlanSpeedUseCase>(
      () => _i565.ComparePlanSpeedUseCase(
        gh<_i37.HomeLineSamples>(),
        gh<_i6.AppSettingsStore>(),
      ),
    );
    gh.factory<_i529.HomeHealthCubit>(
      () => _i529.HomeHealthCubit(
        gh<_i648.HomeHealthReportBuilder>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i512.LanScanHistoryRepository>(),
        gh<_i846.NetworkInfo>(),
        gh<_i471.SecurityAnalyzer>(),
        gh<_i640.NetworkContextResolver>(),
        gh<_i578.SecurityRepository>(),
      ),
    );
    gh.factory<_i613.MonitoringBloc>(
      () => _i613.MonitoringBloc(
        gh<_i365.MonitoringRepository>(),
        gh<_i969.ChannelRatingEngine>(),
        gh<_i797.ScanSessionStore>(),
        gh<_i332.ChannelRatingRepository>(),
        gh<_i519.GetBestHistoricalChannel>(),
      ),
    );
    gh.factory<_i455.PlanComparisonCubit>(
      () => _i455.PlanComparisonCubit(
        gh<_i565.ComparePlanSpeedUseCase>(),
        gh<_i6.AppSettingsStore>(),
        gh<_i885.SpeedTestHistoryRepository>(),
        gh<_i863.IspEvidenceComposer>(),
        gh<_i37.HomeLineSamples>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i211.AppModule {}

class _$StorageModule extends _i371.StorageModule {}
