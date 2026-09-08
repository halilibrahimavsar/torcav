/// NAT traversal categories based on RFC 3489 and RFC 5389 STUN analysis.
enum NatType {
  /// Direct public IP address, no NAT translation.
  openInternet,

  /// Full Cone, Restricted Cone, or Port-Restricted Cone NAT.
  /// Mapped port is consistent across destinations; ideal for P2P calls.
  coneNat,

  /// Symmetric NAT. Mapped port changes for each remote destination;
  /// direct P2P connections fail and require TURN relay fallback.
  symmetricNat,

  /// UDP traffic is blocked or severely filtered by the firewall.
  udpBlocked,

  /// Unable to determine NAT type (e.g. timeout or offline).
  unknown,
}
