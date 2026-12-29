import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/dns_candidate.dart';
import 'package:torcav/features/ping_stabilizer/domain/services/dns_verdict.dart';

DnsCandidate _c(String ip, double? rtt) =>
    DnsCandidate(ip: ip, label: ip, lastRttMs: rtt);

void main() {
  group('DnsVerdict', () {
    test('nothing measured yet is unknown', () {
      expect(DnsVerdict.evaluate(const []).kind, DnsVerdictKind.unknown);
    });

    test('no public resolver answering blocks the start', () {
      final v = DnsVerdict.evaluate([_c('1.1.1.1', null), _c('8.8.8.8', null)]);
      expect(v.kind, DnsVerdictKind.unreachable);
      expect(v.blocksStart, isTrue);
    });

    test('a fast resolver is fine', () {
      final v = DnsVerdict.evaluate([_c('1.1.1.1', 12), _c('8.8.8.8', 30)]);
      expect(v.kind, DnsVerdictKind.ok);
      expect(v.bestPublic!.ip, '1.1.1.1');
      expect(v.warnsBeforeStart, isFalse);
    });

    test('none under 50 ms warns: the delay is the connection', () {
      final v = DnsVerdict.evaluate([_c('1.1.1.1', 50), _c('8.8.8.8', 80)]);
      expect(v.kind, DnsVerdictKind.allSlow);
      expect(v.warnsBeforeStart, isTrue);
      expect(v.bestPublic!.lastRttMs, 50);
    });

    test('all slow but the network DNS is fast: keep it off', () {
      final v = DnsVerdict.evaluate([
        _c('1.1.1.1', 70),
        _c('8.8.8.8', 90),
      ], system: _c('192.168.1.1', 9));
      expect(v.kind, DnsVerdictKind.allSlowSystemFaster);
      expect(v.warnsBeforeStart, isTrue);
    });

    test('all slow and the network DNS slow too is the line, not DNS', () {
      final v = DnsVerdict.evaluate([
        _c('1.1.1.1', 70),
      ], system: _c('192.168.1.1', 68));
      expect(v.kind, DnsVerdictKind.allSlow);
    });

    test('the network DNS as fast as the best public one says so', () {
      final v = DnsVerdict.evaluate([
        _c('1.1.1.1', 14),
        _c('8.8.8.8', 20),
      ], system: _c('192.168.1.1', 17));
      expect(v.kind, DnsVerdictKind.systemFaster);
      expect(v.warnsBeforeStart, isFalse);
    });

    test('a clearly slower network DNS leaves the verdict ok', () {
      final v = DnsVerdict.evaluate([
        _c('1.1.1.1', 14),
      ], system: _c('10.0.0.1', 40));
      expect(v.kind, DnsVerdictKind.ok);
    });

    test('unanswered candidates are ignored when others answer', () {
      final v = DnsVerdict.evaluate([_c('9.9.9.9', null), _c('8.8.8.8', 25)]);
      expect(v.kind, DnsVerdictKind.ok);
      expect(v.bestPublic!.ip, '8.8.8.8');
    });
  });
}
