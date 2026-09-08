import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/qos_rule.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/stabilization_profile.dart';

void main() {
  group('QosRule.matches', () {
    const udpRule = QosRule(
      protocol: QosProtocol.udp,
      portStart: 7000,
      portEnd: 7500,
      queue: QosQueue.lowLatency,
    );

    test('matches inside the range with the right protocol', () {
      expect(udpRule.matches(QosProtocol.udp, 7100), isTrue);
    });

    test('rejects ports outside the range', () {
      expect(udpRule.matches(QosProtocol.udp, 6999), isFalse);
      expect(udpRule.matches(QosProtocol.udp, 7501), isFalse);
    });

    test('rejects mismatched protocol', () {
      expect(udpRule.matches(QosProtocol.tcp, 7100), isFalse);
    });

    test('protocol any matches both udp and tcp', () {
      const anyRule = QosRule(
        protocol: QosProtocol.any,
        portStart: 80,
        portEnd: 80,
        queue: QosQueue.bulk,
      );
      expect(anyRule.matches(QosProtocol.tcp, 80), isTrue);
      expect(anyRule.matches(QosProtocol.udp, 80), isTrue);
    });
  });

  group('StabilizationProfile.builtIns conference', () {
    test(
      'contains conference profile with STUN, VoIP, WhatsApp and Zoom rules',
      () {
        final builtIns = StabilizationProfile.builtIns();
        final conf = builtIns.firstWhere((p) => p.id == 'conference');
        expect(conf.isConference, isTrue);
        expect(conf.displayName, 'Video Conference & Calls');

        // STUN port 3478 is matched with DSCP 46 (EF)
        final stunRule = conf.qosRules.firstWhere(
          (r) => r.matches(QosProtocol.udp, 3478),
        );
        expect(stunRule.dscp, 46);

        // Zoom video port 8805 is matched with DSCP 34 (AF41)
        final zoomRule = conf.qosRules.firstWhere(
          (r) => r.matches(QosProtocol.udp, 8805),
        );
        expect(zoomRule.dscp, 34);

        // WhatsApp VoIP port 4244 is matched with DSCP 46 (EF)
        final waRule = conf.qosRules.firstWhere(
          (r) => r.matches(QosProtocol.udp, 4244),
        );
        expect(waRule.dscp, 46);
      },
    );
  });
}
