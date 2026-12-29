/// Route path constants used across the application.
///
/// Follows strict clean architecture: no magic strings in navigation.
class AppRoutes {
  const AppRoutes._();

  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String shell = '/';

  // Shell tabs
  static const String dashboard = '/dashboard';
  static const String discovery = '/discovery';
  static const String operations = '/operations';

  // Sub-routes & operations
  static const String security = '/security';
  static const String routerHardening = '/security/hardening';
  static const String evilTwinDetail = '/security/evil-twin';
  static const String breachMonitor = '/security/breach-monitor';
  static const String speedHub = '/speed-hub';

  /// Plan against measurements, and the text to send the provider.
  static const String providerReport = '/provider-report';

  /// "Measure and improve". [oneTapNow] starts measuring by itself.
  static const String oneTap = '/one-tap';
  static const String oneTapNow = '/one-tap?start=1';
  static const String pingStabilizer = '/ping-stabilizer';

  /// The same page with its DNS part unfolded.
  static const String fastDns = '/ping-stabilizer?section=dns';
  static const String spectrum = '/spectrum';
  static const String heatmap = '/heatmap';
  static const String reports = '/reports';
  static const String wifiShare = '/wifi-share';
  static const String nearbyNetworks = '/nearby-networks';
  static const String settings = '/settings';
  static const String rawData = '/raw-data';
  static const String networkMap = '/network-map';
  static const String dnsTest = '/dns-test';
  static const String privacyPolicy = '/settings/privacy';
  static const String termsOfService = '/settings/terms';
}
