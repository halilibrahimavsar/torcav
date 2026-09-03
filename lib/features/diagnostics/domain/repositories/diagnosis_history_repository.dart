import '../entities/diagnosis_record.dart';

/// Persistent record of completed diagnoses.
///
/// A run costs ~25 seconds and a few hundred megabytes, and until now its
/// verdict lived only in one bloc's memory: leaving the page threw it away and
/// there was no way to tell whether an applied fix actually helped.
abstract class DiagnosisHistoryRepository {
  Future<void> save(DiagnosisRecord record);

  /// Most recent run, or null when the user has never completed one.
  Future<DiagnosisRecord?> latest();

  /// Newest first.
  Future<List<DiagnosisRecord>> getRecent({int limit = 20});

  Future<void> deleteAll();

  /// Fires after every mutation so listeners can reload without polling.
  Stream<void> get changes;
}
