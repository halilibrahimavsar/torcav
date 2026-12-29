import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/speed_test_result.dart';
import '../../domain/services/scheduled_speed_probe.dart';

/// Platform-channel-backed [ScheduledSpeedProbe]. Android schedules a
/// WorkManager periodic worker (see `SpeedProbeWorker.kt`); other platforms
/// are no-ops.
@LazySingleton(as: ScheduledSpeedProbe)
class ScheduledSpeedProbeImpl implements ScheduledSpeedProbe {
  static const _channel = MethodChannel('torcav/speed_probe');

  @override
  Future<bool> start({Duration interval = const Duration(hours: 12)}) async {
    if (!Platform.isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('start', {
        'intervalMs': interval.inMilliseconds,
      });
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> stop() async {
    if (!Platform.isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('stop');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<String?> networkSignature() async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<String>('networkSignature');
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<List<QueuedProbe>> pending() async {
    if (!Platform.isAndroid) return const [];
    try {
      final raw = await _channel.invokeMethod<String>('peek');
      return parseQueue(raw);
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }

  @override
  Future<void> acknowledge(DateTime upTo) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>('ack', {
        'upToMs': upTo.millisecondsSinceEpoch,
      });
    } on PlatformException {
      // Left queued; the next import sees them again and skips the ones
      // already in history (see ScheduledProbeImporter).
    } on MissingPluginException {
      // No native side.
    }
  }

  /// Parses the worker's JSON queue. Malformed input yields no results
  /// rather than an exception: this runs at boot and on every resume.
  static List<QueuedProbe> parseQueue(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return const [];
    }
    if (decoded is! List) return const [];
    return [
      for (final entry in decoded)
        if (entry is Map && entry['recordedAtMs'] is num)
          QueuedProbe(
            SpeedTestResult(
              recordedAt: DateTime.fromMillisecondsSinceEpoch(
                (entry['recordedAtMs'] as num).toInt(),
              ),
              latencyMs: (entry['latencyMs'] as num?)?.toDouble() ?? 0,
              jitterMs: 0,
              downloadMbps: (entry['downloadMbps'] as num?)?.toDouble() ?? 0,
              // The probe has no upload leg — 0 marks "not measured" and
              // consumers (evidence text, bento) skip zero uploads.
              uploadMbps: 0,
            ),
            network: entry['network'] as String?,
          ),
    ];
  }
}
