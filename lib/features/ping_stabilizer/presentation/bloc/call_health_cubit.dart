import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/assess_call_health_usecase.dart';
import 'call_health_state.dart';

@injectable
class CallHealthCubit extends Cubit<CallHealthState> {
  final AssessCallHealthUseCase _assessCallHealth;

  CallHealthCubit(this._assessCallHealth) : super(const CallHealthInitial());

  Future<void> runAssessment() async {
    if (state is CallHealthTesting) return;

    emit(const CallHealthTesting());
    final result = await _assessCallHealth();

    result.fold(
      (failure) => emit(CallHealthFailure(failure)),
      (data) => emit(CallHealthSuccess(data)),
    );
  }

  void reset() {
    emit(const CallHealthInitial());
  }
}
