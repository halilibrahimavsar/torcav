import 'package:equatable/equatable.dart';

class StabilizationSession extends Equatable {
  final String id;
  final DateTime startedAt;
  final double? baselineLatencyMs;

  const StabilizationSession({
    required this.id,
    required this.startedAt,
    this.baselineLatencyMs,
  });

  @override
  List<Object?> get props => [id, startedAt, baselineLatencyMs];
}
