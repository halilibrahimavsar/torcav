import 'package:equatable/equatable.dart';

import '../../domain/repositories/diagnostics_repository.dart';

abstract class DiagnosticsEvent extends Equatable {
  const DiagnosticsEvent();
  @override
  List<Object?> get props => const [];
}

class DiagnosticsStarted extends DiagnosticsEvent {
  const DiagnosticsStarted();
}

/// Loads the most recent stored run so the idle screen can show it.
class DiagnosticsHistoryRequested extends DiagnosticsEvent {
  const DiagnosticsHistoryRequested();
}

/// User abandoned the run. The diagnosis costs ~23 seconds and a few hundred
/// megabytes, so stopping it has to be their call, not only the back button's.
class DiagnosticsStopped extends DiagnosticsEvent {
  const DiagnosticsStopped();
}

class DiagnosticsReset extends DiagnosticsEvent {
  const DiagnosticsReset();
}

/// One progress event forwarded from the repository stream.
class DiagnosticsProgressed extends DiagnosticsEvent {
  const DiagnosticsProgressed(this.progress);

  final DiagnosticsProgress progress;

  @override
  List<Object?> get props => [progress];
}

/// The repository stream failed.
class DiagnosticsFailed extends DiagnosticsEvent {
  const DiagnosticsFailed(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
