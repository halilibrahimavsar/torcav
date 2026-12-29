import 'dart:async';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/dns_candidate.dart';
import '../../domain/entities/jitter_sample.dart';
import '../../domain/entities/stabilizer_preflight.dart';

/// Dart-side bridge to the `torcav/ping_stabilizer` method channel and the
/// `torcav/ping_stabilizer/stats` event channel implemented by
/// [PingStabilizerVpnService] on Android. On platforms without an
/// implementation the methods return safe defaults so the rest of the app
/// keeps working in tests / on desktop until phase 3.
@lazySingleton
class PingStabilizerChannel {
  static const _method = MethodChannel('torcav/ping_stabilizer');
  static const _events = EventChannel('torcav/ping_stabilizer/stats');

  // Single underlying EventChannel subscription, fanned out to two
  // broadcast streams: jitter samples and tunnel-lifecycle events.
  StreamSubscription? _eventSub;
  final StreamController<JitterSample> _samplesCtrl =
      StreamController.broadcast();
  final StreamController<StabilizerStopReason> _stoppedCtrl =
      StreamController.broadcast();

  /// Whether the native tunnel is up right now — it can outlive the Dart
  /// isolate that started it (foreground service, app swiped away).
  Future<bool> isRunning() async {
    try {
      final ok = await _method.invokeMethod<bool>('isRunning');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> isPrepared() async {
    try {
      final ok = await _method.invokeMethod<bool>('isPrepared');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Private DNS / other-VPN state right before a start.
  Future<StabilizerPreflight> preflight() async {
    try {
      final raw = await _method.invokeMethod<Map<dynamic, dynamic>>(
        'preflight',
      );
      if (raw == null) return StabilizerPreflight.clear;
      final name = raw['privateDnsName'];
      return StabilizerPreflight(
        privateDnsName: name is String && name.isNotEmpty ? name : null,
        otherVpnActive: raw['otherVpnActive'] == true,
      );
    } on PlatformException {
      return StabilizerPreflight.clear;
    } on MissingPluginException {
      return StabilizerPreflight.clear;
    }
  }

  /// True once when the tunnel stopped without the user stopping it
  /// (process killed, reboot). Clears the native flag.
  Future<bool> consumeUnexpectedStop() async {
    try {
      return await _method.invokeMethod<bool>('consumeUnexpectedStop') ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// DNS servers of the network the device uses without the tunnel.
  Future<List<String>> systemDns() async {
    try {
      final raw = await _method.invokeMethod<List<dynamic>>('systemDns');
      return raw?.whereType<String>().toList() ?? const [];
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }

  Future<bool> requestPermission() async {
    try {
      final ok = await _method.invokeMethod<bool>('prepare');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> start() async {
    try {
      final ok = await _method.invokeMethod<bool>('start');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _method.invokeMethod<void>('stop');
    } on PlatformException {
      // Best effort — service may already be torn down.
    } on MissingPluginException {
      // No native impl on this platform.
    }
  }

  Future<void> setDns(String ip) async {
    try {
      await _method.invokeMethod<void>('setDns', {'ip': ip});
    } on PlatformException {
      // Ignored: surfaced as repo Failure upstream when needed.
    } on MissingPluginException {
      // No native impl.
    }
  }

  /// Pushes thresholds, the candidate resolver list and localized
  /// notification strings to the native alert engine. The native side
  /// persists them so alerts keep firing (in the right language) after the
  /// Dart isolate is gone — the whole point of running the rules natively.
  Future<void> updateConfig({
    required double jitterThresholdMs,
    required bool autoSwitchDns,
    required List<DnsCandidate> candidates,
    required Map<String, String> strings,
  }) async {
    try {
      await _method.invokeMethod<void>('updateConfig', {
        'jitterThresholdMs': jitterThresholdMs,
        'autoSwitchDns': autoSwitchDns,
        'candidates':
            candidates.map((c) => {'ip': c.ip, 'label': c.label}).toList(),
        'strings': strings,
      });
    } on PlatformException {
      // Non-fatal: native falls back to its persisted/default config.
    } on MissingPluginException {
      // No native impl on this platform.
    }
  }

  Future<List<DnsCandidate>> benchmarkDns(List<DnsCandidate> candidates) async {
    try {
      final raw = await _method.invokeMethod<List<dynamic>>('benchmarkDns', {
        'candidates':
            candidates.map((c) => {'ip': c.ip, 'label': c.label}).toList(),
      });
      if (raw == null) return candidates;
      return raw.whereType<Map>().map((m) {
        return DnsCandidate(
          ip: (m['ip'] as String?) ?? '',
          label: (m['label'] as String?) ?? '',
          lastRttMs: (m['rttMs'] as num?)?.toDouble(),
        );
      }).toList();
    } on PlatformException {
      return candidates;
    } on MissingPluginException {
      return candidates;
    }
  }

  Stream<JitterSample> samples() {
    _ensureListening();
    return _samplesCtrl.stream;
  }

  /// Fires when the native tunnel tears down — including via the
  /// notification "Stop" action or the system VPN revoke flow. The Cubit
  /// listens to this so the UI returns to idle without the user having to
  /// re-open the app and toggle off.
  Stream<StabilizerStopReason> tunnelStopped() {
    _ensureListening();
    return _stoppedCtrl.stream;
  }

  void _ensureListening() {
    _eventSub ??= _events.receiveBroadcastStream().listen(
      (event) {
        // Native taraf bir Map göndermiyorsa (örn. tip mismatch / protokol drift)
        // sessizce skip — `as Map?` cast'i non-null non-Map'te TypeError fırlatırdı.
        if (event is! Map) return;
        final m = event;
        if (m['stopped'] == true) {
          _stoppedCtrl.add(StabilizerStopReason.fromWire(m['reason']));
          return;
        }
        final alerts = m['alerts'];
        _samplesCtrl.add(
          JitterSample(
            ts: DateTime.fromMillisecondsSinceEpoch(
              (m['tsMs'] as num?)?.toInt() ??
                  DateTime.now().millisecondsSinceEpoch,
            ),
            latencyMs: (m['latencyMs'] as num?)?.toDouble() ?? 0,
            jitterMs: (m['jitterMs'] as num?)?.toDouble() ?? 0,
            lossPct: (m['lossPct'] as num?)?.toDouble() ?? 0,
            activeDnsIp: m['activeDnsIp'] as String?,
            lost: m['lost'] == true,
            offline: m['offline'] == true,
            baselineMs: (m['baselineMs'] as num?)?.toDouble(),
            activeAlerts: {
              if (alerts is List)
                for (final a in alerts)
                  ...StabilizerAlertKind.values.where((k) => k.name == a),
            },
          ),
        );
      },
      onError: (_) {
        // Swallow — UI keeps last known sample.
      },
    );
  }

  /// Releases the event channel subscription and stream controllers. Called
  /// by get_it when the singleton scope is torn down (app shutdown).
  @disposeMethod
  Future<void> dispose() async {
    await _eventSub?.cancel();
    _eventSub = null;
    await _samplesCtrl.close();
    await _stoppedCtrl.close();
  }
}
