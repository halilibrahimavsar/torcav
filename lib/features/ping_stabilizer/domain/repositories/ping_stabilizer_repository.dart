import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/dns_candidate.dart';
import '../entities/jitter_sample.dart';
import '../entities/stabilization_session.dart';
import '../entities/stabilizer_preflight.dart';

/// Domain-level facade for the on-device VPN tunnel that performs ping
/// stabilization. Implementations bridge to platform code through a
/// MethodChannel + EventChannel pair.
abstract class PingStabilizerRepository {
  Future<Either<Failure, bool>> isVpnPrepared();

  /// Whether the native tunnel is running now, whoever started it. False
  /// when it cannot be determined.
  Future<bool> isTunnelRunning();

  /// Private DNS / other-VPN state, checked right before a start.
  Future<StabilizerPreflight> preflight();

  /// True once when the tunnel stopped without the user stopping it.
  Future<bool> consumeUnexpectedStop();

  /// The network's own resolvers (ISP or modem), measured alongside the
  /// public candidates as the reference. Empty when unknown.
  Future<List<String>> systemDnsServers();

  /// Triggers the system VPN consent dialog. Resolves once the user grants
  /// (or denies) permission.
  Future<Either<Failure, bool>> requestVpnPermission();

  Future<Either<Failure, StabilizationSession>> start();

  Future<Either<Failure, void>> stop();

  /// 1 Hz stream of raw jitter samples emitted by the native service.
  Stream<JitterSample> observeSamples();

  /// Fires when the native tunnel terminates outside of the cubit's
  /// `stop()` flow — e.g. the user tapped "Stop" in the notification,
  /// another VPN took over, or strict Private DNS was switched on.
  Stream<StabilizerStopReason> observeTunnelStopped();

  Future<Either<Failure, List<DnsCandidate>>> benchmarkDns(
    List<DnsCandidate> candidates,
  );

  Future<Either<Failure, void>> setActiveDns(DnsCandidate candidate);

  /// Pushes thresholds, the candidate resolver list and localized
  /// notification strings to the native alert engine, which evaluates the
  /// recommendation rules while the app is backgrounded or dead. Fire and
  /// forget: config failures must never break the tunnel itself.
  Future<void> pushNativeConfig({
    required double jitterThresholdMs,
    required bool autoSwitchDns,
    required List<DnsCandidate> candidates,
    required Map<String, String> notificationStrings,
  });
}
