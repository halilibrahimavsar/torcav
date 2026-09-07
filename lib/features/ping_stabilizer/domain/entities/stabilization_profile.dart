import 'package:equatable/equatable.dart';

import 'qos_rule.dart';

class StabilizationProfile extends Equatable {
  final String id;
  final String displayName;
  final String? gameKey;
  final List<QosRule> qosRules;
  final bool dualInterface;

  const StabilizationProfile({
    required this.id,
    required this.displayName,
    this.gameKey,
    required this.qosRules,
    this.dualInterface = false,
  });

  StabilizationProfile copyWith({
    String? displayName,
    List<QosRule>? qosRules,
    bool? dualInterface,
  }) => StabilizationProfile(
    id: id,
    displayName: displayName ?? this.displayName,
    gameKey: gameKey,
    qosRules: qosRules ?? this.qosRules,
    dualInterface: dualInterface ?? this.dualInterface,
  );

  bool get isConference => id == 'conference';

  @override
  List<Object?> get props => [
    id,
    displayName,
    gameKey,
    qosRules,
    dualInterface,
  ];

  /// Built-in profiles. UDP port hints are based on publicly documented game
  /// and video conferencing network ranges; users can override per profile in settings.
  static List<StabilizationProfile> builtIns() => [
    const StabilizationProfile(
      id: 'generic',
      displayName: 'Generic UDP Game',
      qosRules: [
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 1024,
          portEnd: 65535,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
      ],
    ),
    const StabilizationProfile(
      id: 'conference',
      displayName: 'Video Conference & Calls',
      qosRules: [
        // STUN / TURN / ICE NAT traversal (RFC 5389 / RFC 5766)
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 3478,
          portEnd: 3481,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
        // VoIP / SIP Signaling & Voice RTP
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 5060,
          portEnd: 5061,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
        // WhatsApp Voice / Video Media
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 4244,
          portEnd: 4244,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 5222,
          portEnd: 5228,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
        // Zoom Meetings Audio & Video (UDP 8801-8810)
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 8801,
          portEnd: 8810,
          queue: QosQueue.lowLatency,
          dscp: 34,
        ),
        // Microsoft Teams Audio / Video / Sharing (UDP 50000-50059)
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 50000,
          portEnd: 50059,
          queue: QosQueue.lowLatency,
          dscp: 34,
        ),
        // WebRTC RTP / RTCP Media (Google Meet, Discord, Telegram, Browsers)
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 10000,
          portEnd: 20000,
          queue: QosQueue.lowLatency,
          dscp: 34,
        ),
      ],
    ),
    const StabilizationProfile(
      id: 'valorant',
      displayName: 'Valorant',
      gameKey: 'valorant',
      qosRules: [
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 7000,
          portEnd: 7500,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
      ],
    ),
    const StabilizationProfile(
      id: 'cs2',
      displayName: 'CS2 / Source',
      gameKey: 'cs2',
      qosRules: [
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 27015,
          portEnd: 27050,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
      ],
    ),
    const StabilizationProfile(
      id: 'pubg_mobile',
      displayName: 'PUBG Mobile',
      gameKey: 'pubg_mobile',
      qosRules: [
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 10000,
          portEnd: 20000,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
      ],
    ),
    const StabilizationProfile(
      id: 'mlbb',
      displayName: 'Mobile Legends',
      gameKey: 'mlbb',
      qosRules: [
        QosRule(
          protocol: QosProtocol.udp,
          portStart: 5000,
          portEnd: 5500,
          queue: QosQueue.lowLatency,
          dscp: 46,
        ),
      ],
    ),
  ];
}
