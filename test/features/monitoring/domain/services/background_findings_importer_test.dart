import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/monitoring/data/datasources/background_watch_log.dart';
import 'package:torcav/features/monitoring/domain/entities/background_finding.dart';
import 'package:torcav/features/monitoring/domain/services/background_findings_importer.dart';
import 'package:torcav/features/monitoring/domain/services/background_monitor.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/domain/repositories/security_repository.dart';

class _MockMonitor extends Mock implements BackgroundMonitor {}

class _MockLog extends Mock implements BackgroundWatchLog {}

class _MockSecurity extends Mock implements SecurityRepository {}

void main() {
  late _MockMonitor monitor;
  late _MockLog log;
  late _MockSecurity security;
  late BackgroundFindingsImporter importer;

  final down = BackgroundFinding(
    kind: BackgroundFindingKind.internetDown,
    at: DateTime(2026, 11, 9, 3),
  );
  final ap = BackgroundFinding(
    kind: BackgroundFindingKind.unfamiliarAccessPoint,
    at: DateTime(2026, 11, 9, 4),
    ssid: 'Home',
  );

  setUpAll(() {
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(<BackgroundFinding>[]);
    registerFallbackValue(
      SecurityEvent(
        type: SecurityEventType.rogueApSuspected,
        severity: SecurityEventSeverity.warning,
        ssid: '',
        bssid: '',
        timestamp: DateTime(2026),
        evidence: '',
      ),
    );
  });

  setUp(() {
    monitor = _MockMonitor();
    log = _MockLog();
    security = _MockSecurity();
    when(() => monitor.acknowledgeFindings(any())).thenAnswer((_) async {});
    when(
      () => security.saveSecurityEvent(any()),
    ).thenAnswer((_) async => const Right<Failure, void>(null));
    importer = BackgroundFindingsImporter(monitor, log, security);
  });

  test('stores findings, acknowledges them and tells listeners', () async {
    when(() => monitor.pendingFindings()).thenAnswer((_) async => [down, ap]);
    when(() => log.addAll(any())).thenAnswer((_) async => 2);

    final emitted = <int>[];
    importer.imported.listen(emitted.add);
    expect(await importer.importPending(), 2);
    await Future<void>.delayed(Duration.zero);

    verify(() => monitor.acknowledgeFindings(ap.at)).called(1);
    expect(emitted, [2]);
  });

  test(
    'an unfamiliar access point also lands in the security events',
    () async {
      when(() => monitor.pendingFindings()).thenAnswer((_) async => [down, ap]);
      when(() => log.addAll(any())).thenAnswer((_) async => 2);

      await importer.importPending();

      final saved =
          verify(() => security.saveSecurityEvent(captureAny())).captured.single
              as SecurityEvent;
      expect(saved.type, SecurityEventType.rogueApSuspected);
      expect(saved.ssid, 'Home');
    },
  );

  test('a failed write leaves the queue for the next attempt', () async {
    when(() => monitor.pendingFindings()).thenAnswer((_) async => [down]);
    when(() => log.addAll(any())).thenThrow(StateError('box closed'));

    expect(await importer.importPending(), 0);
    verifyNever(() => monitor.acknowledgeFindings(any()));
  });
}
