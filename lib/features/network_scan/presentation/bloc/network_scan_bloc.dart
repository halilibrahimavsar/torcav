import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/host_scan_result.dart';
import '../../domain/entities/network_device.dart';
import '../../domain/entities/network_scan_policy.dart';
import '../../domain/entities/network_scan_profile.dart';
import '../../domain/repositories/network_scan_repository.dart';
import '../../domain/services/new_device_detector.dart';
import 'package:torcav/core/settings/app_settings_store.dart';

// Events
abstract class NetworkScanEvent extends Equatable {
  const NetworkScanEvent();
}

class StartNetworkScan extends NetworkScanEvent {
  final String target;
  final NetworkScanProfile profile;
  final PortScanMethod method;
  final bool deepScan;

  const StartNetworkScan({
    required this.target,
    this.profile = NetworkScanProfile.fast,
    this.method = PortScanMethod.auto,
    this.deepScan = false,
  });

  @override
  List<Object?> get props => [target, profile, method, deepScan];
}

class CancelNetworkScan extends NetworkScanEvent {
  const CancelNetworkScan();
  @override
  List<Object?> get props => [];
}

class AcknowledgeLegalRisk extends NetworkScanEvent {
  final bool accepted;
  const AcknowledgeLegalRisk(this.accepted);
  @override
  List<Object?> get props => [accepted];
}

// Internal events
class _HostFound extends NetworkScanEvent {
  final HostScanResult host;
  const _HostFound(this.host);
  @override
  List<Object?> get props => [host];
}

class _ScanComplete extends NetworkScanEvent {
  const _ScanComplete();
  @override
  List<Object?> get props => [];
}

class _ScanFailed extends NetworkScanEvent {
  final String message;
  final String? messageKey;
  const _ScanFailed(this.message, [this.messageKey]);
  @override
  List<Object?> get props => [message, messageKey];
}

// State
abstract class NetworkScanState extends Equatable {
  const NetworkScanState();
  @override
  List<Object?> get props => [];
}

class NetworkScanInitial extends NetworkScanState {}

class NetworkScanConsentRequired extends NetworkScanState {}

class NetworkScanLoading extends NetworkScanState {
  /// Wall-clock time the scan started — used to surface live elapsed-time
  /// and discovery-rate metrics so scan profiles feel measurably different.
  final DateTime startedAt;

  const NetworkScanLoading(this.startedAt);

  @override
  List<Object?> get props => [startedAt];
}

class NetworkScanLoaded extends NetworkScanState {
  final List<NetworkDevice> devices;
  final List<HostScanResult> hosts;
  final List<HostScanResult> newDevices;
  final bool isScanning;

  /// When the in-progress (or just-finished) scan started. Null once a fresh
  /// session has not been run yet.
  final DateTime? scanStartedAt;

  const NetworkScanLoaded({
    required this.devices,
    required this.hosts,
    this.newDevices = const [],
    this.isScanning = false,
    this.scanStartedAt,
  });

  @override
  List<Object?> get props => [
    devices,
    hosts,
    newDevices,
    isScanning,
    scanStartedAt,
  ];
}

class NetworkScanError extends NetworkScanState {
  const NetworkScanError(this.message, {this.messageKey});

  /// Technical detail, for logs.
  final String message;

  /// Localization key for the user-facing sentence; resolve with
  /// `FailureLabels.forKey`. The safety gates below all carry one — their
  /// whole job is explaining a refusal, which is useless untranslated.
  final String? messageKey;

  @override
  List<Object?> get props => [message, messageKey];
}

@injectable
class NetworkScanBloc extends Bloc<NetworkScanEvent, NetworkScanState> {
  final NetworkScanRepository _repository;
  final NewDeviceDetector _newDeviceDetector;
  final AppSettingsStore _settingsStore;

  bool get _consentGiven => _settingsStore.value.lanScanConsentGiven;

  /// The scan that was asked for before consent; it runs once the user
  /// accepts, so "I understand" does what the Scan tap meant.
  StartNetworkScan? _pendingScan;
  StreamSubscription? _scanSubscription;

  // Accumulate partial results so cancel can emit them
  final List<HostScanResult> _activeHosts = [];
  final List<NetworkDevice> _activeDevices = [];
  List<HostScanResult> _activeNewDevices = [];
  DateTime _scanStartedAt = DateTime.now();
  String _target = '';
  int _run = 0;

  NetworkScanBloc(
    this._repository,
    this._newDeviceDetector,
    this._settingsStore,
  ) : super(NetworkScanInitial()) {
    on<StartNetworkScan>(_onStartScan);
    on<CancelNetworkScan>(_onCancelScan);
    on<AcknowledgeLegalRisk>(_onAcknowledgeRisk);
    on<_HostFound>(_onHostFound);
    on<_ScanComplete>(_onScanComplete);
    on<_ScanFailed>(_onScanFailed);
  }

  void _onAcknowledgeRisk(
    AcknowledgeLegalRisk event,
    Emitter<NetworkScanState> emit,
  ) {
    if (event.accepted) {
      _settingsStore.update(
        _settingsStore.value.copyWith(lanScanConsentGiven: true),
      );
      emit(NetworkScanInitial());
      final pending = _pendingScan;
      _pendingScan = null;
      if (pending != null) add(pending);
    } else {
      _pendingScan = null;
      emit(
        const NetworkScanError(
          'Legal acknowledgement required for LAN discovery.',
          messageKey: 'failureScanConsentRequired',
        ),
      );
    }
  }

  Future<void> _onStartScan(
    StartNetworkScan event,
    Emitter<NetworkScanState> emit,
  ) async {
    if (!_consentGiven) {
      _pendingScan = event;
      emit(NetworkScanConsentRequired());
      return;
    }

    if (!NetworkScanPolicy.standard.isTargetSafe(event.target)) {
      emit(
        const NetworkScanError(
          'Scan target exceeds safety limits. Please restrict to /24 or smaller subnets.',
          messageKey: 'failureScanTargetTooLarge',
        ),
      );
      return;
    }

    // ENFORCEMENT: If strictSafetyMode is ON, we block deep scans
    if (_settingsStore.value.strictSafetyMode && event.deepScan) {
      emit(
        const NetworkScanError(
          'Deep scanning is disabled when Strict Safety Mode is active.',
          messageKey: 'failureDeepScanBlocked',
        ),
      );
      return;
    }

    await _scanSubscription?.cancel();
    _scanSubscription = null;
    _activeHosts.clear();
    _activeDevices.clear();
    _activeNewDevices = [];
    _scanStartedAt = DateTime.now();
    _target = event.target;
    _run++;

    emit(NetworkScanLoading(_scanStartedAt));

    _scanSubscription = _repository
        .scanWithProfile(
          event.target,
          profile: event.profile,
          method: event.method,
        )
        .listen(
          (result) => result.fold(
            (failure) => add(_ScanFailed(failure.message, failure.messageKey)),
            (host) => add(_HostFound(host)),
          ),
          onDone: () => add(const _ScanComplete()),
          onError: (Object e) => add(_ScanFailed(e.toString())),
        );
  }

  Future<void> _onCancelScan(
    CancelNetworkScan event,
    Emitter<NetworkScanState> emit,
  ) async {
    await _scanSubscription?.cancel();
    _scanSubscription = null;
    emit(
      NetworkScanLoaded(
        devices: List.from(_activeDevices),
        hosts: List.from(_activeHosts),
        newDevices: List.from(_activeNewDevices),
        scanStartedAt: _scanStartedAt,
      ),
    );
  }

  void _onHostFound(_HostFound event, Emitter<NetworkScanState> emit) {
    final host = event.host;

    final hostIndex = _activeHosts.indexWhere((h) => h.ip == host.ip);
    if (hostIndex != -1) {
      _activeHosts[hostIndex] = host;
    } else {
      _activeHosts.add(host);
    }

    final device = NetworkDevice(
      ip: host.ip,
      mac: host.mac,
      vendor: host.vendor,
      hostName: host.hostName,
      latency: host.latency,
    );
    final deviceIndex = _activeDevices.indexWhere((d) => d.ip == host.ip);
    if (deviceIndex != -1) {
      _activeDevices[deviceIndex] = device;
    } else {
      _activeDevices.add(device);
    }

    emit(
      NetworkScanLoaded(
        devices: List.from(_activeDevices),
        hosts: List.from(_activeHosts),
        newDevices: List.from(_activeNewDevices),
        isScanning: true,
        scanStartedAt: _scanStartedAt,
      ),
    );
  }

  Future<void> _onScanComplete(
    _ScanComplete event,
    Emitter<NetworkScanState> emit,
  ) async {
    // A refused or failed scan already said why; "finished" must not replace
    // that with an empty list.
    if (state is NetworkScanError && _activeHosts.isEmpty) return;

    // Judged once, on the finished scan: names arrive after a host is first
    // seen, and a device is only "new" compared with a whole previous scan.
    final run = _run;
    final fresh = await _newDeviceDetector.review(
      List.of(_activeHosts),
      subnet: _target,
    );
    if (run != _run) return;
    _activeNewDevices = fresh;

    emit(
      NetworkScanLoaded(
        devices: List.from(_activeDevices),
        hosts: List.from(_activeHosts),
        newDevices: List.from(_activeNewDevices),
        scanStartedAt: _scanStartedAt,
      ),
    );
  }

  void _onScanFailed(_ScanFailed event, Emitter<NetworkScanState> emit) {
    emit(NetworkScanError(event.message, messageKey: event.messageKey));
  }

  @override
  Future<void> close() {
    _scanSubscription?.cancel();
    return super.close();
  }
}
