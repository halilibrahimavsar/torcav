import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/services/latest_check.dart';

final _at = DateTime(2026, 12, 29, 21);

DiagnosisResult _result({bool unreachable = false}) => DiagnosisResult(
  timestamp: _at,
  primaryCause: RootCauseCategory.healthy,
  allEvidence: const [],
  inputs: DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: const [],
    speedTest: null,
    gatewayPingMs: 4,
    dnsBenchmark: null,
    context: NetworkContextType.home,
    internetUnreachable: unreachable,
  ),
);

void main() {
  late LatestCheck check;
  setUp(() => check = LatestCheck());

  DiagnosisInputs? after(Duration age, {String? bssid}) =>
      check.inputsFor(bssid, now: _at.add(age));

  test('is remembered for ten minutes', () {
    check.publish(_result());
    expect(after(const Duration(minutes: 9))?.gatewayPingMs, 4);
    expect(after(const Duration(minutes: 11)), isNull);
  });

  test('says nothing about another network', () {
    check.publish(_result());
    expect(after(Duration.zero, bssid: 'aa:bb:cc:dd:ee:ff'), isNull);
  });

  test('an outage is not held against the line for long', () {
    check.publish(_result(unreachable: true));
    expect(after(const Duration(minutes: 1))?.internetUnreachable, isTrue);
    expect(after(const Duration(minutes: 3))?.internetUnreachable, isFalse);
  });

  test('is forgotten when the phone leaves the network', () {
    check
      ..publish(_result())
      ..clear();
    expect(after(Duration.zero), isNull);
  });

  test('tells its listeners once when the resolver changes', () async {
    var changes = 0;
    check.changes.listen((_) => changes++);
    check
      ..publish(_result())
      ..dnsChanged()
      ..dnsChanged();
    await Future<void>.delayed(Duration.zero);
    expect(changes, 2);
  });
}
