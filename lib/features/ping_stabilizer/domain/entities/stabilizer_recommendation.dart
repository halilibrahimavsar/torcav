import 'package:equatable/equatable.dart';

/// Only [switchDns] is something the stabilizer can act on. Jitter, loss and
/// latency come from the network path, which a local tunnel cannot change —
/// those cards explain the cause and what the user can do, nothing more.
enum RecommendationType { switchDns, jitterSpike, packetLoss, latencyRise }

extension RecommendationTypeX on RecommendationType {
  bool get isActionable => this == RecommendationType.switchDns;
}

enum RecommendationSeverity { info, warning, critical }

class StabilizerRecommendation extends Equatable {
  final RecommendationType type;
  final RecommendationSeverity severity;
  final String message;
  final Map<String, Object?> payload;
  final DateTime issuedAt;

  StabilizerRecommendation({
    required this.type,
    required this.severity,
    required this.message,
    this.payload = const {},
    DateTime? issuedAt,
  }) : issuedAt = issuedAt ?? DateTime.now();

  @override
  List<Object?> get props => [type, severity, message, payload, issuedAt];
}
