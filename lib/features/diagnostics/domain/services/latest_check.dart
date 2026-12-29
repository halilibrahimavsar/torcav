import 'dart:async';

import 'package:injectable/injectable.dart';

import '../entities/diagnosis_inputs.dart';
import '../entities/diagnosis_result.dart';

/// The last full check, wherever it was started — the Status screen, the
/// Speed Doctor or a guide's "I did it, measure again".
///
/// Between checks the Status screen re-reads only what is free (signal,
/// neighbours, the stored speed). Without this, a check that found slow DNS
/// was forgotten a minute later and the same screen said "all good". Kept in
/// memory only, for [validFor], and only for the network it was made on.
@lazySingleton
class LatestCheck {
  static const validFor = Duration(minutes: 10);

  /// "Nothing answered" goes stale much sooner: a line can come back at any
  /// moment, and Android's own verdict takes over again.
  static const outageValidFor = Duration(minutes: 2);

  final _changes = StreamController<void>.broadcast();
  DiagnosisResult? _result;
  bool _dnsChanged = false;

  Stream<void> get changes => _changes.stream;

  void publish(DiagnosisResult result) {
    _result = result;
    _dnsChanged = false;
    _changes.add(null);
  }

  /// The phone left the network the check was about.
  void clear() => _result = null;

  /// Fast DNS was switched on or off: the resolver the check measured is no
  /// longer the one in use, so its reading says nothing about now.
  void dnsChanged() {
    if (_result == null || _dnsChanged) return;
    _dnsChanged = true;
    _changes.add(null);
  }

  /// What the check measured, when it is recent and was made on [bssid].
  DiagnosisInputs? inputsFor(String? bssid, {DateTime? now}) {
    final result = _result;
    if (result == null) return null;
    final age = (now ?? DateTime.now()).difference(result.timestamp);
    if (age.isNegative || age > validFor) return null;
    final measured = result.inputs.connectedNetwork?.bssid;
    if (measured?.toLowerCase() != bssid?.toLowerCase()) return null;
    final i = result.inputs;
    return DiagnosisInputs(
      connectedNetwork: i.connectedNetwork,
      visibleNetworks: i.visibleNetworks,
      speedTest: i.speedTest,
      gatewayPingMs: i.gatewayPingMs,
      dnsBenchmark: _dnsChanged ? null : i.dnsBenchmark,
      systemDns: _dnsChanged ? null : i.systemDns,
      context: i.context,
      planMbps: i.planMbps,
      linkSpeedMbps: i.linkSpeedMbps,
      internetUnreachable: i.internetUnreachable && age <= outageValidFor,
    );
  }
}
