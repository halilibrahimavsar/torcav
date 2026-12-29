import 'package:equatable/equatable.dart';

/// What the device looks like right before the tunnel would go up.
class StabilizerPreflight extends Equatable {
  /// Hostname of Private DNS in strict mode, or null. With strict Private
  /// DNS on, Android cannot resolve anything through this tunnel.
  final String? privateDnsName;

  /// Another app's VPN is connected; Android would drop it on start.
  final bool otherVpnActive;

  const StabilizerPreflight({this.privateDnsName, this.otherVpnActive = false});

  static const clear = StabilizerPreflight();

  @override
  List<Object?> get props => [privateDnsName, otherVpnActive];
}

/// Why the native tunnel stopped.
enum StabilizerStopReason {
  /// The user stopped it (here or from the notification).
  user,

  /// Strict Private DNS was switched on.
  privateDns,

  /// Another VPN took over, or it was disconnected in system settings.
  revoked,
  error,
  unknown;

  static StabilizerStopReason fromWire(Object? raw) => switch (raw) {
    'user' => user,
    'privateDns' => privateDns,
    'revoked' => revoked,
    'error' => error,
    _ => unknown,
  };
}
