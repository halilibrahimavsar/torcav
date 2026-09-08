import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../entities/call_health_result.dart';
import '../repositories/call_health_repository.dart';

@lazySingleton
class AssessCallHealthUseCase {
  final CallHealthRepository _repository;

  const AssessCallHealthUseCase(this._repository);

  Future<Either<Failure, CallHealthResult>> call() =>
      _repository.assessCallHealth();
}
