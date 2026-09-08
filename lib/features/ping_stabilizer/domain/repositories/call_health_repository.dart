import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/call_health_result.dart';

/// Repository contract for active pre-call VoIP/WebRTC diagnostics.
abstract class CallHealthRepository {
  /// Probes public STUN endpoints, assesses NAT type and jitter, and evaluates
  /// network readiness according to the ITU-T G.107 standard.
  Future<Either<Failure, CallHealthResult>> assessCallHealth();
}
