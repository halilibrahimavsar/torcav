import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/security/domain/entities/evil_twin_assessment.dart';

/// Helper to translate security-related strings that originate from the data layer.
/// This allows sharing the translation logic between BuildContext extensions and services.
class SecurityLocalizationHelper {
  const SecurityLocalizationHelper._();

  /// Translates security finding evidence strings by parsing their internal format.
  static String translateEvidence(AppLocalizations l10n, String evidence) {
    if (evidence.isEmpty) return '';

    if (evidence.startsWith('Discovered: ')) {
      final devices = evidence.replaceFirst('Discovered: ', '');
      return l10n.lanDiscoveryEvidence(devices);
    }

    if (evidence.startsWith('Open Ports: ')) {
      final ports = evidence.replaceFirst('Open Ports: ', '');
      return l10n.gatewayPortsExposedEvidence(ports);
    }

    if (evidence.startsWith('Target: ') && evidence.contains(', Port: ')) {
      // Format: Target: 192.168.1.1, Port: 80, Service: http
      final parts = evidence.split(', ');
      try {
        final ip = parts[0].replaceFirst('Target: ', '');
        final portStr = parts[1].replaceFirst('Port: ', '');
        final port = int.tryParse(portStr) ?? 0;
        final service = parts[2].replaceFirst('Service: ', '');
        return l10n.openServiceDetectedEvidence(ip, port, service);
      } catch (_) {
        return evidence;
      }
    }

    if (evidence.startsWith('IP: ') && evidence.contains(', MAC: ')) {
      // Format: IP: 192.168.1.5, MAC: 00:11:22:33:44:55, Vendor: Apple
      final parts = evidence.split(', ');
      try {
        final ip = parts[0].replaceFirst('IP: ', '');
        final mac = parts[1].replaceFirst('MAC: ', '');
        final vendor = parts[2].replaceFirst('Vendor: ', '');
        return l10n.lanDeviceDiscoveredEvidence(ip, mac, vendor);
      } catch (_) {
        return evidence;
      }
    }

    for (final (pattern, render) in _sentences) {
      final match = pattern.firstMatch(evidence);
      if (match != null) return render(l10n, match);
    }

    if (evidence.startsWith('Confidence ')) {
      return _twinEvidence(l10n, evidence);
    }

    return evidence;
  }

  /// The domain layer's English sentences, which is also how past events are
  /// stored, so they are translated at the moment they are shown.
  static final List<(RegExp, String Function(AppLocalizations, RegExpMatch))>
  _sentences = [
    (
      RegExp(r'^The access point advertises no encryption for (.*?)\.?$'),
      (l, m) => l.evidenceNoEncryption(m[1]!),
    ),
    (RegExp(r'^User-initiated deep scan'), (l, m) => l.evidenceDeepScan),
    (
      RegExp(r'^The beacon capabilities for (.+) advertise WEP'),
      (l, m) => l.evidenceWep(m[1]!),
    ),
    (
      RegExp(r'^The access point reports a legacy WPA profile'),
      (l, m) => l.evidenceLegacyWpa,
    ),
    (
      RegExp(r'^The access point advertises both SAE and PSK'),
      (l, m) => l.evidenceSaePsk,
    ),
    (
      RegExp(r'^The network is being advertised without a visible SSID'),
      (l, m) => l.evidenceHiddenSsid,
    ),
    (
      RegExp(r'^Observed RSSI is (-?\d+) dBm'),
      (l, m) => l.evidenceWeakRssi(m[1]!),
    ),
    (
      RegExp(r'^The capabilities string for (.+) advertises WPS'),
      (l, m) => l.evidenceWps(m[1]!),
    ),
    (
      RegExp(r'^The scan metadata did not report PMF'),
      (l, m) => l.evidenceNoPmf,
    ),
    (
      RegExp(r'^The SSID "(.*)" matches a common lure pattern'),
      (l, m) => l.evidenceLureName(m[1]!),
    ),
    (
      RegExp(r'^(\d+) nearby networks were seen on channel (\d+)'),
      (l, m) => l.evidenceCrowdedChannel(int.parse(m[1]!), int.parse(m[2]!)),
    ),
    (RegExp(r'^No 5 GHz sibling access point'), (l, m) => l.evidenceNo5ghz),
    (
      RegExp(r'^Changed attributes: (.*)\. BSSID (.+?)\.?$'),
      (l, m) => l.evidenceBaselineChanged(
        m[1]!
            .split(', ')
            .map((item) => item == 'Security' ? l.evidenceDriftSecurity : item)
            .join(', '),
        m[2]!,
      ),
    ),
    (
      RegExp(r'^BSSID prefix (.+) matches a known vulnerable'),
      (l, m) => l.evidenceVulnerableHardware(m[1]!),
    ),
    (
      RegExp(r'^NXDOMAIN hijacking detected\. .* resolved to (.*?)\. This'),
      (l, m) => l.evidenceNxdomain(m[1]!),
    ),
    (
      RegExp(r'^DNS resolution returned no address for (.+?)\. '),
      (l, m) => l.evidenceDnsNoAnswer(m[1]!),
    ),
    (
      RegExp(r'^Connectivity check returned HTTP (\d+)'),
      (l, m) => l.evidenceCaptivePortal(m[1]!),
    ),
    (
      RegExp(
        r'^Gateway changed: trusted baseline reported (.+?), '
        r'current gateway is (.+?)\. ',
      ),
      (l, m) => l.evidenceGatewayChanged(m[1]!, m[2]!),
    ),
    (
      RegExp(r'^DNS resolution was unreachable'),
      (l, m) => l.evidenceDnsUnreachable,
    ),
    (
      RegExp(r'^Gateway IP (\S+) shares MAC OUI \S+ with (\d+) addresses'),
      (l, m) => l.evidenceArp(m[1]!, m[2]!),
    ),
    (
      RegExp(r'^Service (.+) is listening on port (\d+)'),
      (l, m) => l.evidenceService(m[1]!, m[2]!),
    ),
  ];

  /// "Confidence 72% (threshold 55%) · Peer BSSID: … · Suspicion signals: …"
  static String _twinEvidence(AppLocalizations l10n, String evidence) {
    final parts = evidence.split(' · ');
    final confidence = RegExp(r'^Confidence (\d+)%').firstMatch(parts.first);
    if (confidence == null || parts.length < 2) return evidence;

    String names(String list) => list
        .split(', ')
        .map((name) {
          final signal = EvilTwinSignal.values.asNameMap()[name];
          return signal == null ? name : signalName(l10n, signal);
        })
        .join(', ');

    final lines = [
      l10n.evidenceTwin(
        confidence[1]!,
        parts[1].replaceFirst('Peer BSSID: ', ''),
      ),
      for (final part in parts.skip(2))
        if (part.startsWith('Suspicion signals: '))
          l10n.evidenceTwinSignals(
            names(part.substring('Suspicion signals: '.length)),
          )
        else if (part.startsWith('Mitigations applied: '))
          l10n.evidenceTwinMitigations(
            names(part.substring('Mitigations applied: '.length)),
          ),
    ];
    return lines.join('\n');
  }

  static String signalName(
    AppLocalizations l10n,
    EvilTwinSignal signal,
  ) => switch (signal) {
    EvilTwinSignal.ouiMismatch => l10n.evilTwinSignalOuiMismatch,
    EvilTwinSignal.securityDowngrade => l10n.evilTwinSignalSecurityDowngrade,
    EvilTwinSignal.sameBandChannelDrift =>
      l10n.evilTwinSignalSameBandChannelDrift,
    EvilTwinSignal.channelWidthMismatch =>
      l10n.evilTwinSignalChannelWidthMismatch,
    EvilTwinSignal.wpsToggleMismatch => l10n.evilTwinSignalWpsToggleMismatch,
    EvilTwinSignal.pmfToggleMismatch => l10n.evilTwinSignalPmfToggleMismatch,
    EvilTwinSignal.hiddenVsVisible => l10n.evilTwinSignalHiddenVsVisible,
    EvilTwinSignal.sharedMldMac => l10n.evilTwinSignalSharedMldMac,
    EvilTwinSignal.bssidProximity => l10n.evilTwinSignalBssidProximity,
    EvilTwinSignal.crossBandSibling => l10n.evilTwinSignalCrossBandSibling,
    EvilTwinSignal.knownMeshVendor => l10n.evilTwinSignalKnownMeshVendor,
  };

  /// Translates security finding description strings by parsing their internal format.
  static String translateDescription(
    AppLocalizations l10n,
    String description,
  ) {
    if (description.isEmpty) return '';

    if (description.startsWith('Active scanning identified ') &&
        description.contains(' devices on this network.')) {
      final countStr = description
          .replaceFirst('Active scanning identified ', '')
          .replaceFirst(' devices on this network.', '');
      final count = int.tryParse(countStr) ?? 0;
      return l10n.lanDiscoveryDesc(count);
    }

    if (description.startsWith('Host ') &&
        description.contains(' has open ports that may be vulnerable.')) {
      final ip = description
          .replaceFirst('Host ', '')
          .replaceFirst(' has open ports that may be vulnerable.', '');
      return l10n.gatewayPortsExposedDesc(ip);
    }

    if (description.startsWith('Host ') &&
        description.contains(' is running ') &&
        description.contains(' on port ')) {
      // Host 192.168.1.1 is running http on port 80.
      try {
        final parts = description.split(' is running ');
        final ip = parts[0].replaceFirst('Host ', '');
        final subParts = parts[1].split(' on port ');
        final service = subParts[0];
        final portStr = subParts[1].replaceAll('.', '');
        final port = int.tryParse(portStr) ?? 0;
        return l10n.openServiceDetectedDesc(ip, service, port);
      } catch (_) {
        return description;
      }
    }

    return description;
  }
}
