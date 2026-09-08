import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/call_health_result.dart';

sealed class CallHealthState extends Equatable {
  const CallHealthState();

  @override
  List<Object?> get props => [];
}

final class CallHealthInitial extends CallHealthState {
  const CallHealthInitial();
}

final class CallHealthTesting extends CallHealthState {
  const CallHealthTesting();
}

final class CallHealthSuccess extends CallHealthState {
  final CallHealthResult result;

  const CallHealthSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

final class CallHealthFailure extends CallHealthState {
  final Failure failure;

  const CallHealthFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
