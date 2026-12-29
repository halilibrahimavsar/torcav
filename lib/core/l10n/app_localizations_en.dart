// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get deviceTypeRouterGateway => 'Router/gateway';

  @override
  String get deviceTypeAccessPoint => 'Access point';

  @override
  String get deviceTypeDesktop => 'Desktop';

  @override
  String get deviceTypeLaptop => 'Laptop';

  @override
  String get deviceTypeMobileDevice => 'Phone';

  @override
  String get deviceTypeTablet => 'Tablet';

  @override
  String get deviceTypeSmartTV => 'TV';

  @override
  String get deviceTypeNASStorage => 'NAS/storage';

  @override
  String get deviceTypeGameConsole => 'Game console';

  @override
  String get deviceTypeIPCamera => 'IP Camera';

  @override
  String get deviceTypeSmartSpeaker => 'Smart speaker';

  @override
  String get deviceTypeServer => 'Server';

  @override
  String get deviceTypeUnknown => 'Unknown';

  @override
  String get notificationOpenAction => 'Open notification';

  @override
  String get quickScan => 'Quick scan';

  @override
  String get deepScan => 'Deep scan';

  @override
  String get scanModesTitle => 'Scan modes';

  @override
  String get scanModesInfo =>
      'Quick scan listens for broadcasts. Deep scan actively probes for networks.';

  @override
  String get readyToScan => 'Ready to Scan';

  @override
  String get noSignalsDetected => 'No signals detected';

  @override
  String get compareWithPreviousScan => 'Compare with previous scan';

  @override
  String networksCount(int count) {
    return '$count networks';
  }

  @override
  String filteredNetworksCount(int count, int total) {
    return '$count of $total networks';
  }

  @override
  String get securityAlertsTooltip => 'View security alerts';

  @override
  String get livePulse => 'Measurements';

  @override
  String get networkLogs => 'Network logs';

  @override
  String get ipLabel => 'IP';

  @override
  String get gatewayLabel => 'Gateway';

  @override
  String get noSnapshotAvailable => 'No scan yet. Open Nearby networks first.';

  @override
  String get scanComparisonTitle => 'Scan comparison';

  @override
  String get comparisonNeedsTwoScans =>
      'Comparison requires at least 2 scans.\n\nRun another scan to see changes.';

  @override
  String get noChangesDetected =>
      'No changes detected between the last two scans.';

  @override
  String newNetworksCountLabel(int count) {
    return 'NEW ($count)';
  }

  @override
  String goneNetworksCountLabel(int count) {
    return 'GONE ($count)';
  }

  @override
  String changedNetworksCountLabel(int count) {
    return 'CHANGED ($count)';
  }

  @override
  String get hiddenLabel => '[Hidden]';

  @override
  String channelLabel(int channel) {
    return 'CH $channel';
  }

  @override
  String get securityLabel => 'Security';

  @override
  String get initiatingSpectrumScan => 'Looking at nearby networks...';

  @override
  String get broadcastingProbeRequests =>
      'Analyzing local signal environment...';

  @override
  String get noRadiosInRange => 'No radios in range';

  @override
  String get noNetworksMatchFilter => 'No networks match your filter';

  @override
  String get searchSsidBssidVendor => 'Search networks';

  @override
  String sortPrefix(String option) {
    return 'Sort: $option';
  }

  @override
  String get bandAll => 'All bands';

  @override
  String get sortSignal => 'Signal';

  @override
  String get sortName => 'Name';

  @override
  String get sortChannel => 'Channel';

  @override
  String get sortSecurity => 'Security';

  @override
  String get sortByTitle => 'Sort by';

  @override
  String recommendationTip(String channels, String band) {
    return 'Optimum channels on $band: $channels';
  }

  @override
  String get channelInterferenceTitle => 'Channel interference';

  @override
  String get networksLabel => 'Networks';

  @override
  String openCount(int count) {
    return '$count OPEN';
  }

  @override
  String get interfaceLabel => 'Interface';

  @override
  String bandwidthLabel(int width) {
    return '$width MHz';
  }

  @override
  String get wifiStandardLegacy => 'Wi-Fi (legacy)';

  @override
  String get wifiStandard4 => 'Wi-Fi 4 (802.11n)';

  @override
  String get wifiStandard5 => 'Wi-Fi 5 (802.11ac)';

  @override
  String get wifiStandard6 => 'Wi-Fi 6 (802.11ax)';

  @override
  String get wifiStandard7 => 'Wi-Fi 7 (802.11be)';

  @override
  String throughputLabel(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get dbmLabel => 'dBm';

  @override
  String signalTransition(int before, int after) {
    return '$before dBm → $after dBm';
  }

  @override
  String get deviceTypeWorkstation => 'Workstation';

  @override
  String get deviceTypePrinterIoT => 'Printer or smart home device';

  @override
  String get vendorAndroidRestricted => 'Android device (restricted)';

  @override
  String get vendorAndroidLimited => 'Unknown (Android limited)';

  @override
  String frequencyLabel(int freq) {
    return '$freq MHz';
  }

  @override
  String get reportsTitle => 'Reports';

  @override
  String get saveReportDialog => 'Save report';

  @override
  String get errorLabel => 'Error';

  @override
  String get savePdfReportDialog => 'Save PDF report';

  @override
  String get scanning => 'Scanning...';

  @override
  String get intelligenceReportTitle => 'Scan summary';

  @override
  String get discoveredEndpointsTitle => 'Devices found';

  @override
  String newDeviceFound(String ip) {
    return '1 new device: $ip';
  }

  @override
  String newDevicesFound(int count) {
    return '$count new devices on your network';
  }

  @override
  String get targetSubnet => 'Target IP / subnet';

  @override
  String get scanAllCaps => 'Scan';

  @override
  String get refreshScanTooltip => 'Refresh scan';

  @override
  String get band24Ghz => '2.4 GHz';

  @override
  String get band5Ghz => '5 GHz';

  @override
  String get band6Ghz => '6 GHz';

  @override
  String get no24GhzChannels => 'No 2.4 GHz channels found.';

  @override
  String get no5GhzChannels => 'No 5 GHz channels found.';

  @override
  String get no6GhzChannels => 'No 6 GHz channels found.';

  @override
  String get analyzing => 'Analyzing...';

  @override
  String get runScanFirst => 'Run a scan first to build the network map';

  @override
  String get retry => 'Retry';

  @override
  String get thisDevice => 'This device';

  @override
  String get gatewayDevice => 'Gateway';

  @override
  String get pingAction => 'Test latency';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get settingsDefaultScanPasses => 'Default scan passes';

  @override
  String get settingsMonitoringInterval => 'Monitoring interval';

  @override
  String get settingsBackendPreference => 'Backend preference';

  @override
  String get settingsIncludeHidden => 'Include hidden SSIDs';

  @override
  String get settingsStrictSafety => 'Strict safety mode';

  @override
  String get settingsStrictSafetyDesc => 'Restrict dangerous operations';

  @override
  String get settingsAiClassification => 'AI device classification';

  @override
  String get settingsAiClassificationDesc =>
      'Enables local AI-powered device detection and identification.';

  @override
  String get aiBadgeLabel => 'AI';

  @override
  String get darkTheme => 'Dark';

  @override
  String get lightTheme => 'Light';

  @override
  String get exportJson => 'Send as JSON';

  @override
  String get exportHtml => 'Send as a web page (HTML)';

  @override
  String get exportPdf => 'Send as PDF';

  @override
  String get printPdf => 'Print';

  @override
  String get navWifi => 'Wi-Fi';

  @override
  String get backendLabel => 'Method';

  @override
  String get defenseTitle => 'Security center';

  @override
  String get knownNetworks => 'Known networks';

  @override
  String get noIdentifiedNetworks =>
      'No identified networks in laboratory archives';

  @override
  String get securityTimeline => 'Security timeline';

  @override
  String get noSecurityEvents => 'No security events recorded';

  @override
  String get dnsSecurityTitle => 'DNS integrity';

  @override
  String get dnsPerformanceBenchmark => 'Which is fastest?';

  @override
  String dnsResultLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get osNetworkDevice => 'Network device (TTL≈255)';

  @override
  String get osWindows => 'Windows (TTL≈128)';

  @override
  String get osLinuxMacOS => 'Linux / macOS (TTL≈64)';

  @override
  String get osUnknown => 'Unknown OS';

  @override
  String get osDetectedLabel => 'OS detected';

  @override
  String get hostnameLookupAction => 'Lookup hostname';

  @override
  String get osDetectAction => 'OS detect';

  @override
  String get latencyLabel => 'Latency';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String logIdLabel(String id) {
    return 'LOG_ID: $id';
  }

  @override
  String targetLabel(String target) {
    return 'TARGET: $target';
  }

  @override
  String get dnsStatusInconsistent => 'Inconsistent';

  @override
  String get notAvailableCaps => 'N/A';

  @override
  String get evilTwinSignalOuiMismatch =>
      'The two access points come from different hardware vendors (MAC prefixes don\'t match).';

  @override
  String get evilTwinSignalSecurityDowngrade =>
      'The pair advertises different encryption — typical of a downgrade attack (e.g. real network = WPA3, fake = WPA2 or Open).';

  @override
  String get evilTwinSignalSameBandChannelDrift =>
      'Both broadcast on the same frequency band but on very different channels — real radios rarely jump that far.';

  @override
  String get evilTwinSignalChannelWidthMismatch =>
      'They use different channel widths (e.g. 80 MHz vs 20 MHz). Cheap rogue hardware often runs narrower than the device it\'s copying.';

  @override
  String get evilTwinSignalWpsToggleMismatch =>
      'WPS is enabled on one access point but not the other.';

  @override
  String get evilTwinSignalPmfToggleMismatch =>
      'Protected Management Frames (802.11w) are enabled on one side but not the other.';

  @override
  String get evilTwinSignalHiddenVsVisible =>
      'One access point is hidden, the other broadcasts its name openly.';

  @override
  String get evilTwinSignalSharedMldMac =>
      'Both share the same Wi-Fi 7 multi-link MAC — they are literally the same physical access point.';

  @override
  String get evilTwinSignalBssidProximity =>
      'Their MAC addresses differ only in the last digits — manufacturers use that pattern for radios on the same router.';

  @override
  String get evilTwinSignalCrossBandSibling =>
      'They sit on different Wi-Fi bands (2.4 / 5 / 6 GHz) but share the same vendor and security — classic dual-band router pattern.';

  @override
  String get evilTwinSignalKnownMeshVendor =>
      'Both MAC addresses belong to a known mesh-router family (Eero, Google Nest, Asus AiMesh, Netgear Orbi, TP-Link Deco, or Linksys Velop). Mesh nodes share the same Wi-Fi name on purpose.';

  @override
  String get evilTwinSafeHeadline =>
      'Looks like the same router on different bands';

  @override
  String get evilTwinSafeWhatIs =>
      'Most home routers broadcast the same Wi-Fi name (SSID) over 2.4 GHz, 5 GHz and sometimes 6 GHz. Your phone sees them as separate access points even though they\'re one device. Mesh systems work the same way — every node uses one shared name.';

  @override
  String get evilTwinSafeWhyItMatters =>
      'This pairing is normal and expected — no action needed. We show this here only so you know we checked and ruled it out.';

  @override
  String get evilTwinSafeAction =>
      'Nothing to do. This is the same router or part of your mesh.';

  @override
  String get evilTwinSafePhrase =>
      'We checked this pair and it matches the pattern of a normal dual-band router or mesh — not an attack.';

  @override
  String get evilTwinNoPatternHeadline => 'No evil-twin pattern detected';

  @override
  String get evilTwinNoPatternAction =>
      'Nothing urgent. Re-run a scan if you suspect something has changed in your environment.';

  @override
  String get evilTwinNoPatternPhrase =>
      'Some minor differences exist between the access points sharing this name, but not enough to look like an attack.';

  @override
  String get evilTwinWhatIs =>
      'An \"evil twin\" is a fake Wi-Fi network that copies the name of a real one — usually your home or workplace network, or a popular café hotspot. The goal is to make your phone connect to the attacker\'s router instead of the real one.';

  @override
  String get evilTwinWhyItMatters =>
      'Once your device is on the attacker\'s Wi-Fi, they can read or tamper with traffic that isn\'t encrypted, push fake login pages, redirect you to look-alike websites, or capture passwords typed into apps that don\'t use HTTPS properly. Banking, email and messaging are the usual targets.';

  @override
  String get evilTwinHighHeadline =>
      'Strong evil-twin pattern — treat this network as untrusted';

  @override
  String get evilTwinMediumHeadline =>
      'Suspicious twin pattern — verify before connecting';

  @override
  String get evilTwinLowHeadline => 'Weak twin signal — keep an eye on this';

  @override
  String evilTwinHighPhrase(int pct) {
    return 'Confidence: $pct%. Multiple strong mismatches between the two access points using this name. This is the pattern an attacker creates when impersonating a Wi-Fi.';
  }

  @override
  String evilTwinMediumPhrase(int pct) {
    return 'Confidence: $pct%. Several details don\'t line up between the access points sharing this name. It might be benign, but verify before trusting it.';
  }

  @override
  String evilTwinLowPhrase(int pct) {
    return 'Confidence: $pct%. A couple of small mismatches noticed. Most likely benign — flagged so you can double-check.';
  }

  @override
  String get evilTwinActionPasswords =>
      'Don\'t enter passwords, payment details, or two-factor codes while connected to this Wi-Fi.';

  @override
  String get evilTwinActionCheckMac =>
      'If you\'re at home, check the actual MAC (BSSID) printed under your router and compare it with the BSSIDs shown for this network.';

  @override
  String get evilTwinActionForgetNetwork =>
      'Forget the network in your phone\'s Wi-Fi settings and only reconnect by hand to the BSSID you\'ve verified.';

  @override
  String get evilTwinActionSecurityDowngrade =>
      'One of the two access points uses weaker encryption than the other. Always pick the stronger one (WPA3 over WPA2 over Open).';

  @override
  String get evilTwinActionDisconnectNow =>
      'Disconnect from this Wi-Fi now and switch to mobile data until you can verify which BSSID is the real one.';

  @override
  String get evilTwinActionHardwareVendor =>
      'The two routers come from different hardware vendors — your real router shouldn\'t suddenly change manufacturer.';

  @override
  String get ipAddrLabel => 'IP addr';

  @override
  String get macValLabel => 'MAC';

  @override
  String get mnfrLabel => 'Mnfr';

  @override
  String get hiddenNetwork => 'Hidden network';

  @override
  String get signalGraph => 'Signal graph';

  @override
  String get riskFactors => 'Risk factors';

  @override
  String get vulnerabilities => 'Vulnerabilities';

  @override
  String get bssId => 'BSSID';

  @override
  String get channel => 'Channel';

  @override
  String get security => 'Security';

  @override
  String get signal => 'Signal';

  @override
  String recommendationLabel(String text) {
    return 'RECO: $text';
  }

  @override
  String get noVulnerabilities => 'No vulnerabilities detected.';

  @override
  String get securityScoreTitle => 'Security score';

  @override
  String get securityScoreDesc =>
      'The security score (0–100) rates how well this network is protected. Higher is better. It considers encryption type, WPS status, and other security features.';

  @override
  String get networkSecurity => 'Network security';

  @override
  String get portScanCommonPorts => 'Common ports';

  @override
  String get portScanCustomRange => 'Range';

  @override
  String get portScanAllPorts => 'All';

  @override
  String get portScanFullScanWarning =>
      'Checking all 65,535 ports takes a long time.';

  @override
  String get portScanStartPort => 'Start port';

  @override
  String get portScanEndPort => 'End port';

  @override
  String get portScanTooManyPorts =>
      'Checking more than 1000 ports can be slow.';

  @override
  String get portScanSearching =>
      'Searching for open ports. This may take a moment...';

  @override
  String portScanProbing(int port) {
    return 'Probing port $port...';
  }

  @override
  String portScanFoundCount(int count) {
    return 'Found $count open services so far.';
  }

  @override
  String get capabilitiesLabel => 'Capabilities';

  @override
  String get wifi7MldLabel => 'Wi-Fi 7 MLD';

  @override
  String get tagWpa3Desc =>
      'WPA3 is the latest Wi-Fi security standard — highly secure.';

  @override
  String get tagWpa2Desc =>
      'WPA2 is a strong security standard — safe for everyday use.';

  @override
  String get tagWpaDesc =>
      'WPA is an older security standard with known weaknesses.';

  @override
  String get tagWpsDesc =>
      'WPS (Wi-Fi Protected Setup) is on. If the router allows the PIN method, the PIN can be guessed by trying; push-button WPS is far less exposed.';

  @override
  String get tagPmfDesc =>
      'Protected Management Frames (PMF/MFP) protects against deauthentication attacks.';

  @override
  String get tagEssDesc =>
      'ESS (Extended Service Set) means this is a standard access point network.';

  @override
  String get tagCcmpDesc =>
      'CCMP (AES) is a strong encryption cipher used with WPA2/WPA3.';

  @override
  String get tagTkipDesc =>
      'TKIP is an older, weaker encryption cipher. CCMP/AES is preferred.';

  @override
  String get tagUnknownDesc => 'Network capability flag from the beacon frame.';

  @override
  String get activeNodeRecon => 'Looking for devices…';

  @override
  String get interrogatingSubnet =>
      'Asking each address on your network who\'s there.';

  @override
  String get nodesLabel => 'Nodes';

  @override
  String get riskAvgLabel => 'Risk avg';

  @override
  String get servicesLabel => 'Services';

  @override
  String get openPortsLabel => 'Open ports';

  @override
  String get subnetLabel => 'Subnet';

  @override
  String get cidrTargetLabel => 'CIDR target';

  @override
  String portsCountLabel(int count) {
    return '$count PORTS';
  }

  @override
  String get riskLabel => 'Risk';

  @override
  String get searchLanPlaceholder => 'Search by IP, hostname, or vendor...';

  @override
  String get hasVulnerabilitiesLabel => 'Has vulnerabilities';

  @override
  String get securityStatusSecure => 'Secure';

  @override
  String get securityStatusModerate => 'Moderate';

  @override
  String get securityStatusAtRisk => 'At Risk';

  @override
  String get securityStatusCritical => 'Critical';

  @override
  String get securitySummarySecure =>
      'Your connection looks good! This network uses strong encryption and is well protected against common attacks.';

  @override
  String get securitySummaryModerate =>
      'This network has decent security but some potential weaknesses. It is safe for everyday use, but avoid sensitive transactions.';

  @override
  String get securitySummaryAtRisk =>
      'This network has security issues that put your data at risk. Avoid entering passwords or personal information while connected.';

  @override
  String get securitySummaryCritical =>
      'Warning: This network is not secure. People nearby may see which sites you connect to and anything not protected by HTTPS. Use a VPN or switch networks.';

  @override
  String get riskFactorNoEncryption => 'No encryption in use';

  @override
  String get riskFactorDeprecatedEncryption => 'Deprecated encryption (WEP)';

  @override
  String get riskFactorLegacyWpa => 'Legacy WPA in use';

  @override
  String get riskFactorHiddenSsid => 'Hidden SSID behavior';

  @override
  String get riskFactorWeakSignal => 'Weak signal environment';

  @override
  String get riskFactorWpsEnabled => 'WPS PIN attack surface exposed';

  @override
  String get riskFactorPmfNotEnforced =>
      'PMF not enforced — deauth spoofing possible';

  @override
  String get refresh => 'Refresh';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get waitingForData => 'Waiting for data...';

  @override
  String signalMonitoringTitle(String ssid) {
    return 'Signal: $ssid';
  }

  @override
  String get heatmapTooltip => 'Heatmap';

  @override
  String get signalCaps => 'Signal';

  @override
  String get channelCaps => 'Channel';

  @override
  String get frequencyCaps => 'Freq';

  @override
  String bandChannels(String band) {
    return '$band channels';
  }

  @override
  String get recommendedChannel => 'Recommended channel';

  @override
  String get riskFactorFingerprintDrift => 'SSID fingerprint drift detected';

  @override
  String get riskFactorHoneypotPattern => 'SSID matches known honeypot pattern';

  @override
  String get riskFactorNo5Ghz => 'No 5 GHz band detected';

  @override
  String get riskFactorKnownVulnerability => 'Known hardware vulnerability';

  @override
  String get riskFactorEvilTwinCandidate =>
      'Evil twin candidate sharing this SSID';

  @override
  String get riskFactorChannelCongested => 'Channel is heavily congested';

  @override
  String get historyCaps => 'History';

  @override
  String get consistentlyBestChannel => 'Consistently best channel';

  @override
  String get avgScore => 'Avg score';

  @override
  String get channelBondingTitle => 'Channel bonding';

  @override
  String get channelBondingDesc =>
      'Channel bonding combines 2 or more adjacent channels to increase bandwidth (40 MHz = 2×, 80 MHz = 4×, 160 MHz = 8×). Wider channels deliver faster speeds but may interfere with more neighboring networks.';

  @override
  String get qualityExcellent => 'Excellent';

  @override
  String get qualityVeryGood => 'Very good';

  @override
  String get qualityGood => 'Good';

  @override
  String get qualityFair => 'Fair';

  @override
  String get qualityCongested => 'Congested';

  @override
  String channelBondingHeader(int count) {
    return 'CHANNEL BONDING ($count APs)';
  }

  @override
  String get hiddenSsidLabel => '[Hidden]';

  @override
  String get noHistoryPlaceholder =>
      'No history yet.\nChannel ratings are recorded each time you open this screen.';

  @override
  String historySummaryInfo(int sessions, int samples) {
    return '$sessions sessions · $samples samples · higher = less congested';
  }

  @override
  String get scanReportTitle => 'Torcav Wi-Fi scan report';

  @override
  String get reportTime => 'Time';

  @override
  String get ssidHeader => 'SSID';

  @override
  String get bssidHeader => 'BSSID';

  @override
  String get dbmHeader => 'dBm';

  @override
  String get channelHeader => 'CH';

  @override
  String get navDashboard => 'Status';

  @override
  String get navDiscovery => 'Devices';

  @override
  String get navOperations => 'Solve';

  @override
  String get loading => 'Loading...';

  @override
  String get ssid => 'SSID';

  @override
  String get channelInterferenceDescription =>
      'Wi-Fi channels are like radio stations. When many networks share the same channel they slow each other down — like everyone talking at the same time. Switching to a less crowded channel can improve your speed and reliability.';

  @override
  String securityEventType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'rogueApSuspected': 'Rogue AP Suspected',
      'deauthBurstDetected': 'Deauth Burst Detected',
      'captivePortalDetected': 'Captive Portal Detected',
      'evilTwinDetected': 'Evil Twin Detected',
      'deauthAttackSuspected': 'Deauth Attack Suspected',
      'encryptionDowngraded': 'Encryption Downgraded',
      'arpSpoofingDetected': 'ARP Spoofing Detected',
      'dnsHijackingDetected': 'DNS Hijacking Detected',
      'unsupportedOperation': 'Unsupported Operation',
      'other': '$type',
    });
    return '$_temp0';
  }

  @override
  String get historyAllBands => 'All';

  @override
  String get historyBestChannel => 'Best channel';

  @override
  String get historyAvgRating => 'Avg rating';

  @override
  String get historySessions => 'Sessions';

  @override
  String get historyLineChart => 'Line chart';

  @override
  String get historyHeatmap => 'Heatmap';

  @override
  String get historyNoDataForFilter => 'No data for selected filter.';

  @override
  String get historyChannelRatings => 'Channel ratings';

  @override
  String get dnsSecurityTest => 'DNS security test';

  @override
  String get dnsSecure => 'No problem found with your DNS';

  @override
  String get dnsWarning => 'Something about your DNS needs a look';

  @override
  String get dnsHijacked => 'Your DNS answers are being altered';

  @override
  String dnsLastCheck(String hour, String minute) {
    return 'Last check: $hour:$minute';
  }

  @override
  String get dnsTestNow => 'Start the test';

  @override
  String get dnsTesting => 'Testing...';

  @override
  String get dnsCurrentDns => 'Current DNS';

  @override
  String get dnsIspProvider => 'Resolver';

  @override
  String get jitterLabel => 'Jitter';

  @override
  String get evilTwinAlertTitle => 'Critical: Evil Twin detected';

  @override
  String get evilTwinAlertBody =>
      'A suspicious access point with a matching SSID but different security parameters has been identified.';

  @override
  String get wpsWarningTitle => 'WPS vulnerability detected';

  @override
  String get wpsWarningBody =>
      'Some nearby networks have WPS on. With the PIN method enabled the password can be bypassed; if it is your router, turn it off.';

  @override
  String get speedTestHistory => 'Test history';

  @override
  String get noSpeedTestHistory =>
      'No tests recorded yet. Run your first test above.';

  @override
  String get vulnLabTitle => 'Vulnerability lab';

  @override
  String get vulnLabSubtitle =>
      'Run security tests against your connected network';

  @override
  String get vulnLabRunAll => 'Run all tests';

  @override
  String get vulnLabRunning => 'Scanning...';

  @override
  String get vulnLabNoNetwork =>
      'No scan to test yet. With Wi-Fi and location permission on, scan nearby networks and then run the tests here.';

  @override
  String get vulnLabAllClear =>
      'All tests passed. No vulnerabilities found on this network.';

  @override
  String vulnLabFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count issues found',
      one: '1 issue found',
    );
    return '$_temp0';
  }

  @override
  String get trustNetwork => 'Trust network';

  @override
  String get untrustNetwork => 'Untrust network';

  @override
  String get trustedBaselineBadge => 'Trusted baselines';

  @override
  String get dnsProtocol => 'Protocol';

  @override
  String get dnsSsec => 'DNSSEC';

  @override
  String get dnsDohLabel => 'DoH';

  @override
  String get dnsDotLabel => 'DoT';

  @override
  String get dnsReachable => 'Reachable';

  @override
  String get dnsBlocked => 'Blocked';

  @override
  String get dnsEncryptedBlocked =>
      'This network blocks encrypted DNS — your lookups travel in plain text.';

  @override
  String get dnsInfoHijackingTitle => 'DNS hijacking';

  @override
  String get dnsInfoHijackingDesc =>
      'When your network provider or a malicious actor redirects your DNS queries to rogue servers. This allows them to monitor your activity or block certain websites.';

  @override
  String get dnsInfoEncryptedTitle => 'Encrypted DNS (DoH/DoT)';

  @override
  String get dnsInfoEncryptedDesc =>
      'DNS over HTTPS (DoH) and DNS over TLS (DoT) wrap your queries in an encrypted layer. This makes your requests unreadable to local snoopers and network admins.';

  @override
  String get dnsInfoDnssecTitle => 'DNSSEC';

  @override
  String get dnsInfoDnssecDesc =>
      'DNS Security Extensions add cryptographic signatures to your queries. This prevents \'spoofing\' where a server sends you fake IP addresses for legitimate sites.';

  @override
  String get dnsInfoResolverDriftTitle => 'DNS resolver drift';

  @override
  String get dnsInfoResolverDriftDesc =>
      'Detected when your DNS requests are being handled by different providers than configured, possibly due to transparent proxying or routing changes.';

  @override
  String get netInfoSsidTitle => 'SSID (service set identifier)';

  @override
  String get netInfoSsidDesc =>
      'The public name of your Wi-Fi network. While common, it can be spoofed by attackers to lure you into connecting to a rogue access point.';

  @override
  String get netInfoBssidTitle => 'BSSID (basic service set ID)';

  @override
  String get netInfoBssidDesc =>
      'The unique hardware address (MAC) of the wireless router. Useful for verifying that you are connected to the legitimate hardware and not a software clone.';

  @override
  String get netInfoGatewayTitle => 'Default gateway';

  @override
  String get netInfoGatewayDesc =>
      'The local IP address of your router. All your traffic passes through this point. If this changes unexpectedly, it could indicate a Man-in-the-Middle attack.';

  @override
  String get dnsReadyStatus => 'Is your DNS sound?';

  @override
  String get dnsIdleDescription =>
      'Checks who looks up site names for you, whether answers are tampered with, and which one is fastest.';

  @override
  String get netSecInfoTitle => 'Network security module';

  @override
  String get netSecInfoDesc =>
      'Monitors the integrity of connected networks, detects rogue access points, and manages your trusted Wi-Fi profiles to protect against Evil Twin attacks.';

  @override
  String get aboutSpectrumTitle => 'What is a channel?';

  @override
  String get aboutSpectrumWhatHeader => 'What is it?';

  @override
  String get aboutSpectrumWhatBody =>
      'Wi-Fi devices communicate over slices of the radio spectrum called channels. The 2.4 GHz band has only 3 truly non-overlapping channels (1, 6, 11) and is the most crowded. The 5 GHz band has many more channels and less interference. The newest 6 GHz band (Wi-Fi 6E/7) is almost empty in most homes.';

  @override
  String get aboutSpectrumWhyHeader => 'What is it for?';

  @override
  String get aboutSpectrumWhyBody =>
      'When many networks share the same channel, they take turns talking, which slows everything down (Co-channel Interference). On 2.4 GHz, even nearby channels overlap and create static (Adjacent Channel Interference). Picking a quiet channel directly improves speed, latency and connection stability.';

  @override
  String get aboutSpectrumHowHeader => 'How does it work?';

  @override
  String get aboutSpectrumHowBody =>
      'This screen scans every Wi-Fi network within range, then scores each channel from 0 to 10 based on the number of competing networks, their signal strength and any overlap with neighbors. Pick a channel marked green (≥8): it is the least crowded right now. The History tab shows whether that channel stays clear over time.';

  @override
  String get bandSpectrumTitle => 'How quiet each channel is';

  @override
  String get bandSpectrumInfoTitle => 'Channel spectrum';

  @override
  String get bandSpectrumInfoBody =>
      'Each bar is one channel. Taller and greener bars are quieter; shorter red bars are crowded. Tap a bar to see the score (0-10). The score drops by 2 for every Wi-Fi network sharing the channel (Co-channel Interference) and by smaller amounts for networks on neighboring 2.4 GHz channels (Adjacent Channel Interference). Strong nearby networks penalise more than weak distant ones.';

  @override
  String get consistentChannelInfoTitle => 'Consistent best channel';

  @override
  String get consistentChannelInfoBody =>
      'A snapshot can be misleading: a quiet channel right now may get crowded later. We average all your past scans on each channel and surface the one that consistently scores highest. If this differs from the current snapshot, the historically stable channel is often the safer long-term choice.';

  @override
  String get dfsBadgeLabel => 'DFS';

  @override
  String get dfsBadgeTooltip =>
      'DFS — shared with weather/military radar; your router may briefly switch off this channel';

  @override
  String get dfsInfoTitle => 'What is DFS?';

  @override
  String get dfsInfoBody =>
      'DFS (Dynamic Frequency Selection) channels in the 5 GHz band (52-64 and 100-144) are legally shared with weather and military radar. Wi-Fi must give priority to those radars: if the router detects a radar pulse, it has to leave the channel for at least 60 seconds — your devices will briefly disconnect and switch to another channel. DFS channels are usually less crowded (so the score is high), but they can be unreliable near airports, harbors or weather stations. We deduct 0.5 points from the score to reflect that risk. Use them if you have no nearby radar source; avoid them otherwise.';

  @override
  String get howToChangeChannelTitle => 'How do I change my Wi-Fi channel?';

  @override
  String get guideConnectedTo => 'Connected to';

  @override
  String get guideRouterVendor => 'Router brand';

  @override
  String get guideRouterUnknown => 'Unknown — generic guide shown';

  @override
  String get guideStep1 => 'Step 1 · Open the admin panel';

  @override
  String get guideStep1Body =>
      'Tap OPEN below — it launches your default browser at the router\'s admin page. (Or copy the address and paste it manually if you prefer.) You must be on this Wi-Fi for the address to work; mobile data alone won\'t reach it.';

  @override
  String get guideOpenInBrowser => 'Open';

  @override
  String get guideOpenFailedMessage =>
      'Couldn\'t open the browser automatically — copy the address and paste it manually.';

  @override
  String get guideCredentialsHeader => 'Username & password';

  @override
  String get guideCredentialsBody =>
      'When the admin page asks you to sign in:\n\n1. Look at the bottom or back of your router — there\'s usually a sticker with the default Wi-Fi password AND the admin login. The admin login is labeled \"Admin password\", \"Web password\", \"Modem password\" or \"Yönetim şifresi\". This is NOT the same as the Wi-Fi password.\n\n2. If your router has no sticker, try these factory defaults:\n   • admin / admin\n   • admin / password\n   • admin / 1234\n   • root / admin\n   • Username empty / password admin\n\n3. If your ISP installed the router (Türk Telekom, TurkNet, Vodafone, Superonline, etc.), the admin password is often the last 6-8 characters of the device serial number, also on the sticker. Many ISPs ship a unique password printed only on the sticker.\n\n4. If nothing works: someone has changed the password before. You can press and hold the RESET pin on the back of the router for 10-15 seconds to restore factory defaults — but this also wipes your Wi-Fi name and password, so you\'ll have to set them up again.\n\n5. Some modern routers replace the web admin with a phone app (e.g. TP-Link Tether, ASUS Router, Mi WiFi, Huawei AI Life). If the web page redirects you to install an app, install it and continue from there.';

  @override
  String get guideCopyAddress => 'Copy';

  @override
  String get guideAddressCopied => 'Address copied — open it in your browser';

  @override
  String get guideStep2 => 'Step 2 · Find the Wi-Fi / Wireless menu';

  @override
  String get guideStep2Body =>
      'After signing in, look for a menu called Wi-Fi, Wireless or Network Settings. Routers from different brands name it differently — the path below is for your router brand:';

  @override
  String get guideStep3 => 'Step 3 · Set the channel and apply';

  @override
  String get guideStep3Body =>
      'Find the Channel option (often labeled Channel, Kanal or Wireless Channel). Change Auto to the recommended channel from the previous screen. If your router shows a separate option for 2.4 GHz and 5 GHz, set each band to its own recommended channel. Click Save / Apply. The router will briefly restart its Wi-Fi.';

  @override
  String get guideMenuPathLabel => 'Menu path';

  @override
  String get guideGenericMenuPath =>
      'Wireless / Wi-Fi → Basic / Advanced Settings → Channel';

  @override
  String get channelWidthHeader => 'Channel width — 20 / 40 / 80 / 160 MHz';

  @override
  String get channelWidthBody =>
      'Channel width is like the number of lanes on a highway:\n• 20 MHz = 1 lane. Slow but resilient to traffic. Best for crowded 2.4 GHz.\n• 40 MHz = 2 lanes. Twice the throughput, but overlaps more neighbors.\n• 80 MHz = 4 lanes. Fast — only available on 5 GHz/6 GHz.\n• 160 MHz = 8 lanes. Maximum speed, but uses half the 5 GHz band; only worth it if no neighbors are around.\n\nRule of thumb: 20 MHz on 2.4 GHz; 80 MHz on 5 GHz; 160 MHz on 6 GHz if available.';

  @override
  String get guideRisksHeader => 'Is it safe to change the channel?';

  @override
  String get guideRisksBody =>
      'Usually, yes. The connection drops briefly while the router restarts its radio and devices reconnect by themselves; your network name and password stay. On 2.4 GHz pick 1, 6 or 11. On 5 GHz, 52–144 are radar channels: if the router detects radar it may stop broadcasting for minutes. Some channels may not suit your country or older devices. If anything gets worse, go back to Auto in the same menu.';

  @override
  String get guideNoConnection =>
      'Not connected to a Wi-Fi network — connect first to see your router\'s admin address and a tailored guide.';

  @override
  String get currentChannelLabel => 'On now';

  @override
  String currentChannelBannerYouAreOn(String channel) {
    return 'Now on $channel';
  }

  @override
  String get currentChannelBannerOptimal =>
      'It\'s already the quietest one here';

  @override
  String get spectrumOverlapTitle => 'Who is on which channel?';

  @override
  String get spectrumOverlapInfoTitle => 'Network overlap';

  @override
  String get spectrumOverlapInfoBody =>
      'Each colored shape is a Wi-Fi network. The position on the X-axis is its centre frequency, the width matches the channel width (20/40/80/160 MHz) and the height shows signal strength (top = strong, bottom = weak). Where shapes overlap, those networks share the same airtime and slow each other down. Look for a vertical slice with no shapes (or only weak ones at the bottom) — that\'s a quiet channel. Tap a shape to identify the network.';

  @override
  String get spectrumOverlapEmptyHint => 'No networks visible on this band';

  @override
  String get channelDrilldownHeader => 'Networks on this channel';

  @override
  String get channelDrilldownEmpty => 'No networks broadcasting here';

  @override
  String get hiddenSsidPlaceholder => '<hidden network>';

  @override
  String scanComparisonImproved(String delta) {
    return '$delta pts vs last scan (improved)';
  }

  @override
  String scanComparisonWorsened(String delta) {
    return '$delta pts vs last scan (worsened)';
  }

  @override
  String get scanComparisonStable => 'Stable since last scan';

  @override
  String get countryAllowlistHeader => 'Region';

  @override
  String get channelIllegalBadge => 'Not allowed';

  @override
  String get channelIllegalTooltip =>
      'This channel is not legal for Wi-Fi use in the selected region.';

  @override
  String get regionUS => 'United States';

  @override
  String get regionEU => 'Europe / Türkiye';

  @override
  String get regionJP => 'Japan';

  @override
  String get regionWorld => 'World (most permissive)';

  @override
  String get hourlyHeatmapTitle => 'Best channel by hour of day';

  @override
  String get hourlyHeatmapInsufficient =>
      'Need more history. Open this screen at different times of day to build the pattern.';

  @override
  String get afcInfoTitle => '6 GHz power classes (AFC)';

  @override
  String get afcInfoBody =>
      '6 GHz Wi-Fi is divided into three power classes:\n\n• LPI (Low Power Indoor) — Default for home routers. Up to 30 dBm EIRP, only legal indoors. No location coordination needed.\n\n• Standard Power (SP) — Outdoor + high-power indoor. Up to 36 dBm. Requires AFC (Automated Frequency Coordination): the router contacts an FCC/regulator database, supplies its GPS location, and is told which channels are free of incumbent users (satellite uplinks, fixed microwave links).\n\n• VLP (Very Low Power) — Mobile/portable use, up to 14 dBm. No coordination needed but very short range; mainly for AR/VR headsets and laptops.\n\nMost home networks see only LPI; if you spot a 6 GHz AP outdoors with strong signal, it likely runs SP and was AFC-coordinated.';

  @override
  String get advancedTopicsHeader => 'Advanced topics';

  @override
  String get advancedMeshTitle => 'Mesh & roaming';

  @override
  String get advancedMeshBody =>
      'In a mesh network (e.g. Google Nest, Eero, TP-Link Deco) you don\'t pick the channel manually — the controller picks one per node and re-balances when neighbours change. Some controllers expose a per-node channel override, but auto-mode is usually best because the system can detect interference between mesh nodes themselves. If you must override, set the front-haul (client-facing) radio of the main node to the recommended channel and let the back-haul (node-to-node) radio stay on auto.';

  @override
  String get advancedBandSteeringTitle => 'Band steering & one SSID vs two';

  @override
  String get advancedBandSteeringBody =>
      'Modern routers offer band-steering: one SSID for both 2.4 GHz and 5 GHz, with the router pushing capable devices to 5 GHz. Pros: simple, devices roam automatically. Cons: some IoT devices (smart plugs, cameras) can only see 2.4 GHz and may fail to connect when the router hides it during steering. Workaround: split the SSIDs (e.g. \"MyHome\" on 5 GHz, \"MyHome-IoT\" on 2.4 GHz) for IoT setup and merge later if you wish.';

  @override
  String get advancedWmmTitle => 'WMM / QoS';

  @override
  String get advancedWmmBody =>
      'WMM (Wi-Fi Multimedia) prioritises traffic into 4 categories: voice, video, best-effort, background. It\'s required for Wi-Fi 4+ certification and should always stay enabled. Disabling it caps your throughput at 802.11g speeds (~54 Mbps). The Channel choice doesn\'t affect WMM, but a clean channel improves all 4 categories simultaneously.';

  @override
  String get dfsCacWarning =>
      '⚠ DFS channel: when your router moves here it must listen silently for 60 seconds before broadcasting (Channel Availability Check). Wi-Fi will be temporarily unavailable during that window.';

  @override
  String get densityTrendStable => 'Stable density';

  @override
  String densityTrendVolatile(String delta) {
    return 'Volatile area · density swings $delta APs in last hour';
  }

  @override
  String get routerGroupsHeader => 'Nearby routers (dual-band)';

  @override
  String get routerGroupsInfoBody =>
      'When the same router broadcasts the same SSID on more than one band (e.g. 2.4 GHz CH 6 and 5 GHz CH 36), we group them here so you can compare both radios side by side. Tap a band chip to jump to it.';

  @override
  String crossBandSiblingHint(String band, String channel, String rating) {
    return 'Same router on $band CH $channel · $rating/10';
  }

  @override
  String get connectedChannelGuideLabel => 'You';

  @override
  String get unstableChannelTooltip =>
      'This channel\'s quality has fluctuated by more than 1.5 points across the last sessions';

  @override
  String get historyHeatmapInfoTitle => 'What is the Heatmap?';

  @override
  String get historyHeatmapInfoBody =>
      'Each row is a channel and each column is a moment in time when you ran a scan. The cell colour is the channel score at that moment: red (poor) → yellow (ok) → green (excellent). Empty cells mean the channel was not visible in that scan. Look for solid green rows — those are channels that stay clean over time.';

  @override
  String get clearChannelHistoryTitle => 'Clear channel history';

  @override
  String get clearChannelHistoryConfirmBody =>
      'Delete all channel rating records? This cannot be undone.';

  @override
  String get deleteAllLabel => 'Delete all';

  @override
  String get dualBandSiblingLabel => 'Dual band';

  @override
  String dualBandSiblingBanner(String band, String channel) {
    return 'Your modem\'s $band signal: $channel';
  }

  @override
  String get speedDoctorTagline => 'Why is the internet slow?';

  @override
  String get evilTwinDetailTitle => 'Evil Twin detail';

  @override
  String get pingStabilizerTitle => 'Fast DNS and ping monitor';

  @override
  String get pingStabilizerToggleHint => 'Off';

  @override
  String get pingStabilizerDrawerLabel => 'Fast DNS and ping';

  @override
  String get onboardingLocationEnable => 'Enable location';

  @override
  String get onboardingLocationGranted => 'Location permission granted';

  @override
  String get onboardingAcceptAllHint =>
      'Please accept all terms above to continue';

  @override
  String get onboardingDoneBody =>
      'Torcav looks at your own network and never changes anything on it. Your results stay on this phone: no account, no cloud, no analytics. Tests you start connect only to the services named in the privacy policy (for example the speed test server).';

  @override
  String get onboardingAcceptPrefix => 'I have read and accept the ';

  @override
  String get onboardingTosLink => 'Terms of Service';

  @override
  String get onboardingAcceptAnd => ' and ';

  @override
  String get onboardingPrivacyLink => 'Privacy policy';

  @override
  String get onboardingConfirmPermission =>
      'I confirm I have permission to scan the networks I will analyze.';

  @override
  String get onboardingConfirmAge => 'I confirm I am 13 years of age or older.';

  @override
  String get appTitle => 'Torcav';

  @override
  String get resetToInferred => 'Go back to the automatic choice';

  @override
  String get securityAlertsTitle => 'Security alerts';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get clearAll => 'Clear all';

  @override
  String get allSystemsClear => 'No new alerts';

  @override
  String get heuristicDetectionNote =>
      'Heuristic detection — not a confirmed attack. False positives may occur in congested environments.';

  @override
  String get markAsRead => 'Mark as read';

  @override
  String get eventTypeRogueAp => 'Rogue AP';

  @override
  String get eventTypeEvilTwin => 'Evil Twin';

  @override
  String get eventTypeDeauthAttack => 'Deauth attack';

  @override
  String get eventTypeEncryptionWeakened => 'Encryption weakened';

  @override
  String get eventTypeDeauthBurst => 'Deauth Burst';

  @override
  String get eventTypeCaptivePortal => 'Captive Portal';

  @override
  String get eventTypeUnsupported => 'Unsupported';

  @override
  String get eventTypeArpSpoofing => 'ARP spoofing';

  @override
  String get eventTypeDnsHijacking => 'DNS hijacking';

  @override
  String deepScanSuppressed(String context) {
    return 'Deep scan suppressed — connected to a $context network. Disable the safety guard in Settings to override.';
  }

  @override
  String get securityAssessmentFailed => 'Security assessment failed';

  @override
  String get retryAnalytics => 'Retry analytics';

  @override
  String get publicContextLabel => 'public';

  @override
  String get guestContextLabel => 'guest';

  @override
  String get clearScanHistoryTitle => 'Clear scan history';

  @override
  String get clearScanHistoryBody =>
      'Delete all LAN scan records? This cannot be undone.';

  @override
  String get cancelLabel => 'Cancel';

  @override
  String get networkAuditConsentTitle => 'Find devices on your network';

  @override
  String get networkAuditConsentDesc =>
      'Torcav briefly contacts each address on your local network to see which devices answer. Some routers or security tools may notice this traffic.';

  @override
  String get consentScanNodes => 'Lists the devices that answer on your Wi-Fi';

  @override
  String get consentFingerprint =>
      'Guesses each device\'s type from what it reveals about itself';

  @override
  String get consentIdentifyVulns =>
      'Points out devices with services that shouldn\'t be open';

  @override
  String get consentConfirmAuth =>
      'Only scan networks that are yours or that you may check';

  @override
  String get iUnderstand => 'I understand';

  @override
  String get iosLanDiscoveryLimited =>
      'iOS: LAN discovery is limited. mDNS browsing and ARP table access may be restricted by the OS.';

  @override
  String get androidLanVendorLimited =>
      'Android limits LAN MAC access. Vendor names may only appear for the router/gateway; other devices are identified by IP, hostname and services when available.';

  @override
  String get vendorUnavailableAndroid =>
      'Vendor unavailable: Android does not expose this device\'s LAN MAC address to apps.';

  @override
  String speedDoctorDataCostKnown(int megabytes) {
    return 'Uses about $megabytes MB of data.';
  }

  @override
  String speedDoctorDataCostUnknown(int megabytes) {
    return 'Uses data: about $megabytes MB on a 100 Mbps line.';
  }

  @override
  String get evidenceLabel => 'Evidence';

  @override
  String get runAgain => 'Run again';

  @override
  String get aboutSpeedDoctorTitle => 'About this check';

  @override
  String get sdAboutWhatTitle => 'What is it?';

  @override
  String get sdAboutWhatBody =>
      'A one-tap diagnostic that finds the likely bottleneck between you and the internet — without you having to compare numbers across separate screens.';

  @override
  String get sdAboutHowTitle => 'How does it work?';

  @override
  String get sdAboutHowBody =>
      'Five short probes run end-to-end and the results are compared against published thresholds:';

  @override
  String get sdAboutHowBullet1 =>
      'Signal — reads RSSI from the connected access point.';

  @override
  String get sdAboutHowBullet2 =>
      'Channel — scores your channel against neighbouring APs.';

  @override
  String get sdAboutHowBullet3 =>
      'Speed — runs a real download/upload test against Cloudflare.';

  @override
  String get sdAboutHowBullet4 =>
      'Bufferbloat — measures latency under load (Waveform A–F).';

  @override
  String get sdAboutHowBullet5 =>
      'DNS — benchmarks public resolvers vs. your current one.';

  @override
  String get sdAboutCategoriesTitle => 'What do the categories mean?';

  @override
  String get sdAboutCategoriesBullet1 =>
      'Weak Signal — Wi-Fi link forced into slower modes by distance / walls.';

  @override
  String get sdAboutCategoriesBullet2 =>
      'Crowded Channel — neighbouring APs on the same channel eat your air-time.';

  @override
  String get sdAboutCategoriesBullet3 =>
      'Bufferbloat — latency balloons when the link is fully loaded; calls and games suffer.';

  @override
  String get sdAboutCategoriesBullet4 =>
      'ISP Slow — Wi-Fi is fine but your plan / upstream is the ceiling.';

  @override
  String get sdAboutCategoriesBullet5 =>
      'Slow DNS — page loads feel laggy because name lookups take too long.';

  @override
  String get sdAboutEstimateTitle => 'About the speed-up estimate';

  @override
  String get sdAboutEstimateBody =>
      'Each finding shows a conservative projected gain — what you can realistically expect after applying the fix. It is a lower bound, not a guarantee, and it depends on the test conditions.';

  @override
  String get diagnosisFailed => 'Diagnosis failed';

  @override
  String get settingsIncludeHiddenDesc =>
      'Actively probes for hidden SSIDs. Off by default — only enable on networks you own.';

  @override
  String get autoScanLabel => 'Auto-scan';

  @override
  String autoScanDesc(int seconds) {
    return 'Repeat scan every ${seconds}s automatically';
  }

  @override
  String get deepScanLabel => 'Deep scan';

  @override
  String get deepScanDesc =>
      'Banner grab + exposure analysis. Only enable on networks you are authorized to test.';

  @override
  String get restrictDeepScanPublicLabel =>
      'Restrict Deep Scan on Public Wi-Fi';

  @override
  String get restrictDeepScanPublicDesc =>
      'Suppress active probing when connected to a public or guest network. Recommended — active scans on networks you do not own are the dominant legal risk.';

  @override
  String get backgroundMonitoringLabel => 'Watch while the app is closed';

  @override
  String get backgroundMonitoringDesc =>
      'Checks about every 30 minutes and notifies you if the internet drops. Android may delay it to save battery.';

  @override
  String get portScanTimeoutLabel => 'Port scan timeout';

  @override
  String get privacyAndDataLabel => 'Your data';

  @override
  String get dataRetentionLabel => 'Keep history';

  @override
  String get replayOnboardingLabel => 'Show the introduction again';

  @override
  String get wipeAllDataLabel => 'Delete all my data';

  @override
  String get legalDisclaimerBody =>
      'This application performs network observation and authorized LAN discovery. Active probing is strictly limited to service identification and security assessment. No brute-force authentication, frame injection, deauthentication packets, ARP poisoning, or credential harvesting are performed.\n\nUse of this application on networks you do not own or are not authorized to test may violate applicable laws (TCK 243/244, EU Directive 2013/40, CFAA). The user is solely responsible for ensuring lawful use.';

  @override
  String get enableDeepScanTitle => 'Enable deep scan?';

  @override
  String get enableDeepScanBody =>
      'Deep scan performs banner grabbing and service exposure analysis. This mode must only be used on networks you own or are explicitly authorized to test.\n\nProceeding on unauthorized networks may violate applicable laws.';

  @override
  String get wifiScanPermissionTitle => 'Wi-Fi scan permission';

  @override
  String get wifiScanPermissionDesc =>
      'To discover nearby Wi-Fi networks and analyze signal strength, Torcav requires Location access. This is an Android system requirement for Wi-Fi scanning.';

  @override
  String get consentScanSsids => 'Scan nearby Wi-Fi SSIDs';

  @override
  String get consentAnalyzeSignal => 'Analyze signal quality and interference';

  @override
  String get consentNoTracking => 'Torcav never tracks or shares your location';

  @override
  String get continueLabel => 'Continue';

  @override
  String get clearWifiHistoryBody =>
      'Delete all saved Wi-Fi scan sessions? This cannot be undone.';

  @override
  String get cachedResultsWarning =>
      'This list is a little old. Android limits how often apps can scan; refresh in 30 seconds.';

  @override
  String get enableDeepScanBodyWifi =>
      'Deep Scan performs banner grabbing and exposure analysis. Use only on networks you are authorized to scan. Unauthorized use may violate TCK 243/244 and similar laws.';

  @override
  String get iAmAuthorized => 'I am authorized';

  @override
  String get iosWifiScanLimited =>
      'iOS: Wi-Fi scan results are limited by Apple APIs. Active scan trigger and some network details are unavailable.';

  @override
  String get allCategoriesLabel => 'All categories (single bundle)';

  @override
  String get autoLabel => 'Auto';

  @override
  String get dismissLabel => 'Dismiss';

  @override
  String get applyLabel => 'Apply';

  @override
  String get openSettingsLabel => 'Open settings';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String get encryptionAndConfigTitle => 'Encryption & config';

  @override
  String get environmentScanTitle => 'Environment scan';

  @override
  String get dnsTestFailedTitle => 'DNS test failed';

  @override
  String get dnsTestFailedDesc =>
      'Could not reach DNS test servers. Check your connection.';

  @override
  String get dnsHijackingDetectedTitle => 'DNS hijacking detected';

  @override
  String get dnsHijackingDetectedDesc =>
      'DNS responses are being redirected to an unexpected server. This could indicate a man-in-the-middle attack or ISP interception.';

  @override
  String get dnsConfigWarningTitle => 'DNS configuration warning';

  @override
  String get dnsConfigWarningDesc =>
      'DNS configuration has potential issues that could affect privacy or security.';

  @override
  String get noIssuesDetected => 'No issues detected';

  @override
  String get retryInternetConnection => 'Retry when connected to the internet.';

  @override
  String get dnsHijackingRecommendation =>
      'Switch to a VPN immediately. Your DNS queries are being tampered with.';

  @override
  String get dnsConfigRecommendation =>
      'Review your DNS settings and consider switching to a privacy-focused DNS provider.';

  @override
  String openNetworksNearbyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open networks nearby',
      one: '1 open network nearby',
    );
    return '$_temp0';
  }

  @override
  String openNetworksNearbyDesc(int count) {
    return 'Detected $count unencrypted network(s) in range. Open networks are trivially sniffable.';
  }

  @override
  String wpsEnabledNearbyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count networks with WPS on',
      one: '1 network with WPS on',
    );
    return '$_temp0';
  }

  @override
  String wpsEnabledNearbyDesc(int count) {
    return 'WPS is on for $count nearby network(s). Where the router allows the PIN method, the PIN can be guessed and the password bypassed.';
  }

  @override
  String get wpsRecommendation =>
      'Disable WPS on your router. If these are not your networks, be aware that nearby APs may be less secure.';

  @override
  String get renderingErrorTitle => 'Rendering error';

  @override
  String get renderingErrorBody =>
      'Something went wrong while drawing this screen. Please restart the app.';

  @override
  String get dbHealedNotice =>
      'Some of your data was reset to recover from a storage issue. Please reconfigure your trusted networks if needed.';

  @override
  String get pingStabilizerConsentTitle => 'Turn on Fast DNS';

  @override
  String get pingStabilizerConsentDesc =>
      'A local VPN connection is set up on your phone. The system\'s DNS lookups go through it to the DNS server you choose, and Torcav measures latency with small DNS queries. It does not speed up or prioritise game or call traffic.';

  @override
  String get pingStabilizerConsentRouting =>
      'Your DNS lookups go to the server you choose (e.g. Cloudflare 1.1.1.1), which sees the names you look up and your IP address. Torcav has no server of its own and logs nothing.';

  @override
  String get pingStabilizerConsentDns =>
      'Only DNS lookups enter the tunnel; web, game and call traffic stays out of it and takes its normal path.';

  @override
  String get pingStabilizerConsentControl =>
      'You can stop the tunnel at any time from this screen or the notification.';

  @override
  String get pingStabilizerConsentAction => 'Start';

  @override
  String get appTitleLong => 'Torcav Wi-Fi analyzer';

  @override
  String get tosTitle => 'Terms of service';

  @override
  String get tosAcceptanceTitle => '1. acceptance';

  @override
  String get tosAcceptanceBody =>
      'By accessing or using Torcav, you agree to be bound by these Terms. If you do not agree, you must immediately cease use of the App.';

  @override
  String get tosAuthorizedTestingTitle => '2. authorized testing only';

  @override
  String get tosAuthorizedTestingBody =>
      'You represent and warrant that you will only use the App to analyze networks and devices that you own or for which you have received explicit, written authorization to test. Unauthorized access to networks is strictly prohibited and may be illegal in your jurisdiction.';

  @override
  String get tosDisclaimerTitle => '3. disclaimer of warranties';

  @override
  String get tosDisclaimerBody =>
      'The App is provided \"as is\" and \"as available\". We do not guarantee that the App will identify all security vulnerabilities or that its results are 100% accurate. Use at your own risk.';

  @override
  String get tosLiabilityTitle => '4. limitation of liability';

  @override
  String get tosLiabilityBody =>
      'In no event shall the developers be liable for any damages (including, without limitation, damages for loss of data or profit, or due to business interruption) arising out of the use or inability to use the App.';

  @override
  String get tosModificationsTitle => '5. modifications';

  @override
  String get tosModificationsBody =>
      'We reserve the right to modify these terms at any time. Continued use of the App following any changes constitutes acceptance of the new terms.';

  @override
  String get tosLastUpdated => 'Last updated: April 2026';

  @override
  String get legalNoticeTitle => 'Legal notice';

  @override
  String get legalNoticeBody =>
      'This application is a security auditing tool. Misuse of this software to access or monitor networks without permission is strictly prohibited.';

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get privacyIntro =>
      'Torcav is built on the principle of \"Privacy by Default\". Almost every byte stays on your device — no accounts, no cloud sync, no analytics, no advertising. A handful of features connect to public technical endpoints (Cloudflare, Google\'s captive-portal probe, public DNS resolvers, Google\'s STUN servers) — those see only your IP, never any Torcav-internal identifier. You can wipe every persisted record with one tap.';

  @override
  String get privacyViewFullGithub => 'View full policy on GitHub';

  @override
  String get privacyFullPolicyDesc =>
      'The card list below is a summary. The canonical, KVKK + GDPR-formatted policy is hosted at github.io.';

  @override
  String get privacyResponsibleTitle => 'Who is responsible';

  @override
  String get privacyIndividualDev => 'Individual developer';

  @override
  String privacyDevBody(String email) {
    return 'Torcav is operated by an individual developer (Halil İbrahim Avşar), not a registered company. You can reach the data controller directly at $email.';
  }

  @override
  String get privacyDataCollectionTitle => 'Data collection & usage';

  @override
  String get privacyWifiAnalysisTitle => 'Wi-Fi & network analysis';

  @override
  String get privacyWifiAnalysisBody =>
      'Nearby SSID/BSSID/RSSI metadata and security flags (WPA2/WPA3/WPS/PMF) are read from the OS scan API. This data stays in a local SQLite database encrypted at rest. It is never uploaded.';

  @override
  String get privacyLanInventoryTitle => 'LAN device inventory';

  @override
  String get privacyLanInventoryBody =>
      'When you run a LAN scan, the app collects IP/MAC/hostname/vendor/open ports for devices on the same network. This may include third-party devices — anonymisation is on by default for exports.';

  @override
  String get privacyLocationTitle => 'Location Permission (Wi-Fi only)';

  @override
  String get privacyLocationBody =>
      'Android requires the location permission to enable Wi-Fi scanning. Torcav uses it strictly for that — we do not read GPS coordinates and we do not track movement. Location is not used while the app is closed.';

  @override
  String get privacySensorsTitle => 'Sensors & heatmap';

  @override
  String get privacySensorsBody =>
      'The signal map uses the motion sensors and the compass to follow how you walk through your home. Neither the camera nor GPS is used.';

  @override
  String get privacyAiTitle => 'AI / local classification';

  @override
  String get privacyAiBody =>
      'Device-type identification uses a local ONNX model. No proprietary or vendor data leaves the device.';

  @override
  String get privacyExternalEndpointsTitle => 'External endpoints';

  @override
  String get privacyCloudflareTitle => 'Cloudflare speed test';

  @override
  String get privacyCloudflareBody =>
      '“Measure and improve” and the speed test page run 10 seconds of download and 10 seconds of upload against speed.cloudflare.com; the data used scales with your link speed (about 250 MB on 100 Mbps, several times that on a gigabit line). Cloudflare sees your IP — no Torcav identifier or telemetry is attached.';

  @override
  String get privacyDnsProbesTitle => 'Public DNS probes';

  @override
  String get privacyDnsProbesBody =>
      'For the DNS comparison, 1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS and AdGuard are asked for google.com (no user identifiers). The DNS test also asks your resolver for: google.com and cloudflare.com, whoami.akamai.net (which resolver answers), dnssec-failed.org, which is signed wrongly on purpose (DNSSEC test), and a random name that cannot exist (hijack test). The background check asks 1.1.1.1 only when your modem\'s DNS does not answer. With Fast DNS on, your lookups go to the server you chose; latency is measured with cloudflare.com queries.';

  @override
  String get privacyCaptivePortalTitle => 'Captive portal probe';

  @override
  String get privacyCaptivePortalBody =>
      'connectivitycheck.gstatic.com receives a plain request to detect captive portals — the same probe Android itself runs. With background monitoring on, the app repeats it about every 30 minutes to see whether your Wi-Fi reaches the internet.';

  @override
  String get privacyBreachCheckTitle =>
      'Password breach check (Have I Been Pwned)';

  @override
  String get privacyBreachCheckBody =>
      'The breach check queries api.pwnedpasswords.com with k-anonymity: the password is SHA-1 hashed on this device and only the first 5 characters of the hash are ever sent. The full password or full hash never leaves the phone, and nothing is logged or stored.';

  @override
  String get privacyNoTrackersTitle => 'No analytics, no trackers, no ads';

  @override
  String get privacyNoTrackersBody =>
      'There are zero analytics SDKs, zero advertising IDs, zero crash-reporting services in v1.0. We do not phone home on app start.';

  @override
  String get privacyRetentionTitle => 'Retention & deletion';

  @override
  String get privacyConfigRetentionTitle => 'Configurable retention';

  @override
  String get privacyConfigRetentionBody =>
      'Settings → Privacy lets you set retention windows (7-365 days) for scan history, speed tests (including diagnosis records) and security events. The default is 30 days. Older records are pruned automatically.';

  @override
  String get privacyWipeLocalDataTitle => 'Wipe all local data';

  @override
  String get privacyWipeLocalDataBody =>
      'A single tap in Settings → Privacy clears every persisted record: scans, devices, security events, heatmap sessions, LAN history, exports. Irreversible.';

  @override
  String get privacyRightsTitle => 'Your rights';

  @override
  String get privacyKvkkGdprTitle => 'KVKK (Turkey) + GDPR (EU/EEA)';

  @override
  String privacyRightsBody(String email) {
    return 'You can request access, correction, deletion, or portability of your data. For deletion, the in-app Wipe All button is the fastest path. For other requests, email $email — we respond within 30 days.';
  }

  @override
  String get privacyChildrenTitle => 'Children\'s privacy';

  @override
  String get privacyChildrenBody =>
      'Torcav is not directed at users under 13 and presumes the user is old enough to take responsibility for the network being scanned.';

  @override
  String get privacyAuthorisedUseTitle => 'Authorised use only';

  @override
  String get privacyAuthorisedUseBody =>
      'Use Torcav on networks you own or are explicitly authorised to scan. Active LAN discovery and port scanning on networks you do not own may violate Turkish, EU, and US laws.';

  @override
  String get privacyContactLabel => 'Contact';

  @override
  String get privacyEffectiveDate => 'Effective 2026-12-30 • version 1.0';

  @override
  String get hardeningTitle => 'Router hardening';

  @override
  String get hardeningMarkDone => 'Mark done';

  @override
  String get hardeningOpenAdmin => 'Open admin panel';

  @override
  String get hardeningStepsTitle => 'Action steps';

  @override
  String get hardeningMenuHintsTitle => 'Common menu names';

  @override
  String get hardeningCriticalBadge => 'Critical';

  @override
  String get hardeningChangeAdminPasswordTitle =>
      'Change router admin password';

  @override
  String get hardeningChangeAdminPasswordBody =>
      'Default admin credentials (admin/admin, admin/password) are publicly documented. Anyone on your Wi-Fi can open the admin panel and rewrite settings — DNS hijack, redirect traffic, lock you out.';

  @override
  String get hardeningChangeAdminPasswordStep1 =>
      'Tap the big OPEN ADMIN PANEL button at the top of this page. Your browser will open the router login page.';

  @override
  String get hardeningChangeAdminPasswordStep2 =>
      'Log in. Try \"admin\" as username and \"admin\" or \"password\" as password if you haven\'t changed it.';

  @override
  String get hardeningChangeAdminPasswordStep3 =>
      'Find a menu named \"Administration\", \"System\", \"Maintenance\" or \"Account\".';

  @override
  String get hardeningChangeAdminPasswordStep4 =>
      'Inside that menu look for \"Login password\", \"Admin password\" or \"Change password\".';

  @override
  String get hardeningChangeAdminPasswordStep5 =>
      'Pick a NEW password — at least 12 characters, mix uppercase, lowercase, numbers and a symbol.';

  @override
  String get hardeningChangeAdminPasswordStep6 =>
      'Save / Apply. The router may reboot for ~30 seconds.';

  @override
  String get hardeningChangeAdminPasswordStep7 =>
      'Write the new password down somewhere safe.';

  @override
  String get hardeningChangeAdminPasswordStep8 =>
      'Once saved, come back here and tap MARK DONE.';

  @override
  String get hardeningUseWpa3OrWpa2AesTitle =>
      'Use WPA3, fall back to WPA2-AES';

  @override
  String get hardeningUseWpa3OrWpa2AesBody =>
      'WPA3 is the modern Wi-Fi encryption standard. WPA/TKIP and WEP can be cracked in minutes.';

  @override
  String get hardeningDisableWpsTitle => 'Disable WPS';

  @override
  String get hardeningDisableWpsBody =>
      'If WPS\'s PIN method is on, an attacker can guess the PIN and reach your password. Turn it off.';

  @override
  String get hardeningEnablePmfTitle => 'Enable PMF / 802.11w';

  @override
  String get hardeningEnablePmfBody =>
      'Protected Management Frames stop attackers from knocking your devices offline.';

  @override
  String get hardeningEnableGuestNetworkTitle => 'Enable a guest network';

  @override
  String get hardeningEnableGuestNetworkBody =>
      'A second SSID for visitors and IoT devices keeps your private network safe.';

  @override
  String get hardeningDisableRemoteAdminTitle =>
      'Disable remote / WAN-side admin';

  @override
  String get hardeningDisableRemoteAdminBody =>
      'If the admin panel is reachable from the internet, anyone can try default passwords.';

  @override
  String get hardeningUpdateFirmwareTitle => 'Update firmware';

  @override
  String get hardeningUpdateFirmwareBody =>
      'Most home routers have known security holes that vendors patch quietly.';

  @override
  String get hardeningStrongPassphraseTitle => 'Use a strong Wi-Fi passphrase';

  @override
  String get hardeningStrongPassphraseBody =>
      '12+ characters, mixed case, never reused from another service.';

  @override
  String gatewayCopyError(String ip) {
    return 'Could not open the browser automatically. Gateway IP $ip has been copied — paste it into your browser\'s address bar.';
  }

  @override
  String gatewayCopied(String ip) {
    return 'Gateway IP $ip copied to clipboard.';
  }

  @override
  String get hardeningConnectWifiHint =>
      'Connect to your home Wi-Fi to track progress per router. The checklist still works without a connection.';

  @override
  String get progressLabel => 'Progress';

  @override
  String get tapToCopy => 'tap to copy';

  @override
  String get hardeningOpenAdminDesc =>
      'Launch your router login page in the browser';

  @override
  String get hardeningConnectWifiRequired => 'Connect to Wi-Fi first';

  @override
  String get hardeningGatewayHintDisconnected =>
      'Once connected, the gateway IP appears above and the button will launch your browser.';

  @override
  String get hardeningGatewayHintConnected =>
      'Doesn\'t open? Tap the gateway IP above to copy it, then paste it into your browser\'s address bar (Chrome, Firefox, etc.).';

  @override
  String get whyThisMattersLabel => 'Why this matters';

  @override
  String get markAsTodoLabel => 'MARK AS todo';

  @override
  String get vpnRecommendation =>
      'Use a trusted VPN when connecting to unknown or untrusted networks.';

  @override
  String get exportLocalDataTitle => 'Everything stored on the phone';

  @override
  String get exportLocalDataDesc =>
      'Your data on this device, in your hands. Pick a category and share or save it as JSON.';

  @override
  String get exportCategoryLabel => 'Category';

  @override
  String get exportFormatLabel => 'Format';

  @override
  String get jsonExportLabel => 'JSON — full, machine-readable';

  @override
  String get csvExportLabel => 'CSV — opens in Excel/Sheets';

  @override
  String get csvSingleCategoryOnlyLabel => 'CSV — single category only';

  @override
  String get htmlExportLabel => 'HTML — viewable in browser';

  @override
  String get anonymizeIdentifiersLabel => 'Anonymize identifiers';

  @override
  String get anonymizeIdentifiersDesc =>
      'Mask BSSID/MAC last 3 octets, redact SSID and hostname.';

  @override
  String get noIdentifiersToMaskDesc =>
      'This category has no identifiers to mask.';

  @override
  String get exportingLabel => 'Exporting…';

  @override
  String exportAsLabel(String format) {
    return 'EXPORT AS $format';
  }

  @override
  String get exportPrivacyNote =>
      'Stays on your device until you share it. Nothing is sent to any server.';

  @override
  String get categoryWifiScanHistory => 'Wi-Fi scan history';

  @override
  String get categorySpeedTestResults => 'Speed test results';

  @override
  String get categorySecurityEvents => 'Security events';

  @override
  String get categoryKnownAndTrustedNetworks => 'Known + trusted networks';

  @override
  String get categoryChannelRatingsHistory => 'Channel ratings history';

  @override
  String get categoryHeatmapSessions => 'Heatmap sessions';

  @override
  String get categoryLanScanLatest => 'LAN scan (latest)';

  @override
  String get categoryDeviceLabelOverrides => 'Device label overrides';

  @override
  String get categoryPinnedNetworks => 'Pinned networks';

  @override
  String get categoryScoreHistory => 'Security score history';

  @override
  String get categoryNetworkContextOverrides => 'Network context overrides';

  @override
  String get categoryRouterHardeningProgress => 'Router hardening progress';

  @override
  String get macRandomizedLabel => 'MAC randomized';

  @override
  String get notificationsBlockedTitle => 'Notifications are blocked';

  @override
  String get notificationsBlockedDesc =>
      'The live ping HUD lives in the notification shade. Without notifications you cannot see ping while gaming. On MIUI/Xiaomi, also enable \"Show on Lock screen\" and \"Floating notifications\".';

  @override
  String get liveLatencyLabel => 'Live latency';

  @override
  String get latencyStatLabel => 'Latency';

  @override
  String get jitterStatLabel => 'Jitter';

  @override
  String get lossStatLabel => 'Loss';

  @override
  String baselineLatencyLabel(String ms) {
    return 'Baseline (pre-tunnel): $ms ms';
  }

  @override
  String jitterThresholdLabel(String ms) {
    return 'Jitter alarm threshold: $ms ms';
  }

  @override
  String get dnsLabel => 'DNS';

  @override
  String get notNowLabel => 'Not now';

  @override
  String get newNetworkLabel => '+ New';

  @override
  String get goneNetworkLabel => 'Gone';

  @override
  String get hiddenNetworkLabel => '[Hidden]';

  @override
  String get randomizedMacDetectedLabel => 'Randomized MAC detected';

  @override
  String get howPingStabilizerWorksTitle => 'How Fast DNS works';

  @override
  String get stabilizerExplainerSubtitle =>
      'Runs on your device; it only changes DNS and watches your connection.';

  @override
  String get whatItDoesTitle => 'What it does';

  @override
  String get whatItDoesBullet1 =>
      'Sets up a local VPN connection on your phone. Only the system\'s DNS lookups enter it; other traffic does not, and nothing passes through a Torcav server.';

  @override
  String get whatItDoesBullet2 =>
      'Sends DNS lookups to the server you choose. With auto selection on (the default) it measures the servers regularly and switches when one is clearly faster.';

  @override
  String get whatItDoesBullet3 =>
      'Watches latency, jitter and packet loss; when a problem lasts more than a few seconds it warns you and tells you what you can do. The warning goes away by itself once the problem is over.';

  @override
  String get whatItDoesBullet4 =>
      'Jitter is the smoothed average change in latency between successive measurements (the RFC 3550 method call apps use). Measurements are small queries to the selected DNS server, so your latency to a game server can differ.';

  @override
  String get whatItDoesNotTitle => 'What it does NOT do';

  @override
  String get whatItDoesNotBullet1 =>
      'It cannot make your ISP\'s route to the game server physically shorter — no on-device app can.';

  @override
  String get whatItDoesNotBullet2 =>
      'It does not replace a paid VPN/relay service like ExitLag or WTFast (those route via their own servers; this is local-only).';

  @override
  String get whatItDoesNotBullet3 =>
      'It does not prioritise or mark other apps\' traffic (no QoS): game and call packets travel exactly as before.';

  @override
  String get risksAndThingsToKnowTitle => 'Risks & things to know';

  @override
  String get risksBullet1 =>
      'Android shows a key icon while the tunnel is active — that is normal and required by the system.';

  @override
  String get risksBullet2 =>
      'Android runs one VPN at a time. If another VPN is on (a work VPN, an ad blocker…), Torcav warns you first; if you start anyway, that VPN disconnects. If another VPN is turned on later, Fast DNS stops.';

  @override
  String get risksBullet3 =>
      'A persistent live notification (current ping + Stop button) stays in the shade while the tunnel runs — that is your in-game HUD; do not swipe it away.';

  @override
  String get risksBullet4 =>
      'On Xiaomi/MIUI, OnePlus/OxygenOS and similar skins, you may need to allow Torcav under Settings → Notifications and Settings → Battery → No restrictions, or the OS will silently hide the notification.';

  @override
  String get risksBullet5 =>
      'Auto switching changes which server answers your lookups while the tunnel is on. When Fast DNS stops, the phone goes back to its own DNS setting.';

  @override
  String get risksBullet6 =>
      'While running it sends one small DNS query a second (about 0.6 MB an hour); with the screen off and no call, one every 10 seconds. On mobile data it can drain the battery somewhat faster; turn it off when you are done.';

  @override
  String bssidLabel(String bssid) {
    return 'BSSID: $bssid';
  }

  @override
  String gatewayWithIpLabel(String gateway) {
    return 'GATEWAY: $gateway';
  }

  @override
  String get trustedBadge => 'Trusted';

  @override
  String get identifiedBadge => 'Identified';

  @override
  String authEstablishedLabel(String date) {
    return 'AUTH: ESTABLISHED $date';
  }

  @override
  String get revokeTrustTooltip => 'Revoke trust';

  @override
  String get apsLabel => 'APs';

  @override
  String get openLabel => 'Open';

  @override
  String get wpsLabel => 'WPS';

  @override
  String get wepLabel => 'WEP';

  @override
  String get publicWifiLabel => 'Public Wi-Fi';

  @override
  String get guestNetworkLabel => 'Guest network';

  @override
  String get publicWifiDesc =>
      'Open or untrusted network — assume traffic can be observed.';

  @override
  String get guestNetworkDesc =>
      'You are on a guest segment. Treat as untrusted by default.';

  @override
  String get tipVpnTitle => 'Use a VPN';

  @override
  String get tipVpnBody =>
      'Tunnel traffic through a trusted VPN before sending anything sensitive. Built-in OS VPN is fine for most users.';

  @override
  String get tipHttpsTitle => 'Verify HTTPS';

  @override
  String get tipHttpsBody =>
      'Only enter credentials on sites with a locked padlock. Reject certificate warnings — they are how attackers strip TLS.';

  @override
  String get tipSensitiveTitle => 'Defer sensitive actions';

  @override
  String get tipSensitiveBody =>
      'Avoid banking, payments, password resets and account logins until you are back on a trusted network.';

  @override
  String get tipDnsTitle => 'Check DNS health';

  @override
  String get tipDnsBody =>
      'Public hotspots can hijack DNS. Run a DNS test from this screen to confirm responses are not being rewritten.';

  @override
  String evilTwinPrefix(String confidence) {
    return 'EVIL TWIN · $confidence';
  }

  @override
  String get whatIsEvilTwinTitle => 'What is an evil-twin?';

  @override
  String get whyItMattersTitle => 'Why does it matter?';

  @override
  String get whatWeObservedTitle => 'What we observed';

  @override
  String get whatLookedLegitimateTitle => 'What looked legitimate';

  @override
  String get whatYouShouldDoTitle => 'What you should do';

  @override
  String get hardeningUseWpa3OrWpa2AesStep1 =>
      'Open the admin panel using the button at the top.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep2 =>
      'Find the wireless section: \"Wireless\", \"Wi-Fi\" or \"WLAN\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep3 =>
      'Look for a security or encryption setting — usually called \"Security mode\", \"Authentication\" or \"Encryption\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep4 =>
      'Choose the strongest option in this order: WPA3-Personal > WPA2/WPA3 mixed > WPA2-Personal (AES). Avoid anything labelled \"WPA-PSK\", \"TKIP\", \"WEP\" or \"Open\" — these are insecure.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep5 =>
      'If you set WPA3-Personal and an old device (smart bulb, printer, older phone) stops working, switch to \"WPA2/WPA3 mixed\" — that lets old gear connect while new devices still use WPA3.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep6 =>
      'If you have separate 2.4 GHz and 5 GHz settings, change BOTH bands.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep7 =>
      'Save / Apply. Your devices may briefly disconnect — they will rejoin in a few seconds.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep8 =>
      'Come back here and tap MARK DONE.';

  @override
  String get hardeningDisableWpsStep1 => 'Open the admin panel.';

  @override
  String get hardeningDisableWpsStep2 => 'Find the Wireless or Wi-Fi section.';

  @override
  String get hardeningDisableWpsStep3 =>
      'Look for a sub-menu called \"WPS\", \"Easy Setup\", \"Quick Connect\" or a tab inside Wireless Settings labelled WPS.';

  @override
  String get hardeningDisableWpsStep4 =>
      'Switch the WPS toggle to OFF / Disabled.';

  @override
  String get hardeningDisableWpsStep5 =>
      'Some routers also have a physical WPS button on the device — that will stop working too, which is the goal.';

  @override
  String get hardeningDisableWpsStep6 => 'Save / Apply.';

  @override
  String get hardeningDisableWpsStep7 =>
      'From now on, when you connect a new device just type the Wi-Fi password normally. Takes 10 extra seconds, removes a serious attack path.';

  @override
  String get hardeningDisableWpsStep8 => 'Come back here and tap MARK DONE.';

  @override
  String get hardeningEnablePmfStep1 => 'Open the admin panel.';

  @override
  String get hardeningEnablePmfStep2 => 'Go to the Wireless / Wi-Fi section.';

  @override
  String get hardeningEnablePmfStep3 =>
      'Look in \"Advanced\" or \"Wireless Security\" for a setting called \"PMF\", \"802.11w\" or \"Management Frame Protection\".';

  @override
  String get hardeningEnablePmfStep4 =>
      'Set it to \"Required\" if all your devices are recent (last ~5 years). If older devices stop seeing the network, change it to \"Optional / Capable\" — that still helps, just less strictly.';

  @override
  String get hardeningEnablePmfStep5 =>
      'If you cannot find this setting at all, your router may have it baked into WPA3 mode (so completing item 2 above already covers it). In that case, tap MARK DONE here too.';

  @override
  String get hardeningEnablePmfStep6 => 'Save / Apply.';

  @override
  String get hardeningEnablePmfStep7 => 'Come back here and tap MARK DONE.';

  @override
  String get hardeningEnableGuestNetworkStep1 => 'Open the admin panel.';

  @override
  String get hardeningEnableGuestNetworkStep2 =>
      'Find a menu called \"Guest Network\", \"Guest Wi-Fi\" or \"Multi-SSID\".';

  @override
  String get hardeningEnableGuestNetworkStep3 =>
      'Enable it. Give it a different name from your main Wi-Fi — for example, if your main is \"Home\", call the guest one \"Home-Guest\".';

  @override
  String get hardeningEnableGuestNetworkStep4 =>
      'Set a password. It can be simpler than your main one (guests will type it), but still 10+ characters.';

  @override
  String get hardeningEnableGuestNetworkStep5 =>
      'Look for a setting called \"Client Isolation\", \"AP Isolation\" or \"Guest network isolation\". Turn it ON. This stops guest devices from talking to each other or to your private network.';

  @override
  String get hardeningEnableGuestNetworkStep6 =>
      'Move your IoT devices (smart plugs, cameras, robot vacuum, smart TV) over to the guest network — connect them with the new password.';

  @override
  String get hardeningEnableGuestNetworkStep7 => 'Save / Apply.';

  @override
  String get hardeningEnableGuestNetworkStep8 =>
      'Come back here and tap MARK DONE.';

  @override
  String get hardeningDisableRemoteAdminStep1 => 'Open the admin panel.';

  @override
  String get hardeningDisableRemoteAdminStep2 =>
      'Go to \"Administration\", \"System Tools\" or \"Security\".';

  @override
  String get hardeningDisableRemoteAdminStep3 =>
      'Find a setting called \"Remote Management\", \"Web Access from WAN\" or \"Remote admin\".';

  @override
  String get hardeningDisableRemoteAdminStep4 => 'Switch it OFF / Disabled.';

  @override
  String get hardeningDisableRemoteAdminStep5 =>
      'While here, also check for \"Cloud / Remote App access\" (some brands have this — TP-Link Tether, Asus Router app, Mi Wi-Fi). If you do not actively use that app, turn it off too.';

  @override
  String get hardeningDisableRemoteAdminStep6 => 'Save / Apply.';

  @override
  String get hardeningDisableRemoteAdminStep7 =>
      'You can still manage your router from inside your home — only the remote / public-internet path is closed.';

  @override
  String get hardeningDisableRemoteAdminStep8 =>
      'Come back here and tap MARK DONE.';

  @override
  String get hardeningUpdateFirmwareStep1 => 'Open the admin panel.';

  @override
  String get hardeningUpdateFirmwareStep2 =>
      'Find a menu called \"Firmware Update\", \"System Update\", \"Online Upgrade\" or \"Maintenance\".';

  @override
  String get hardeningUpdateFirmwareStep3 =>
      'Tap \"Check for update\" or \"Online check\". The router will look for a newer version on the vendor server.';

  @override
  String get hardeningUpdateFirmwareStep4 =>
      'If an update is offered, install it. The router will reboot for 2-5 minutes — do NOT unplug it during the update or it can become a paperweight.';

  @override
  String get hardeningUpdateFirmwareStep5 =>
      'After it comes back, go to the same menu and look for \"Auto update\" or \"Automatic upgrade\". Turn it ON if available.';

  @override
  String get hardeningUpdateFirmwareStep6 =>
      'Some older routers do not have online updates. In that case, note the router model from the device sticker, search the vendor website, download the latest firmware file, and use the \"Manual upload\" option in the same menu.';

  @override
  String get hardeningUpdateFirmwareStep7 =>
      'Come back here and tap MARK DONE.';

  @override
  String get hardeningStrongPassphraseStep1 => 'Open the admin panel.';

  @override
  String get hardeningStrongPassphraseStep2 =>
      'Go to \"Wireless\", \"Wi-Fi\" or \"WLAN\".';

  @override
  String get hardeningStrongPassphraseStep3 =>
      'Find the password field — labelled \"Wireless password\", \"Pre-Shared Key (PSK)\", \"Wireless Key\" or simply \"Password\".';

  @override
  String get hardeningStrongPassphraseStep4 =>
      'Replace it with a NEW passphrase: at least 12 characters, with a mix of uppercase, lowercase, numbers and a symbol. Avoid dictionary words and personal info (birthdays, pet names).';

  @override
  String get hardeningStrongPassphraseStep5 =>
      'A good trick: pick three unrelated words plus a number, e.g. \"correct-horse-battery-9\". Long passphrases are harder to crack than short complex ones.';

  @override
  String get hardeningStrongPassphraseStep6 =>
      'If you have separate 2.4 GHz and 5 GHz networks, change BOTH.';

  @override
  String get hardeningStrongPassphraseStep7 =>
      'Save / Apply. Every device will disconnect — re-enter the new password on each one.';

  @override
  String get hardeningStrongPassphraseStep8 =>
      'Write the password down (password manager, fridge note for visitors, whatever works for you).';

  @override
  String get hardeningStrongPassphraseStep9 =>
      'Come back here and tap MARK DONE.';

  @override
  String get severity_critical => 'Critical';

  @override
  String get severity_high => 'High';

  @override
  String get severity_medium => 'Medium';

  @override
  String get severity_low => 'Low';

  @override
  String get severity_info => 'Info';

  @override
  String get rule_scan_deep_scan_active_title => 'Active probing active';

  @override
  String get rule_scan_deep_scan_active_desc =>
      'Deep scan is enabled, performing more intrusive network tests.';

  @override
  String get rule_scan_deep_scan_active_rec =>
      'Use only on networks you own or have permission to scan.';

  @override
  String get rule_wifi_open_network_title => 'Open network';

  @override
  String get rule_wifi_open_network_desc =>
      'No encryption. People nearby can see which sites you connect to and read anything not protected by HTTPS.';

  @override
  String get rule_wifi_open_network_rec =>
      'Avoid sensitive activity. Prefer trusted VPN or different network.';

  @override
  String get rule_wifi_wep_title => 'WEP encryption';

  @override
  String get rule_wifi_wep_desc =>
      'WEP is deprecated and can be cracked quickly.';

  @override
  String get rule_wifi_wep_rec => 'Reconfigure AP to WPA2 or WPA3 immediately.';

  @override
  String get rule_wifi_legacy_wpa_title => 'Legacy WPA';

  @override
  String get rule_wifi_legacy_wpa_desc =>
      'WPA/TKIP is older and weaker against modern attack techniques.';

  @override
  String get rule_wifi_legacy_wpa_rec => 'Upgrade AP and clients to WPA2/WPA3.';

  @override
  String get rule_wifi_hidden_ssid_title => 'Hidden SSID';

  @override
  String get rule_wifi_hidden_ssid_desc =>
      'Hidden SSIDs are still discoverable and may hurt compatibility.';

  @override
  String get rule_wifi_hidden_ssid_rec =>
      'Hidden SSID alone is not protection. Focus on strong encryption.';

  @override
  String get rule_wifi_very_weak_signal_title => 'Very weak signal';

  @override
  String get rule_wifi_very_weak_signal_desc =>
      'Weak signal can indicate unstable links and spoofing susceptibility.';

  @override
  String get rule_wifi_very_weak_signal_rec =>
      'Move closer to AP or validate BSSID consistency.';

  @override
  String get rule_wifi_wps_enabled_title => 'WPS enabled';

  @override
  String get rule_wifi_wps_enabled_desc =>
      'WPS is on. If the router allows the WPS PIN method, the PIN can be guessed and the password bypassed; push-button WPS is much less exposed. The scan cannot tell which method is enabled.';

  @override
  String get rule_wifi_wps_enabled_rec =>
      'Turn WPS off in your router settings; the password is enough to connect new devices.';

  @override
  String get rule_wifi_pmf_not_enforced_title =>
      'Management frames unprotected';

  @override
  String get rule_wifi_pmf_not_enforced_desc =>
      'This access point does not enforce Protected Management Frames (PMF / 802.11w), allowing deauthentication attacks.';

  @override
  String get rule_wifi_pmf_not_enforced_rec =>
      'Enable PMF in your router settings (often labelled \"802.11w\" or \"Management Frame Protection\").';

  @override
  String get rule_wifi_suspicious_sibling_ap_title => 'Potential Evil Twin';

  @override
  String get rule_wifi_suspicious_sibling_ap_desc =>
      'A nearby access point uses this network\'s name with much weaker or no encryption. That is what an imitation looks like.';

  @override
  String get rule_wifi_suspicious_sibling_ap_rec =>
      'Check which one you are on before entering passwords.';

  @override
  String get rule_wifi_suspicious_ssid_title => 'Suspicious network name';

  @override
  String get rule_wifi_suspicious_ssid_desc =>
      'This SSID matches common honeypot/lure patterns (e.g. \"Free WiFi\") used by attackers to trick users.';

  @override
  String get rule_wifi_suspicious_ssid_rec =>
      'Verify this network with the venue operator before connecting. Use a VPN if you must connect.';

  @override
  String get rule_wifi_high_channel_congestion_title =>
      'High channel congestion';

  @override
  String get rule_wifi_high_channel_congestion_desc =>
      'Heavy congestion on this channel degrades performance and connection reliability.';

  @override
  String get rule_wifi_high_channel_congestion_rec =>
      'Ask the network admin to switch to a less congested channel.';

  @override
  String get rule_wifi_only_24ghz_title => '2.4 GHz only';

  @override
  String get rule_wifi_only_24ghz_desc =>
      'This network only broadcasts on the crowded 2.4 GHz band. 5 GHz offers better performance.';

  @override
  String get rule_wifi_only_24ghz_rec =>
      'Enable 5 GHz band on your router for better performance.';

  @override
  String get rule_trusted_baseline_drift_title => 'Trusted baseline drift';

  @override
  String get rule_trusted_baseline_drift_desc =>
      'This access point\'s security settings are weaker than when you trusted it.';

  @override
  String get rule_trusted_baseline_drift_rec =>
      'Check the router settings; if you did not make this change, do not trust the network again.';

  @override
  String get rule_hardware_vulnerability_title => 'Vulnerable hardware';

  @override
  String get rule_hardware_vulnerability_desc =>
      'BSSID prefix matches a known vulnerable hardware profile.';

  @override
  String get rule_hardware_vulnerability_rec =>
      'Check for manufacturer firmware updates addressing known CVEs for this model.';

  @override
  String get noLiveScanAvailable => 'No live scan available';

  @override
  String noLiveScanDesc(String ssid) {
    return 'We don\'t have a fresh Wi-Fi scan that includes \"$ssid\" right now, so the live signal breakdown isn\'t available. Run a new Wi-Fi scan from the Discovery tab and reopen this alert to see the full evidence.';
  }

  @override
  String get networkLabel => 'Network';

  @override
  String get noActivityYet => 'No activity yet';

  @override
  String get runFirstScanDesc =>
      'Run your first scan to populate the timeline.';

  @override
  String get networkContextTitle => 'What kind of network is this?';

  @override
  String get networkContextHomeDesc =>
      'Your own modem or one you know. I only compare your plan\'s speed here.';

  @override
  String get networkContextPublicDesc =>
      'Café, hotel, airport. Security warnings are stricter here.';

  @override
  String get networkContextGuestDesc => 'A network someone set up for guests.';

  @override
  String get networkContextUnknownDesc => 'Leave it to me to decide.';

  @override
  String scanVia(String backend) {
    return 'Scan via $backend';
  }

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get rogueApSuspected => 'Rogue AP suspected';

  @override
  String get deauthActivity => 'Deauth activity';

  @override
  String get captivePortal => 'Captive portal';

  @override
  String get evilTwinDetected => 'Evil twin detected';

  @override
  String get encryptionDowngrade => 'Encryption downgrade';

  @override
  String get unsupportedOp => 'Unsupported op';

  @override
  String get arpSpoofing => 'ARP spoofing';

  @override
  String get dnsHijacking => 'DNS hijacking';

  @override
  String signalStability(String stability) {
    return 'Signal swing ±$stability dB';
  }

  @override
  String get metricSignal => 'Signal';

  @override
  String get metricScoreTrend => 'Score trend';

  @override
  String get metricChannels => 'Channels';

  @override
  String get metricThreats => 'Threats';

  @override
  String get metricSpeed => 'Speed';

  @override
  String get severityCrit => 'Crit.';

  @override
  String get severityHighShort => 'High';

  @override
  String get severityMedShort => 'Med';

  @override
  String get severityInfoShort => 'Info';

  @override
  String get hardenRouterTitle => 'Harden router';

  @override
  String get hardenRouterSubtitle => 'Security checklist';

  @override
  String get loadedLatencyLabel => 'Loaded latency';

  @override
  String get clearHistoryTooltip => 'Clear all history';

  @override
  String get whatIsThisSection => 'What is this?';

  @override
  String get whyItMattersSection => 'Why it matters';

  @override
  String get rssiLabel => 'RSSI';

  @override
  String get capturedLabel => 'Captured';

  @override
  String get heatmapPermissionsTitle => 'Location permission for the map';

  @override
  String get exportCsvLabel => 'Send as a table (CSV)';

  @override
  String get setDeviceType => 'Set device type';

  @override
  String get resetToAiLabel => 'Reset to AI label';

  @override
  String get gatewayCaps => 'Gateway';

  @override
  String get identifiedCaps => 'Identified';

  @override
  String get unknownMacRestricted => 'Unknown MAC (restricted)';

  @override
  String get scanPortsCaps => 'Check for open ports';

  @override
  String get noOpenPortsFound => 'I found no open ports';

  @override
  String get criticalCaps => 'Critical';

  @override
  String get wpsActiveCaps => 'WPS active';

  @override
  String get protectPdfTitle => 'Protect PDF with a password';

  @override
  String get pdfLockedHint =>
      'Optional. Locked file: .torcav-pdf — open it again from Reports.';

  @override
  String get pdfLockedLabel =>
      'Locked file: .torcav-pdf — open it again from Reports.';

  @override
  String get pdfPasswordHint => 'Password (leave empty for plain PDF)';

  @override
  String get pdfPasswordWarning =>
      'Heads up: this is lightweight obfuscation, not bank-grade encryption. It protects the file against casual leaks (cloud thumbnails, mailbox cache) but a determined attacker who has the file could still attempt to brute-force a weak password. Use a long, unique passphrase.';

  @override
  String get openLockedReport => 'Open a locked report';

  @override
  String get unlockDialogBody =>
      'Enter the password you used when locking this file.';

  @override
  String get unlockPasswordHint => 'Password';

  @override
  String get unlockFailed =>
      'Wrong password, or this file was not locked by Torcav.';

  @override
  String unlockedToast(String path) {
    return 'Report unlocked: $path';
  }

  @override
  String get understandEnable => 'I understand — enable';

  @override
  String get categorySignal => 'Signal';

  @override
  String get categoryChannel => 'Channel';

  @override
  String get categoryBufferbloat => 'Bufferbloat';

  @override
  String get categoryIsp => 'ISP throughput';

  @override
  String get categoryDns => 'DNS';

  @override
  String get categoryHealthy => 'Healthy';

  @override
  String get speedDoctorActionMoveCloser => 'Move closer to router';

  @override
  String get speedDoctorActionAddMesh => 'Add a mesh node';

  @override
  String get speedDoctorActionSwitchTo5Ghz => 'Switch to 5 GHz';

  @override
  String get speedDoctorActionChangeChannel => 'Change Wi-Fi channel';

  @override
  String get speedDoctorActionMoveTo5Ghz => 'Move to 5/6 GHz band';

  @override
  String get speedDoctorActionEnableQos => 'Enable router QoS';

  @override
  String get speedDoctorActionUpdateFirmware => 'Update router firmware';

  @override
  String get speedDoctorActionCallIsp => 'Contact your ISP';

  @override
  String get speedDoctorActionRunWiredTest => 'Re-test with cable';

  @override
  String get speedDoctorActionChangeDns => 'Change DNS provider';

  @override
  String get speedDoctorActionEnableDoh => 'Enable DoH / DoT';

  @override
  String get waitingForHistory => 'Waiting for history';

  @override
  String get noScanData => 'No scan data';

  @override
  String get mbps => 'Mbps';

  @override
  String get primaryCauseWeakSignalTitle => 'Weak signal';

  @override
  String get primaryCauseWeakSignalDesc =>
      'Your device is far from the router or has too many walls in the way. Move closer or add a mesh node in this area.';

  @override
  String get primaryCauseCrowdedChannelTitle => 'Crowded channel';

  @override
  String get primaryCauseCrowdedChannelDesc =>
      'Several neighbouring access points are sharing your channel. Switching to a less crowded channel — or to 5/6 GHz — should help.';

  @override
  String get primaryCauseBufferbloatTitle => 'Bufferbloat';

  @override
  String get primaryCauseBufferbloatDesc =>
      'Latency spikes when the link is busy. Enable QoS / SQM on your router to manage traffic spikes.';

  @override
  String get primaryCauseIspSlowTitle => 'Your line looks slow';

  @override
  String get primaryCauseIspSlowDesc =>
      'Your Wi-Fi link looks healthy but the download is low. The bottleneck is most likely the line or the provider.';

  @override
  String get primaryCauseSlowDnsTitle => 'Slow DNS';

  @override
  String get primaryCauseSlowDnsDesc =>
      'Names take too long to resolve. Switching DNS provider or enabling DoH/DoT typically removes the delay.';

  @override
  String get primaryCauseHealthyTitle => 'Network healthy';

  @override
  String get primaryCauseHealthyDesc =>
      'Nothing was found that slows your connection down.';

  @override
  String get diagStepReadingSignal => 'Reading signal';

  @override
  String get diagStepAnalysingChannels => 'Analysing channels';

  @override
  String get diagStepMeasuringSpeed => 'Measuring speed';

  @override
  String get diagStepBenchmarkingDns => 'Benchmarking DNS';

  @override
  String get hideDetails => 'Hide details';

  @override
  String get whatIsThisHowToFix => 'What is this? · How to fix';

  @override
  String get reviewing => 'Review';

  @override
  String get idle => 'Idle';

  @override
  String get coverage => 'Coverage';

  @override
  String get diagStepFinalizing => 'Finalising diagnosis';

  @override
  String get diagStopLabel => 'Stop';

  @override
  String get diagLastRunTitle => 'Last diagnosis';

  @override
  String get diagReportTitle => 'Torcav — diagnosis report';

  @override
  String get diagReportNetwork => 'Network';

  @override
  String get diagReportPrimaryCause => 'Primary cause';

  @override
  String get diagReportActions => 'Suggested steps';

  @override
  String get diagReportDns => 'DNS';

  @override
  String get diagReportDisclaimer =>
      'Note: measured on-device over Wi-Fi with the Torcav app. Readings vary with time of day and in-home conditions; for a persistent problem, the finding that repeats across several diagnoses is the meaningful one.';

  @override
  String get diagShareLabel => 'Share diagnosis';

  @override
  String timeAgoMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String timeAgoHours(int hours) {
    return '$hours h ago';
  }

  @override
  String timeAgoDays(int days) {
    return '$days d ago';
  }

  @override
  String diagRemainingSeconds(int seconds) {
    return '~${seconds}s left';
  }

  @override
  String get diagStepSkippedNoScan => 'skipped — no scan data';

  @override
  String diagFindingSignal(int rssi) {
    return '$rssi dBm';
  }

  @override
  String diagFindingChannel(int channel, int count) {
    return 'CH$channel · $count neighbours';
  }

  @override
  String diagFindingChannelAged(int channel, int count, int minutes) {
    return 'CH$channel · $count neighbours · $minutes min ago';
  }

  @override
  String diagFindingDns(String name, int ms) {
    return '$name · $ms ms';
  }

  @override
  String diagFindingLoadedLatency(int ms) {
    return '$ms ms under load';
  }

  @override
  String get heatmapPageTitle => 'Signal map';

  @override
  String get heatmapHistoryTooltip => 'Earlier walks';

  @override
  String get heatmapRestartSurvey => 'Walk again';

  @override
  String get heatmapRenameSurvey => 'Rename';

  @override
  String get heatmapShareHeatmap => 'Share heatmap';

  @override
  String get heatmapRenameDialogTitle => 'Rename';

  @override
  String get heatmapSave => 'Save';

  @override
  String get heatmapShareSubject => 'My Torcav signal map';

  @override
  String get heatmapShareText =>
      'I just mapped my home Wi-Fi with Torcav! Check out the dead zones. Find out why your internet is slow and download Torcav today: torcav.com';

  @override
  String get heatmapNoSurveyYetTitle =>
      'Walk your home and I\'ll show where it\'s weak';

  @override
  String get heatmapNoSurveyYetBody =>
      'Hold your phone and walk through the rooms. At the end you see the weak spots on a map and read what you can do.';

  @override
  String get heatmapStartSurvey => 'Start walking';

  @override
  String get heatmapSessionNameField => 'Name';

  @override
  String get heatmapSavedSurveysTitle => 'Earlier walks';

  @override
  String get heatmapNoSavedSurveys => 'No saved walks yet.';

  @override
  String get heatmapDeleteSurveyTooltip => 'Delete this walk';

  @override
  String get howToFixSection => 'How to fix';

  @override
  String get endSurveyDialogTitle => 'Leave the walk?';

  @override
  String get endSurveyDialogBody =>
      'If you leave, this walk is deleted. Tap “Finish” to keep it.';

  @override
  String get continueAction => 'Continue';

  @override
  String get autoSamplingDistance => 'Auto-sampling Distance';

  @override
  String get clearHistoryAction => 'Clear history';

  @override
  String get dataUsageWarningTitle => 'This uses mobile data';

  @override
  String latencyExcellentTitle(String ms) {
    return 'Latency: $ms ms — Excellent';
  }

  @override
  String latencyGoodTitle(String ms) {
    return 'Latency: $ms ms — Good';
  }

  @override
  String latencyAcceptableTitle(String ms) {
    return 'Latency: $ms ms — Acceptable';
  }

  @override
  String latencyHighTitle(String ms) {
    return 'Latency: $ms ms — High';
  }

  @override
  String get latencyExcellentBody =>
      'Near-instant response. Ideal for gaming, video calls, and real-time apps.';

  @override
  String get latencyGoodBody =>
      'Good for video calls and streaming. Most apps will feel responsive.';

  @override
  String get latencyAcceptableBody =>
      'Fine for browsing and streaming, but video calls may have slight delays.';

  @override
  String get latencyHighBody =>
      'Noticeable delay. Calls and games may feel sluggish. Try again closer to the router.';

  @override
  String jitterStableTitle(String ms) {
    return 'Jitter: $ms ms — Stable';
  }

  @override
  String jitterGoodTitle(String ms) {
    return 'Jitter: $ms ms — Good';
  }

  @override
  String jitterModerateTitle(String ms) {
    return 'Jitter: $ms ms — Moderate';
  }

  @override
  String jitterUnstableTitle(String ms) {
    return 'Jitter: $ms ms — Unstable';
  }

  @override
  String get jitterStableBody =>
      'Very consistent connection. Your packets arrive with minimal timing variation.';

  @override
  String get jitterGoodBody =>
      'Stable enough for calls and streaming. A little variation is normal.';

  @override
  String get jitterModerateBody =>
      'Some inconsistency detected. Voice calls may sound choppy during spikes.';

  @override
  String get jitterUnstableBody =>
      'High variation — audio and video calls will likely break up. This can be caused by interference or a congested channel.';

  @override
  String downloadFastTitle(String mbps) {
    return 'Download: $mbps Mbps — Fast';
  }

  @override
  String downloadGoodTitle(String mbps) {
    return 'Download: $mbps Mbps — Good';
  }

  @override
  String downloadModerateTitle(String mbps) {
    return 'Download: $mbps Mbps — Moderate';
  }

  @override
  String downloadSlowTitle(String mbps) {
    return 'Download: $mbps Mbps — Slow';
  }

  @override
  String downloadFastBody(int streams) {
    return 'Handles $streams+ simultaneous HD streams with ease. Great for large households.';
  }

  @override
  String downloadGoodBody(int streams) {
    return 'Supports $streams simultaneous HD streams. Good for most households.';
  }

  @override
  String get downloadModerateBody =>
      'Enough for browsing and one or two SD streams. Large downloads will be slow.';

  @override
  String get downloadSlowBody =>
      'Very limited. Measure again closer to the router; if it stays like this, let\'s find the cause.';

  @override
  String uploadFastTitle(String mbps) {
    return 'Upload: $mbps Mbps — Fast';
  }

  @override
  String uploadGoodTitle(String mbps) {
    return 'Upload: $mbps Mbps — Good';
  }

  @override
  String uploadLimitedTitle(String mbps) {
    return 'Upload: $mbps Mbps — Limited';
  }

  @override
  String uploadSlowTitle(String mbps) {
    return 'Upload: $mbps Mbps — Slow';
  }

  @override
  String get uploadFastBody =>
      'Excellent for video conferencing, cloud backups, and live streaming.';

  @override
  String get uploadGoodBody =>
      'Good for video calls and sharing files. Cloud uploads will be reasonable.';

  @override
  String get uploadLimitedBody =>
      'Enough for basic video calls. Large file uploads will take a while.';

  @override
  String get uploadSlowBody =>
      'Very slow upload. Live video and cloud sync will struggle.';

  @override
  String get packetLossPerfectTitle => 'No unanswered pings';

  @override
  String packetLossMinimalTitle(String pct) {
    return 'Unanswered pings: $pct% — few';
  }

  @override
  String packetLossHighTitle(String pct) {
    return 'Unanswered pings: $pct% — high';
  }

  @override
  String get packetLossPerfectBody =>
      'Every short request sent during the test was answered.';

  @override
  String get packetLossMinimalBody =>
      'Very minor loss. Likely unnoticeable for most activities.';

  @override
  String get packetLossHighBody =>
      'Some requests went unanswered. Calls and games may stutter.';

  @override
  String loadedLatencyExcellentTitle(String ms) {
    return 'Loaded Latency: $ms ms — Excellent';
  }

  @override
  String loadedLatencyGoodTitle(String ms) {
    return 'Loaded Latency: $ms ms — Good';
  }

  @override
  String loadedLatencyFairTitle(String ms) {
    return 'Loaded Latency: $ms ms — Fair';
  }

  @override
  String loadedLatencyPoorTitle(String ms) {
    return 'Loaded Latency: $ms ms — Poor';
  }

  @override
  String get loadedLatencyExcellentBody =>
      'Your network stays responsive even when downloading. Excellent router quality.';

  @override
  String get loadedLatencyGoodBody =>
      'Response time increases slightly under load, but stays very usable.';

  @override
  String get loadedLatencyFairBody =>
      'Noticeable delay when others are using the network. Gaming while downloading may suffer.';

  @override
  String get loadedLatencyPoorBody =>
      'High Bufferbloat. Connection becomes unresponsive during large downloads. Consider enabling QoS on your router.';

  @override
  String get bufferbloatGradeLabel => 'Bufferbloat grade';

  @override
  String get bufferbloatGradeA =>
      'Excellent bufferbloat control. Your router keeps latency low even under heavy load.';

  @override
  String get bufferbloatGradeB =>
      'Good bufferbloat. Minor latency increase under load — most users won\'t notice.';

  @override
  String get bufferbloatGradeC =>
      'Moderate bufferbloat. Gaming and video calls may lag when others are downloading.';

  @override
  String get bufferbloatGradeD =>
      'Poor bufferbloat. Connection becomes sluggish under load. Enable QoS on your router.';

  @override
  String get bufferbloatGradeE =>
      'Severe bufferbloat. Real-time apps will fail during concurrent downloads.';

  @override
  String get bufferbloatGradeF =>
      'Critical bufferbloat. Your router does not control queue depth. Upgrade firmware or hardware.';

  @override
  String get speedTestDisclaimer =>
      'Results reflect speed to Cloudflare\'s nearest server and are affected by Wi-Fi, device hardware, and PoP distance. They are not a direct measure of your ISP contract speed.';

  @override
  String get clearAllHistoryAction => 'Clear all history';

  @override
  String get deleteAllHistoryConfirm =>
      'Delete all speed test records? This cannot be undone.';

  @override
  String get deleteAllAction => 'Delete all';

  @override
  String whyIsThisLabel(String level) {
    return 'WHY IS THIS $level?';
  }

  @override
  String get noSpecificConcerns =>
      'No specific concerns logged for this device. The badge reflects an aggregate score.';

  @override
  String get whatToDoLabel => 'What to do';

  @override
  String get trustLevelSafe => 'Safe';

  @override
  String get trustLevelCaution => 'Caution';

  @override
  String get trustLevelRisky => 'Risky';

  @override
  String get wipeAllDialogTitle => 'Delete everything?';

  @override
  String get wipeAllDialogBody =>
      'Scans, speed tests and alerts are permanently deleted from this phone. This can\'t be undone.';

  @override
  String get wipeAllAction => 'Delete';

  @override
  String get allDataWiped => 'All local data wiped.';

  @override
  String get systemDefault => 'Same as phone';

  @override
  String portScanTimeoutMs(int ms) {
    return '$ms ms';
  }

  @override
  String get uploadLabel => 'Upload';

  @override
  String get downloadLabel => 'Download';

  @override
  String get speedTestSemanticsIdle => 'Start the speed test';

  @override
  String speedTestSemanticsRunning(String mbps) {
    return 'Speed test running, $mbps Mbps right now';
  }

  @override
  String speedTestSemanticsComplete(String dl, String ul) {
    return 'Speed test complete — $dl Mbps download, $ul Mbps upload.';
  }

  @override
  String get measurementLockNoWifi =>
      'Connect to Wi-Fi and allow location access.';

  @override
  String get wifiSecurityOpen => 'Open';

  @override
  String get newSessionPermLocation =>
      'Location: Android only says which Wi-Fi access point you are on with this permission.';

  @override
  String get reportsMacMaskDesc =>
      'Hides the last part of access-point addresses (XX:XX:XX) before sharing.';

  @override
  String get reportsShareSubject => 'Torcav scan report';

  @override
  String exportNoDataYet(String label) {
    return 'No data in \"$label\" yet.';
  }

  @override
  String get exportSubject => 'Torcav local data export';

  @override
  String exportFailedError(String error) {
    return 'Export failed: $error';
  }

  @override
  String secondsCount(int count) {
    return '${count}s';
  }

  @override
  String millisecondsCount(int count) {
    return '$count ms';
  }

  @override
  String get languageEnglish => 'English 🇺🇸';

  @override
  String get languageTurkish => 'Türkçe 🇹🇷';

  @override
  String get languageKurdish => 'Kurdî ☀️';

  @override
  String get languageGerman => 'Deutsch 🇩🇪';

  @override
  String get sdWeakSignalWhatIs =>
      'Signal strength (RSSI) measures how loudly your device hears the router. Below about −70 dBm, Wi-Fi has to drop to slower, more redundant encodings to stay reliable.';

  @override
  String get sdWeakSignalWhyItMatters =>
      'A weak signal forces the radio into low-rate modes. Even if your internet plan is fast, the Wi-Fi link itself becomes the ceiling — downloads stall, video calls drop, and pages take longer.';

  @override
  String get sdWeakSignalHowToFix1 =>
      'Move closer to the router, or to a spot with fewer walls in between.';

  @override
  String get sdWeakSignalHowToFix2 =>
      'If a room you use a lot is far away, put a mesh unit or Wi-Fi extender there.';

  @override
  String get sdWeakSignalHowToFix3 =>
      'Use the 5 GHz network near the router; farther away, 2.4 GHz gets through walls better.';

  @override
  String get sdWeakSignalHowToFix4 =>
      'Take the router out of the cabinet, from behind the TV, away from the microwave.';

  @override
  String sdWeakSignalEstimate(String gain) {
    return 'Estimated gain: up to +$gain Mbps download if you can pull the device closer to the router.';
  }

  @override
  String get sdCrowdedChannelWhatIs =>
      'Wi-Fi channels are shared spectrum. When several nearby access points transmit on the same channel, they have to take turns — air-time is split between all of them, including yours.';

  @override
  String get sdCrowdedChannelWhyItMatters =>
      'On a crowded channel your throughput drops even when no one in your home is using the network. The radio is healthy, but it has to wait for its turn to talk.';

  @override
  String get sdCrowdedChannelHowToFix1 =>
      'Open the Wi-Fi settings on your router\'s page and change the channel.';

  @override
  String get sdCrowdedChannelHowToFix2 =>
      'On 2.4 GHz pick only 1, 6 or 11; those don\'t overlap each other.';

  @override
  String get sdCrowdedChannelHowToFix3 =>
      'If your router has 5 GHz, connect your phone to it; there are many more free channels there.';

  @override
  String get sdCrowdedChannelHowToFix4 =>
      'Give 2.4 and 5 GHz different names so your devices don\'t drift back to the crowded one.';

  @override
  String sdCrowdedChannelEstimate(String gain) {
    return 'Estimated gain: up to +$gain Mbps download after switching to a quieter channel.';
  }

  @override
  String get sdBufferbloatWhatIs =>
      'Bufferbloat is the latency that builds up inside your router\'s send buffers when the link is fully loaded — typical packets have to queue behind a backlog of bulk traffic.';

  @override
  String get sdBufferbloatWhyItMatters =>
      'Your download speed can look great while a file is in flight, but voice calls jitter, video conferences freeze, and games lag — anything time-sensitive is held up behind the queue.';

  @override
  String get sdBufferbloatHowToFix1 =>
      'On your router\'s page, turn on QoS, SQM or \"smart queue\".';

  @override
  String get sdBufferbloatHowToFix2 =>
      'Update the router\'s software; newer versions can handle busy moments better.';

  @override
  String get sdBufferbloatHowToFix3 =>
      'If the router is old and has no such setting, a newer router is usually the lasting fix.';

  @override
  String get sdBufferbloatHowToFix4 =>
      'Cap upload on the router at about 90% of your plan, so big uploads don\'t clog the line.';

  @override
  String sdBufferbloatEstimate(String reduction) {
    return 'Estimated gain: about −$reduction ms loaded latency. Calls and gaming will feel responsive even during large downloads.';
  }

  @override
  String get sdIspSlowWhatIs =>
      'Your Wi-Fi looks healthy and could carry far more than is arriving. The bottleneck is most likely before the router, on the provider\'s side.';

  @override
  String get sdIspSlowWhyItMatters =>
      'No Wi-Fi or router setting closes this gap. If it\'s slow over a cable too, open a ticket with your provider or review your plan.';

  @override
  String get sdIspSlowHowToFix1 =>
      'Test again with the phone right next to the router — or with a cable if you have one — to rule out Wi-Fi.';

  @override
  String get sdIspSlowHowToFix2 =>
      'Measure at different times, evenings included. Slow only in the evening usually means a busy line.';

  @override
  String get sdIspSlowHowToFix3 =>
      'Collect a few results on different days: a single test is easy for a provider to wave away.';

  @override
  String get sdIspSlowHowToFix4 =>
      'If it stays well below your plan, send your provider the speed report.';

  @override
  String sdIspSlowEstimate(String phy, String download) {
    return 'Your Wi-Fi can carry about $phy Mbps; you\'re getting $download Mbps. The gap is most likely before the router.';
  }

  @override
  String get sdSlowDnsWhatIs =>
      'DNS turns names like example.com into the IP addresses your device actually connects to. Every page load fires off a handful of these lookups before any data flows.';

  @override
  String get sdSlowDnsWhyItMatters =>
      'Slow DNS does not lower your download speed — it adds a delay at the start of every connection. The web feels \"laggy\" even when speed tests look fine.';

  @override
  String get sdSlowDnsHowToFix1 => 'Switch this phone to a faster DNS.';

  @override
  String get sdSlowDnsHowToFix3 =>
      'To speed up the whole home, make the same change on the router: 1.1.1.1, 8.8.8.8 or 9.9.9.9.';

  @override
  String sdSlowDnsEstimate(int reduction) {
    return 'Estimated gain: about −$reduction ms per name lookup. Page loads usually feel 5–20% snappier because each page kicks off a dozen lookups.';
  }

  @override
  String get sdHealthyWhatIs =>
      'Five things are checked: signal strength, channel congestion, speed under load (bufferbloat), download throughput vs Wi-Fi capacity, and DNS resolution time.';

  @override
  String get sdHealthyWhyItMatters =>
      'None of those crossed an alert threshold this run. Your link is in good shape right now — re-run the test if you start noticing a problem to see whether anything shifted.';

  @override
  String sdMetricRssi(int rssi) {
    return 'RSSI: $rssi dBm';
  }

  @override
  String sdThresholdRssi(int healthy, int severe) {
    return 'Healthy ≥ $healthy dBm · Severe ≤ $severe dBm';
  }

  @override
  String sdMetricChannel(int channel, String score) {
    return 'Channel $channel · score $score/10';
  }

  @override
  String sdThresholdChannel(String healthy, String severe) {
    return 'Healthy ≥ $healthy · Severe ≤ $severe';
  }

  @override
  String sdMetricBufferbloat(String induced, String latency, String loaded) {
    return 'Loaded latency Δ: $induced ms ($latency → $loaded)';
  }

  @override
  String sdThresholdBufferbloat(String healthy, String severe) {
    return 'Healthy ≤ $healthy ms · Severe ≥ $severe ms';
  }

  @override
  String sdMetricIsp(String download, String phy) {
    return 'Download: $download Mbps · PHY: $phy Mbps';
  }

  @override
  String sdMetricIspNoPhy(String download) {
    return 'Download: $download Mbps';
  }

  @override
  String sdThresholdIsp(String healthy) {
    return 'Healthy ≥ $healthy Mbps when radio is uncongested';
  }

  @override
  String sdMetricDns(String name, int latency) {
    return 'Best resolver: $name · $latency ms';
  }

  @override
  String sdThresholdDns(int healthy, int severe) {
    return 'Healthy ≤ $healthy ms · Severe ≥ $severe ms';
  }

  @override
  String get networkContextHomeLabel => 'Home';

  @override
  String get networkContextPublicLabel => 'Public';

  @override
  String get networkContextGuestLabel => 'Guest';

  @override
  String get networkContextUnknownLabel => 'Unknown';

  @override
  String get noChangeLabel => 'no change';

  @override
  String get sinceLastScanLabel => 'since last scan';

  @override
  String get allClearLabel => 'all clear';

  @override
  String get tapToTestLabel => 'tap to test';

  @override
  String get notificationChannelSecurityCritical => 'Critical alerts';

  @override
  String get notificationChannelSecurityHigh => 'High priority';

  @override
  String get notificationChannelSecurityMedium => 'Medium priority';

  @override
  String get notificationChannelSecurityWarning => 'Warnings';

  @override
  String get notificationChannelSecurityLow => 'Low priority';

  @override
  String get notificationChannelSecurityInfo => 'Information';

  @override
  String get notificationChannelSecurityDescription =>
      'Security alert notifications';

  @override
  String wifiChannelQualityDroppedBody(
    int channel,
    String rating,
    int recommendedChannel,
    String recommendedRating,
  ) {
    return 'Channel $channel is now $rating/10. Channel $recommendedChannel is at $recommendedRating/10 — consider switching.';
  }

  @override
  String get stabilizerJitterSpikeTitle => 'Jitter spike detected';

  @override
  String get stabilizerFasterDnsTitle => 'Faster DNS available';

  @override
  String get stabilizerPacketLossTitle => 'Repeated packet loss';

  @override
  String stabilizerFasterDnsBody(String label) {
    return 'A faster DNS ($label) is available.';
  }

  @override
  String stabilizerPacketLossBody(String loss) {
    return '$loss% of measurements in the last minute went unanswered, and it keeps happening. If the Wi-Fi signal is weak, moving closer to the router or switching to mobile data usually helps.';
  }

  @override
  String get connCompareTitle => 'Wi-Fi or mobile data?';

  @override
  String get connCompareCellular => 'Mobile';

  @override
  String get connCompareNoWifi => 'Wi-Fi not connected';

  @override
  String get connCompareNoCell => 'No mobile signal info';

  @override
  String get connCompareCellPermission =>
      'Location permission is required to read the mobile signal';

  @override
  String get connCompareWifiStronger => 'Wi-Fi looks stronger right now';

  @override
  String get connCompareCellStronger => 'Mobile data looks stronger right now';

  @override
  String get connCompareBothWeak => 'Both connections look weak';

  @override
  String get connCompareEven => 'Connections look comparable';

  @override
  String stabilizerNativeJitterBody(String jitter, String threshold) {
    return 'Jitter is $jitter ms (threshold $threshold ms). Move closer to the router or pause large downloads.';
  }

  @override
  String get stabilizerDnsSwitchedTitle => 'DNS switched';

  @override
  String stabilizerDnsSwitchedBody(String dns, String delta) {
    return 'Now using $dns — it responded $delta ms faster.';
  }

  @override
  String get stabilizerAlertChannelName => 'Fast DNS and ping alerts';

  @override
  String get stabilizerAlertChannelDesc =>
      'Latency, jitter, packet-loss and DNS notices from Fast DNS.';

  @override
  String get stabilizerHudChannelDesc =>
      'Persistent notification while Fast DNS is on.';

  @override
  String get stabilizerHudMeasuring => 'Measuring…';

  @override
  String stabilizerHudBody(String dns) {
    return 'DNS $dns';
  }

  @override
  String get stabilizerActionStop => 'Stop';

  @override
  String get callHealthTitle => 'Pre-call health check';

  @override
  String get callHealthSubtitle =>
      'Evaluates ITU-T G.107 MOS score, latency, jitter and NAT traversal for VoIP & video calls.';

  @override
  String get callHealthRunTest => 'Test call health';

  @override
  String get callHealthTesting => 'Probing STUN & media path...';

  @override
  String get callHealthRatingExcellent => 'Excellent HD quality';

  @override
  String get callHealthRatingGood => 'Good call quality';

  @override
  String get callHealthRatingFair => 'Fair quality (occasional blur)';

  @override
  String get callHealthRatingPoor => 'Poor quality (stutter / jitter)';

  @override
  String get callHealthRatingBad => 'Unusable (frequent dropouts)';

  @override
  String get callHealthNatType => 'NAT traversal';

  @override
  String get callHealthNatOpen => 'Open internet (no NAT)';

  @override
  String get callHealthNatCone => 'Cone NAT (P2P friendly)';

  @override
  String get callHealthNatSymmetric => 'Symmetric NAT (relay required)';

  @override
  String get callHealthNatBlocked => 'UDP blocked (firewall drop)';

  @override
  String get bgBatteryHint =>
      'If alerts arrive late: open Battery on the next page and lift the restriction.';

  @override
  String get bgBatteryOpen => 'Open settings';

  @override
  String get backgroundMonitoringNotifWarning =>
      'Notifications are disabled — background monitoring will run, but alerts won\'t be visible. Enable notifications in system settings.';

  @override
  String get monitorChannelName => 'Network watch alerts';

  @override
  String get monitorChannelDesc =>
      'Alerts from the periodic background Wi-Fi check.';

  @override
  String get monitorBssidChangedTitle => 'Unfamiliar access point';

  @override
  String get monitorBssidChangedBody =>
      'Your device joined an access point it has not seen on this network before. If you did not add a router or mesh node, check it in Torcav.';

  @override
  String get monitorEnvironmentChangedTitle => 'Wi-Fi environment changed';

  @override
  String monitorEnvironmentChangedBody(String from, String to) {
    return 'Nearby networks moved from $from to $to. Open Torcav to review.';
  }

  @override
  String get lanDiscoveryTitle => 'LAN devices discovered';

  @override
  String get lanDiscoveryRecommendation =>
      'Ensure you recognize all devices on your local network.';

  @override
  String get gatewayPortsExposedTitle => 'Gateway ports exposed';

  @override
  String get gatewayPortsExposedRecommendation =>
      'Disable unnecessary services on the gateway router and ensure strong passwords.';

  @override
  String get openServiceDetectedTitle => 'Open service detected';

  @override
  String get openServiceDetectedRecommendation =>
      'Ensure this service is intended to be accessible.';

  @override
  String lanDeviceDiscoveredTitle(String name) {
    return 'LAN Device: $name';
  }

  @override
  String get lanDeviceDiscoveredRecommendation =>
      'Verify this device is yours. Malicious devices often hide in the LAN.';

  @override
  String get rule_arp_spoofing_title => 'ARP spoofing detected';

  @override
  String get rule_arp_spoofing_desc =>
      'Multiple MAC addresses are claiming the same IP address. An attacker may be intercepting your traffic.';

  @override
  String get rule_arp_spoofing_rec =>
      'Switch to a different network or use a VPN immediately.';

  @override
  String get rule_dns_hijacking_title => 'DNS hijacking detected';

  @override
  String get rule_dns_hijacking_desc =>
      'Your DNS queries are being redirected to an unexpected server. This allows an attacker to control which websites you visit.';

  @override
  String get rule_dns_hijacking_rec =>
      'Switch to a VPN immediately. Your DNS queries are being tampered with.';

  @override
  String get rule_dns_check_unavailable_title => 'DNS check could not run';

  @override
  String get rule_dns_check_unavailable_desc =>
      'The DNS integrity probe could not complete, so this network was not checked for DNS hijacking. This is not a finding about your network — it means we could not look.';

  @override
  String get rule_dns_check_unavailable_rec =>
      'Re-run the scan once your connection is stable.';

  @override
  String channelWithRating(int channel, String rating) {
    return 'channel $channel ($rating/10)';
  }

  @override
  String lanDiscoveryEvidence(String devices) {
    return 'Discovered: $devices';
  }

  @override
  String gatewayPortsExposedEvidence(String ports) {
    return 'Open Ports: $ports';
  }

  @override
  String openServiceDetectedEvidence(String ip, int port, String service) {
    return 'Target: $ip, Port: $port, Service: $service';
  }

  @override
  String lanDeviceDiscoveredEvidence(String ip, String mac, String vendor) {
    return 'IP: $ip, MAC: $mac, Vendor: $vendor';
  }

  @override
  String evidenceNoEncryption(String network) {
    return 'The access point advertises no encryption for $network.';
  }

  @override
  String lanDiscoveryDesc(int count) {
    return 'Active scanning identified $count devices on this network.';
  }

  @override
  String gatewayPortsExposedDesc(String ip) {
    return 'Host $ip has open ports that may be vulnerable.';
  }

  @override
  String openServiceDetectedDesc(String ip, String service, int port) {
    return 'Host $ip is running $service on port $port.';
  }

  @override
  String get genericErrorMessage => 'An error occurred.';

  @override
  String get networkErrorMessage =>
      'Network error — please check your connection.';

  @override
  String get permissionDeniedMessage => 'Permission denied.';

  @override
  String get storageErrorMessage => 'Storage error.';

  @override
  String get securityErrorMessage => 'Security check failed.';

  @override
  String get hardenRouterTaskTitle => 'Harden router';

  @override
  String get hardenRouterTaskDesc =>
      'Secure your router against common vulnerabilities.';

  @override
  String get enableWpa3TaskTitle => 'Enable WPA3';

  @override
  String get enableWpa3TaskDesc => 'Upgrade to WPA3 for stronger encryption.';

  @override
  String get disableWpsTaskTitle => 'Disable WPS';

  @override
  String get disableWpsTaskDesc =>
      'Disable WPS to prevent brute-force PIN attacks.';

  @override
  String get changeDefaultPasswordsTaskTitle => 'Change default passwords';

  @override
  String get changeDefaultPasswordsTaskDesc =>
      'Change default admin credentials.';

  @override
  String get runSpeedTestTaskTitle => 'Run speed test';

  @override
  String get runSpeedTestTaskDesc =>
      'Check if you are getting the speed you pay for.';

  @override
  String get optimizeChannelTaskTitle => 'Optimize WiFi channel';

  @override
  String get optimizeChannelTaskDesc =>
      'Switch to a less congested WiFi channel.';

  @override
  String get lanViewListLabel => 'List';

  @override
  String get lanViewMapLabel => 'Map';

  @override
  String get speedHubTitle => 'Speed';

  @override
  String get breachMonitorTitle => 'Breach monitor';

  @override
  String get breachMonitorSubtitle => 'Check if a password has leaked';

  @override
  String get breachInputLabel => 'Password to check';

  @override
  String get breachCheckButton => 'Check password';

  @override
  String get breachCheckingButton => 'Checking...';

  @override
  String get breachResultSafeTitle => 'Not found';

  @override
  String get breachResultCompromisedTitle => 'Compromised';

  @override
  String get breachResultSafe =>
      'This password was not found in any known data breach. That does not guarantee it is strong — choose long, unique passwords.';

  @override
  String breachResultCompromised(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'This password appears in $countString known breach records. Stop using it everywhere and change it immediately.';
  }

  @override
  String get breachAdvice =>
      'Replace it with a unique password and enable two-factor authentication on affected accounts.';

  @override
  String get breachError =>
      'Breach check failed. Check your connection and try again.';

  @override
  String get breachPrivacyNote =>
      'Only a 5-character hash prefix is sent. Your password never leaves this device.';

  @override
  String get breachWhatTitle => 'What is this?';

  @override
  String get breachWhatBody =>
      'Over the years countless websites have been hacked, and billions of passwords were stolen and leaked online. Attackers reuse these ready-made lists to break into accounts. This tool tells you whether a password you use appears in those leak lists. If it does, that password is no longer safe and should be changed.';

  @override
  String get breachHowTitle => 'How does it work?';

  @override
  String get breachStep1 =>
      'The password you enter is turned into an irreversible fingerprint (a SHA-1 hash) on this device.';

  @override
  String get breachStep2 =>
      'Only the first 5 characters of that fingerprint are sent to the Have I Been Pwned service. It returns thousands of possible fingerprints starting with those 5 characters.';

  @override
  String get breachStep3 =>
      'Which fingerprint belongs to your password is matched entirely on this device. The service can never learn which password you asked about.';

  @override
  String get breachSafetyTitle => 'Why it is safe to type your password';

  @override
  String get breachSafety1 =>
      'The password itself never leaves your device — only a 5-character fingerprint prefix is sent over the internet.';

  @override
  String get breachSafety2 =>
      'That 5-character prefix is shared by thousands of different passwords, so it reveals neither your identity nor your password (k-anonymity).';

  @override
  String get breachSafety3 =>
      'The password is never saved or logged, and it is wiped from the screen the moment the check finishes.';

  @override
  String get breachTransparencyLabel => 'The only thing sent online';

  @override
  String get breachTransparencyEmpty =>
      'Type a password and the 5 characters that will be sent appear here live.';

  @override
  String get breachTransparencyHint =>
      'These 5 characters are only the start of your password\'s fingerprint — the password cannot be reconstructed from them.';

  @override
  String get dnsInfoDohTitle => 'DNS over HTTPS (DoH)';

  @override
  String get dnsInfoDohDesc =>
      'DoH encrypts DNS lookups inside ordinary HTTPS traffic. \"Reachable\" only means this network lets DoH through, not that your phone uses it. To encrypt your phone\'s lookups, turn on Private DNS in Android settings.';

  @override
  String get dnsInfoDotTitle => 'DNS over TLS (DoT)';

  @override
  String get dnsInfoDotDesc =>
      'DoT also encrypts your DNS queries, but over a separate encrypted channel on port 853. The goal is the same: keeping DNS lookups private. Some networks block port 853 — then you see \'Blocked\' and your device may fall back to unencrypted DNS.';

  @override
  String get dashSsidHidden => 'Network name hidden';

  @override
  String get dashConnDetailCopyHint => 'Tap a value to copy it';

  @override
  String dashValueCopied(String label) {
    return '$label copied';
  }

  @override
  String get planSpeedEnterCta => 'Enter my plan\'s speed';

  @override
  String get planSpeedSheetHint =>
      'The download speed of your internet plan. It\'s on your bill or in your provider\'s app.';

  @override
  String get planSpeedPlanLabel => 'Plan';

  @override
  String get planSpeedMeasuredLabel => 'Average';

  @override
  String planSpeedPercentOfPlan(int percent) {
    return '$percent% of your plan';
  }

  @override
  String get ispEvidenceTitle => 'Torcav — internet speed evidence';

  @override
  String get ispEvidenceGeneratedAt => 'Generated';

  @override
  String get ispEvidenceBest => 'Best measurement';

  @override
  String get ispEvidenceSamples => 'Measurements';

  @override
  String get ispEvidenceDisclaimer =>
      'Note: these measurements were taken on this phone with Torcav over the home Wi-Fi. Single results vary with the time of day and Wi-Fi conditions indoors. This report records the measured speed; it does not guarantee any legal outcome.';

  @override
  String get scheduledSpeedTestLabel => 'Measure speed twice a day';

  @override
  String get scheduledSpeedTestDesc =>
      'Only on Wi-Fi, at most 100 MB per test. Never uses mobile data.';

  @override
  String get reviewLanDevicesTaskTitle => 'Review devices on your network';

  @override
  String get reviewLanDevicesTaskDesc =>
      'Open the LAN list and confirm you recognise every device and every exposed service.';

  @override
  String get reviewTrustedNetworkTaskTitle => 'Re-check this trusted network';

  @override
  String get reviewTrustedNetworkTaskDesc =>
      'Its fingerprint changed since you trusted it. Confirm it is still the network you think it is.';

  @override
  String get leaveNetworkTaskTitle => 'Leave this network';

  @override
  String get leaveNetworkTaskDesc =>
      'Traffic here may be intercepted. No router setting fixes this — disconnect and use mobile data or a network you trust.';

  @override
  String get showPasswordTooltip => 'Show password';

  @override
  String get hidePasswordTooltip => 'Hide password';

  @override
  String get placementNoSurvey => 'Nothing was measured on this walk';

  @override
  String get placementGoodCoverage => 'It reaches everywhere you walked';

  @override
  String get placementGoodCoverageDetail => 'No need to move your router.';

  @override
  String get placementRelocate => 'Move your router closer to the weak spot';

  @override
  String get placementRelocateDetail =>
      'The weak spots are together. Move the router about halfway towards them, away from the TV, microwave and fridge.';

  @override
  String get placementAddMesh => 'Moving the router is not enough';

  @override
  String get placementAddMeshDetail =>
      'The weak spots are spread out. Put a mesh unit between the router and the weak area.';

  @override
  String placementDeadZoneCount(int dead, int total) {
    return '$dead of $total measured spots were weak';
  }

  @override
  String get healthReportTitle => 'Home network health';

  @override
  String get healthDialWifi => 'Wi-Fi';

  @override
  String get healthDialSecurity => 'Security';

  @override
  String get healthDialInternet => 'Internet';

  @override
  String get healthDialLan => 'Devices on the network';

  @override
  String get healthHeadlineGreat => 'Your home network is in good shape.';

  @override
  String healthHeadlineFocus(String dial) {
    return '$dial is the area to focus on.';
  }

  @override
  String healthHeadlineAttention(String dial) {
    return 'Look at this first: $dial.';
  }

  @override
  String get healthActionMonthlyRecheck =>
      'Re-run this report monthly so you notice if anything drifts.';

  @override
  String get healthActionWifi =>
      'Move the router higher and away from large metal objects, or add a mesh node where the signal drops.';

  @override
  String get healthActionSecurity =>
      'Tap Security on the Status screen; I\'ll walk you through what to do.';

  @override
  String get healthActionInternet =>
      'Tap refresh on the Status screen and I\'ll find what slows it down.';

  @override
  String healthActionLanRisky(String ip, String vendor) {
    return 'The device at $ip ($vendor) looks risky. Tap it in the Devices tab to see why.';
  }

  @override
  String get healthActionLanCaution =>
      'A few devices have an open port. The Devices tab shows which ones.';

  @override
  String get healthActionShare =>
      'If someone else runs the network, send them this summary.';

  @override
  String get healthReportShare => 'Send the summary';

  @override
  String get healthReportEmpty =>
      'Run a Wi-Fi scan first — the health report is built from what the other tools have measured.';

  @override
  String a11ySignalTrend(int quality, int count, int rssi) {
    return '$quality percent quality, $count recent samples, latest $rssi dBm';
  }

  @override
  String get a11ySignalTrendUnknown => 'no signal reading yet';

  @override
  String a11yScoreTrend(int score, int count) {
    return 'latest $score out of 100, $count points recorded';
  }

  @override
  String get a11yScoreTrendEmpty => 'no history yet';

  @override
  String a11yChannelBars(int count, int channel, String rating) {
    return '$count channels rated, best is channel $channel at $rating out of 10';
  }

  @override
  String get a11yChannelBarsEmpty => 'no channel ratings yet';

  @override
  String a11yThreatEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recent security events',
      one: '1 recent security event',
      zero: 'no recent security events',
    );
    return '$_temp0';
  }

  @override
  String a11ySpeedSnapshot(String down, String up) {
    return 'download $down megabits, upload $up megabits';
  }

  @override
  String get a11ySpeedSnapshotEmpty => 'no speed test yet';

  @override
  String a11ySpectrumChart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count networks in this band',
      one: '1 network in this band',
      zero: 'no networks visible in this band',
    );
    return '$_temp0, plotted by channel and width';
  }

  @override
  String a11yHourlyChart(int count, int channels) {
    return 'Channel quality by hour: $count samples across $channels channels';
  }

  @override
  String get a11yHourlyChartEmpty => 'no hourly history yet';

  @override
  String a11yChannelHistoryChart(int count, int channels) {
    return 'Channel quality history: $count samples across $channels channels';
  }

  @override
  String a11yCoverageMap(int count, int weak) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count measurements',
      one: '1 measurement',
      zero: 'no measurements yet',
    );
    return 'Coverage map: $_temp0, $weak of them weak';
  }

  @override
  String get failureGeneric => 'Something went wrong. Try again.';

  @override
  String get failureHostnameNotFound =>
      'No hostname is published for this device.';

  @override
  String get failureOsUnknown =>
      'The operating system could not be identified from the open ports.';

  @override
  String get failureNetworkNotFound => 'That network is no longer in range.';

  @override
  String get failureLocationPermission =>
      'Wi-Fi scanning needs location permission on Android. Grant it in system settings and try again.';

  @override
  String get failureScanUnavailable =>
      'Scan results could not be read. Check that Location is turned on in system settings.';

  @override
  String get failureNoNetworksFound =>
      'No Wi-Fi networks found. Check that Wi-Fi and Location are both on.';

  @override
  String get failureScanConsentRequired =>
      'Scanning your network needs your acknowledgement first.';

  @override
  String get failureScanTargetTooLarge =>
      'That range is too large to scan. Keep it to a /24 subnet or smaller.';

  @override
  String get failureDeepScanBlocked =>
      'Deep scanning is off while Strict Safety Mode is on.';

  @override
  String get failureScanTargetNotLocal =>
      'This device is outside your local network, so Torcav will not scan it.';

  @override
  String get dataCatWifiScanHistory => 'Wi-Fi scan history';

  @override
  String get dataCatSpeedTests => 'Speed test results';

  @override
  String get dataCatDiagnoses => 'Diagnosis history';

  @override
  String get categoryDiagnosisHistory => 'Diagnosis history';

  @override
  String get dataCatSecurityEvents => 'Security events';

  @override
  String get dataCatKnownNetworks => 'Known and trusted networks';

  @override
  String get dataCatChannelRatings => 'Channel ratings history';

  @override
  String get dataCatHeatmapSessions => 'Heatmap sessions';

  @override
  String get dataCatLanScan => 'LAN scan (latest)';

  @override
  String get dataCatDeviceLabels => 'Device label overrides';

  @override
  String get dataCatPinnedNetworks => 'Pinned networks';

  @override
  String get dataCatScoreHistory => 'Security score history';

  @override
  String get dataCatNetworkContexts => 'Network context overrides';

  @override
  String get dataCatRouterHardening => 'Router hardening progress';

  @override
  String get risksBullet7 =>
      'If Private DNS (strict mode) is on, Fast DNS does not start: Android cannot run the two together and no app could look up addresses. If Private DNS is turned on while it runs, Fast DNS stops itself.';

  @override
  String get callHealthAdviceSymmetricNat =>
      'Your network (router or provider) uses symmetric NAT, so calls may be relayed. If calls give trouble, try them over mobile data.';

  @override
  String get callHealthAdviceJitter =>
      'Jitter or unanswered requests limit call quality. On Wi-Fi, move closer to the router and prefer 5 GHz; pause large downloads during the call.';

  @override
  String get storageEphemeralNotice =>
      'Secure storage could not be opened, so settings changed now will not be saved. Your earlier data is untouched; restarting the phone usually fixes this.';

  @override
  String get deviceNicknameAdd => 'Name this device';

  @override
  String get deviceNicknameEdit => 'Rename';

  @override
  String get deviceNicknameDialogTitle => 'Device name';

  @override
  String get deviceNicknameHint => 'e.g. Ayşe\'s tablet';

  @override
  String get deviceNicknameClear => 'Remove name';

  @override
  String get wifiShareTitle => 'Share Wi-Fi';

  @override
  String get wifiShareIntro =>
      'Create a QR code for your network. Guests point their phone camera at it and join with one tap.';

  @override
  String get wifiShareSsidLabel => 'Network name (SSID)';

  @override
  String get wifiShareSecurityLabel => 'Security';

  @override
  String get wifiShareSecurityWpa => 'WPA / WPA2 / WPA3';

  @override
  String get wifiShareSecurityWep => 'WEP (outdated)';

  @override
  String get wifiShareSecurityOpen => 'Open (no password)';

  @override
  String get wifiSharePasswordLabel => 'Wi-Fi password';

  @override
  String get wifiShareTogglePassword => 'Show or hide password';

  @override
  String get wifiShareHiddenLabel => 'Hidden network';

  @override
  String get wifiShareMissingSsid =>
      'Enter the network name to create the code.';

  @override
  String get wifiSharePasswordShort =>
      'Wi-Fi passwords are at least 8 characters.';

  @override
  String get wifiSharePasswordLong =>
      'Wi-Fi passwords are at most 64 characters.';

  @override
  String get wifiShareScanHint =>
      'Open the camera on the guest\'s phone and point it at the code.';

  @override
  String get wifiShareButton => 'Share code';

  @override
  String wifiShareMessage(String ssid) {
    return 'Scan to join \"$ssid\"';
  }

  @override
  String get wifiSharePrivacyNote =>
      'The password is never saved or sent anywhere by Torcav. Note that anyone with the code or its image can join your network.';

  @override
  String get statusLevelGood => 'Good';

  @override
  String get statusLevelAttention => 'Attention';

  @override
  String get statusLevelProblem => 'Problem';

  @override
  String get statusLevelUnknown => 'Unknown';

  @override
  String get statusTitleHealthy => 'Your connection is good';

  @override
  String get statusTitleDisconnected => 'You\'re not on Wi-Fi';

  @override
  String get statusBodyDisconnected =>
      'Connect to a Wi-Fi network and its status shows up here.';

  @override
  String get statusTitleWeakSignal => 'Your Wi-Fi signal is weak';

  @override
  String get statusTitleCrowdedChannel => 'Your router\'s channel is crowded';

  @override
  String get statusTitleBufferbloat => 'Your connection lags when it\'s busy';

  @override
  String get statusTitleIspSlow => 'Your line is slow';

  @override
  String get statusTitleSlowDns => 'Pages are slow to start loading';

  @override
  String get statusCauseHealthy =>
      'Your signal and connection look fine right now.';

  @override
  String get statusCauseWeakSignal =>
      'Your phone is far from the router, or there are too many walls in between.';

  @override
  String get statusCauseCrowdedChannel =>
      'Nearby networks share your channel, and that slows you down.';

  @override
  String get statusCauseBufferbloat =>
      'While something downloads, calls and games lag.';

  @override
  String get statusCauseIspSlow =>
      'Your Wi-Fi is healthy; the slowdown looks to be on your provider\'s side.';

  @override
  String get statusCauseSlowDns =>
      'Looking up web addresses (DNS) takes too long.';

  @override
  String get statusSpeedTestCta => 'Run a speed test';

  @override
  String statusOtherIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count more minor issues',
      one: '+1 more minor issue',
    );
    return '$_temp0';
  }

  @override
  String get statusHideOtherIssues => 'Hide minor issues';

  @override
  String get statusRevealSsid => 'Allow to see the network name';

  @override
  String get tileSpeed => 'Speed';

  @override
  String get tileSecurity => 'Security';

  @override
  String get signalStrong => 'Strong';

  @override
  String get signalFair => 'Fair';

  @override
  String get signalWeak => 'Weak';

  @override
  String get signalCaptionFair => 'May slow down at times';

  @override
  String get signalCaptionWeak => 'Speed may drop';

  @override
  String get speedNotMeasured => 'Not measured';

  @override
  String securityCaptionAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alerts',
      one: '1 alert',
    );
    return '$_temp0';
  }

  @override
  String get securityCaptionModerate => 'Could be stronger';

  @override
  String get securityCaptionAtRisk => 'Weak protection';

  @override
  String get connCompareBasis =>
      'Compared by signal strength, not by a speed test.';

  @override
  String get fixGuideTitleWeakSignal => 'Strengthen the signal';

  @override
  String get fixGuideTitleCrowdedChannel => 'Change the channel';

  @override
  String get fixGuideTitleBufferbloat => 'Cut lag under load';

  @override
  String get fixGuideTitleIspSlow => 'Raise it with your provider';

  @override
  String get fixGuideTitleSlowDns => 'Speed up DNS';

  @override
  String get fixOpenRouterPage => 'Open the router page';

  @override
  String fixRecommendedChannel(int channel) {
    return 'Recommended channel: $channel';
  }

  @override
  String get fixOpenDnsOptimizer => 'Change DNS on this phone';

  @override
  String get fixOpenPlanReport => 'See the report';

  @override
  String get fixOpenHeatmap => 'Find weak rooms on a map';

  @override
  String get fixOpenHardening => 'Router settings wizard';

  @override
  String get fixOpenExpertTool => 'Expert: open the detailed tool';

  @override
  String get fixHandsOffNote =>
      'Torcav never touches your router; you make the change. Your router password never enters the app — the page opens in your own browser.';

  @override
  String get fixRecheckCta => 'Done — measure again';

  @override
  String get fixRecheckRunning => 'Measuring again…';

  @override
  String get fixRecheckRunningBody =>
      'Running the same checks to see whether the change helped.';

  @override
  String get fixRecheckFailed => 'The measurement couldn\'t finish.';

  @override
  String get fixResultFixed => 'Fixed';

  @override
  String get fixResultFixedBody =>
      'This issue no longer shows up in the measurements.';

  @override
  String get fixResultImproved => 'A bit better';

  @override
  String get fixResultImprovedBody =>
      'It\'s smaller, but not gone. Try the remaining steps too.';

  @override
  String get fixResultUnchanged => 'No change yet';

  @override
  String get fixResultUnchangedBody =>
      'The measurements haven\'t changed. Make sure the setting was saved, or try the next step.';

  @override
  String fixNextCause(String cause) {
    return 'Next thing to look at: $cause';
  }

  @override
  String get fixBefore => 'Before';

  @override
  String get fixAfter => 'Now';

  @override
  String get fixBackToStatus => 'Back to status';

  @override
  String get fixTryAgain => 'Measure again';

  @override
  String get toolsNearbyNetworks => 'Nearby networks';

  @override
  String get settingsPlanSpeed => 'My plan\'s speed';

  @override
  String get settingsPlanSpeedNotSet => 'Not set';

  @override
  String get settingsAdvanced => 'Advanced';

  @override
  String get onboardingIntroTitle =>
      'We\'ll tell you why your internet is slow.';

  @override
  String get onboardingIntroBody =>
      'No technical knowledge needed. Torcav checks, finds the cause and shows you what to do.';

  @override
  String get onboardingPromisePlain => 'Says what\'s wrong in plain words';

  @override
  String get onboardingPromiseSteps => 'Shows step by step how to fix it';

  @override
  String get onboardingPromisePrivate =>
      'Your data stays on this phone; no account needed';

  @override
  String get onboardingLocationWhyTitle =>
      'Seeing your network\'s name needs one permission';

  @override
  String get onboardingLocationWhyBody =>
      'Android shows Wi-Fi network names to apps only with the location permission.';

  @override
  String get onboardingLocationPromise =>
      'Torcav doesn\'t read or store your location; the permission is only for seeing network names.';

  @override
  String get onboardingPlanTitle => 'How fast is your internet plan?';

  @override
  String get onboardingPlanBody =>
      'It\'s on your bill or in your provider\'s app. We use it to tell you whether you get what you pay for.';

  @override
  String get onboardingPlanField => 'Plan speed';

  @override
  String get onboardingPlanSkip => 'I don\'t know — I\'ll add it later';

  @override
  String get onboardingAgreeTitle => 'One last step';

  @override
  String get onboardingStart => 'Start';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get statusTitleMobile => 'You\'re on mobile data';

  @override
  String statusBodyMobile(String network) {
    return 'Your internet comes through $network. Connect to Wi-Fi to see your home network here.';
  }

  @override
  String get statusMobileNetworkFallback => 'the mobile network';

  @override
  String statusUpdatedAgo(String ago) {
    return 'Updated $ago';
  }

  @override
  String get bgWatchTitle => 'While the app was closed';

  @override
  String bgWatchOutages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count internet outages',
      one: '1 internet outage',
    );
    return '$_temp0';
  }

  @override
  String bgWatchDnsFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DNS failures',
      one: '1 DNS failure',
    );
    return '$_temp0';
  }

  @override
  String bgWatchWeakSignal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weak signal $count times',
      one: 'weak signal once',
    );
    return '$_temp0';
  }

  @override
  String bgWatchAccessPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unfamiliar access points',
      one: '1 unfamiliar access point',
    );
    return '$_temp0';
  }

  @override
  String get bgWatchSheetTitle => 'Background check — last 24 hours';

  @override
  String get bgWatchCheckNote =>
      'Checks run when Android allows (about every 30 min); times are check times, not exact start times.';

  @override
  String get bgFindingInternetDown => 'Wi-Fi was connected but had no internet';

  @override
  String bgFindingInternetRestored(String since) {
    return 'Internet back (problem first seen at the $since check)';
  }

  @override
  String get bgFindingDnsFailure => 'The modem\'s DNS did not answer';

  @override
  String bgFindingDnsRestored(String since) {
    return 'DNS answering again (problem first seen at the $since check)';
  }

  @override
  String bgFindingWeakSignal(int rssi) {
    return 'Wi-Fi signal got weak ($rssi dBm)';
  }

  @override
  String get bgFindingUnfamiliarAp =>
      'The phone joined an access point not seen on this network before';

  @override
  String bgFindingEnvShift(int from, int to) {
    return 'Nearby networks went from $from to $to';
  }

  @override
  String get monitorNoInternetTitle => 'Wi-Fi has no internet';

  @override
  String get monitorNoInternetBody =>
      'Your phone is on Wi-Fi but cannot reach the internet. Restarting the modem usually helps; details are in Torcav.';

  @override
  String get monitorDnsFailureTitle => 'Your modem\'s DNS is not answering';

  @override
  String get monitorDnsFailureBody =>
      'The internet is reachable, but site names cannot be looked up. Open Torcav for the steps to fix it.';

  @override
  String bgLastCheck(String ago) {
    return 'Last check: $ago';
  }

  @override
  String get bgNeverRan => 'No check has run yet';

  @override
  String get bgStartFailed => 'Background monitoring could not be started.';

  @override
  String get apWatchTitle => 'Access-point watch';

  @override
  String get apWatchOn =>
      'On — tells you if an unfamiliar access point joins your network.';

  @override
  String get apWatchOff =>
      'Needs location set to “Allow all the time”; without it Android hides access points from background checks.';

  @override
  String get apWatchGrant => 'Allow';

  @override
  String get apWatchDisclosureTitle => 'Location in the background';

  @override
  String get apWatchDisclosureDesc =>
      'Android only reveals which Wi-Fi access point you\'re on in the background if location is allowed all the time. Torcav uses it only to notice an unfamiliar access point; your location is not recorded and never leaves the device.';

  @override
  String get apWatchSettingsHint =>
      'Choose “Allow all the time” on the next screen.';

  @override
  String get signalGraphScanNote =>
      'Other networks can only be read by a Wi-Fi scan, which Android allows 4 times per 2 minutes; the chart moves at that pace.';

  @override
  String sdMetricIspPlan(String download, String pct, String plan) {
    return '$download Mbps — $pct% of your $plan Mbps plan';
  }

  @override
  String sdThresholdIspPlan(String healthy) {
    return 'Healthy ≥ $healthy% of the plan';
  }

  @override
  String sdMetricWifiLink(String link, String plan) {
    return 'Wi-Fi link rate: $link Mbps · plan: $plan Mbps';
  }

  @override
  String sdThresholdWifiLink(String needed) {
    return 'This plan needs a link rate of ≥ $needed Mbps';
  }

  @override
  String get primaryCauseWifiLinkLimitedTitle => 'Wi-Fi link limits the speed';

  @override
  String get primaryCauseWifiLinkLimitedDesc =>
      'Your phone\'s Wi-Fi connection to the router is too slow to carry your plan. The line may be fine — the bottleneck is the Wi-Fi link.';

  @override
  String get statusTitleWifiLinkLimited =>
      'Your Wi-Fi is slower than your plan';

  @override
  String get statusCauseWifiLinkLimited =>
      'The line seems fine; your phone\'s Wi-Fi link can\'t carry the full speed.';

  @override
  String get fixGuideTitleWifiLinkLimited => 'Speed up the Wi-Fi link';

  @override
  String get categoryWifiLink => 'Wi-Fi link';

  @override
  String get sdWifiLinkLimitedWhatIs =>
      'The link rate is the speed your phone and router agreed on over the air. Real downloads reach only about 60% of it, so a 72 Mbps link tops out near 45 Mbps.';

  @override
  String get sdWifiLinkLimitedWhyItMatters =>
      'If the link rate is below what your plan needs, the provider is not the bottleneck — a complaint would rightly be answered with \"your line is fine\".';

  @override
  String get sdWifiLinkLimitedHowToFix1 =>
      'If your router has a 5 GHz network (often the same name with \"5G\"), connect to it — it is usually several times faster.';

  @override
  String get sdWifiLinkLimitedHowToFix2 =>
      'Test again standing next to the router; if the speed jumps, distance or walls are the limit.';

  @override
  String get sdWifiLinkLimitedHowToFix3 =>
      'Older phones and 2.4 GHz-only devices cannot reach high plan speeds over Wi-Fi; a cable or a newer device may be needed.';

  @override
  String get sdWifiLinkLimitedHowToFix4 =>
      'Only if it stays slow next to the router on 5 GHz, raise it with your provider.';

  @override
  String sdWifiLinkLimitedEstimate(String max, String plan) {
    return 'With this link you can get at most ~$max Mbps; your plan is $plan Mbps.';
  }

  @override
  String speedTestMobileDataBody(int megabytes) {
    return 'You\'re on mobile data. A test uses about $megabytes MB, which comes out of your allowance. On Wi-Fi it costs nothing.';
  }

  @override
  String downloadVsPlanTitle(String mbps, int pct) {
    return 'Download: $mbps Mbps — $pct% of your plan';
  }

  @override
  String speedResultVsPlan(int pct, String plan) {
    return '$pct% of your $plan Mbps plan';
  }

  @override
  String get statusCauseHealthyWithNote =>
      'Your connection is fine; there\'s one thing below worth a look.';

  @override
  String get statusTitleOpenNetwork => 'Your Wi-Fi has no password';

  @override
  String get statusCauseOpenNetwork =>
      'Your connection is fine, but anyone nearby can join this network and see which sites you connect to and anything not protected by HTTPS.';

  @override
  String get statusTitleOutdatedSecurity =>
      'Your Wi-Fi uses outdated protection';

  @override
  String get statusCauseOutdatedSecurity =>
      'Your connection is fine, but the network uses old encryption (WEP/WPA) that is easy to break.';

  @override
  String get statusTitlePublicNetwork => 'You\'re on a public network';

  @override
  String get statusCausePublicNetwork =>
      'Others on this network may see which sites you connect to and anything not protected by HTTPS; leave banking and similar tasks for mobile data.';

  @override
  String get statusTitleRouterRisk => 'A router security setting needs fixing';

  @override
  String get statusCauseRouterRisk =>
      'Your connection is fine; the security check found an issue in the router\'s settings.';

  @override
  String get secGuideOpenTitle => 'Put a password on your Wi-Fi';

  @override
  String get secGuideOutdatedTitle => 'Update the encryption';

  @override
  String get secGuidePublicTitle => 'Stay safe on a public network';

  @override
  String get secGuideRouterTitle => 'Fix the router setting';

  @override
  String get secGuideRouterLogin =>
      'Open your router\'s admin page (the button below). The login is usually on the label under the router.';

  @override
  String get secGuideOpen2 =>
      'In the wireless (Wi-Fi) security setting choose WPA2-Personal or WPA3 and set a password of at least 12 characters.';

  @override
  String get secGuideReconnect =>
      'Save. Your devices reconnect with the new password; then check again here.';

  @override
  String get secGuideOutdated2 =>
      'Change the security type from WEP or WPA to WPA2-Personal (AES) or WPA3.';

  @override
  String get secGuideOutdated3 =>
      'If there\'s no such option the router may be too old; ask your provider for a newer one.';

  @override
  String get secGuidePublic1 =>
      'Leave banking, payments and password changes for mobile data or a network you trust.';

  @override
  String get secGuidePublic2 =>
      'Don\'t enter passwords on sites without the padlock in the address bar.';

  @override
  String get secGuidePublic3 =>
      'Stop your phone joining this network by itself: turn off \"Auto-connect\" for it in Wi-Fi settings.';

  @override
  String get secGuideRouter2 =>
      'Change the setting the security check flagged (for example, turn off WPS). The security center shows which one.';

  @override
  String get secGuideDoneRecheck => 'I did it — check again';

  @override
  String get secGuideOpenSecurity => 'See all security checks';

  @override
  String get statusWhatToDoCta => 'What can I do?';

  @override
  String get secGuideGotIt => 'Got it';

  @override
  String get secGuideThisIsHome => 'This is my home network';

  @override
  String get ispEvidenceSpread => 'Lowest / median / highest';

  @override
  String get ispEvidenceEvening => 'Evening (7 pm–midnight)';

  @override
  String get ispEvidenceDaytime => 'Rest of the day';

  @override
  String ispEvidenceTestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tests',
      one: '1 test',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceServer =>
      'Test server: Cloudflare (speed.cloudflare.com), via the Torcav app. This is not an official measurement.';

  @override
  String get ispEvidenceNextStepsHeader => 'What you can do';

  @override
  String get ispEvidenceStepIsp =>
      'Contact your provider\'s support with this report and get a ticket number.';

  @override
  String get ispEvidenceStepBtkTest =>
      'Also measure from the same address with BTK\'s official speed test app and keep the result — with a cable to the router if you can.';

  @override
  String get ispEvidenceStepEscalate =>
      'If it isn\'t resolved, you can complain to BTK (via e-Devlet) and take billing disputes to the consumer arbitration committee (Tüketici Hakem Heyeti).';

  @override
  String get ispEvidenceStepOfficialTest =>
      'If your country\'s telecom regulator has an official speed test, measure with it from the same address too and keep the result, with a cable to the router if you can.';

  @override
  String get ispEvidenceStepRegulator =>
      'If it isn\'t resolved, your country\'s telecom regulator or consumer protection office can take the complaint.';

  @override
  String get devicesIntroTitle => 'See who\'s on your Wi-Fi';

  @override
  String get devicesIntroBody =>
      'Torcav lists the devices that answer on your network. Nothing is changed on them.';

  @override
  String get devicesIntroCta => 'Find devices';

  @override
  String devicesOnNetworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices connected',
      one: '1 device connected',
      zero: 'No devices found',
    );
    return '$_temp0';
  }

  @override
  String get deviceThisPhone => 'This phone';

  @override
  String get deviceRouter => 'Router';

  @override
  String get securityCalmChecking => 'Checking…';

  @override
  String get securityCalmSecure => 'Your network looks protected';

  @override
  String get securityCalmAttention => 'A few things are worth a look';

  @override
  String get securityCalmCritical => 'A security problem needs fixing';

  @override
  String securityCalmSummary(int score, int alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      alerts,
      locale: localeName,
      other: '$alerts alerts',
      one: '1 alert',
      zero: 'no alerts',
    );
    return 'Security score $score/100 · $_temp0';
  }

  @override
  String get reportsMaskIdentifiersTitle => 'Hide device identifiers';

  @override
  String get offerProbeTitle => 'Collect evidence automatically?';

  @override
  String get offerProbeBody =>
      'Measures twice a day, only on Wi-Fi, never on mobile data. After a few days you have a report to show your provider.';

  @override
  String get offerWatchTitle => 'Keep watch while the app is closed?';

  @override
  String get offerWatchBody =>
      'About every 30 minutes Torcav checks that the internet and DNS answer, and notifies you if they stop. Android may delay checks to save battery.';

  @override
  String get offerTurnOn => 'Turn on';

  @override
  String get measuredOnWifi => 'Wi-Fi';

  @override
  String measuredOnWifiNamed(String ssid) {
    return 'Wi-Fi · $ssid';
  }

  @override
  String get measuredOnMobile => 'Mobile data';

  @override
  String measuredOnMobileNamed(String operator) {
    return 'Mobile data · $operator';
  }

  @override
  String get measuredOnEthernet => 'Cable';

  @override
  String get measuredOnUnknown => 'Connection not recorded';

  @override
  String speedMeasuredOnMobileNote(String where) {
    return 'Measured on $where — not compared with your home plan.';
  }

  @override
  String speedMeasuredOnOtherNote(String where) {
    return 'Measured on $where — not your home network, so not compared with your plan.';
  }

  @override
  String ispEvidenceMeasuredOn(String networks) {
    return 'Measured on: $networks (home Wi-Fi). Mobile data results are not included.';
  }

  @override
  String ispEvidenceWifiLink(int dbm, int linkMbps) {
    return 'Wi-Fi during the tests: median signal $dbm dBm, link rate $linkMbps Mbps.';
  }

  @override
  String get whatItDoesNotBullet4 =>
      'It does not unblock sites: DNS is not encrypted and operator blocks still apply. For a blocked name the browser shows a \"not found\" error after a few seconds instead of the block page.';

  @override
  String get risksBullet8 =>
      'Cloudflare and Quad9 do not pass on your approximate location, so some services (video calls, streaming) may send you to a slightly farther server; that can add a few tens of ms. Google and OpenDNS pass it on.';

  @override
  String get stabilizerLatencyRiseTitle => 'Latency went up';

  @override
  String stabilizerLatencyRiseBody(String latency, String baseline) {
    return 'Latency is $latency ms; on this network it is normally $baseline ms. That usually means the line is busy: a large download, a backup or other devices on the network. Pausing them brings it down.';
  }

  @override
  String get stabilizerHudOffline => 'no connection';

  @override
  String get stabilizerHudNoResponse => 'no response';

  @override
  String get stabilizerNoNetwork => 'No connection';

  @override
  String get stabilizerNoResponse => 'No response';

  @override
  String get stabilizerStoppedTitle => 'Fast DNS stopped';

  @override
  String get stabilizerStoppedPrivateDnsBody =>
      'Private DNS was turned on. Android cannot run the two together; Private DNS already uses an encrypted resolver.';

  @override
  String get stabilizerStoppedRevokedBody =>
      'Another VPN was turned on, or the VPN was disconnected in settings.';

  @override
  String get stabilizerUnexpectedStopBody =>
      'Fast DNS stopped without you turning it off. The phone may have restarted, or Android closed the app. Turn it on again if you want.';

  @override
  String get stabilizerPrivateDnsTitle => 'Private DNS is on';

  @override
  String stabilizerPrivateDnsBody(String name) {
    return 'Private DNS ($name) is on. Android cannot run Fast DNS with it: no app would be able to look up any address. Private DNS already uses an encrypted resolver, so you do not need Fast DNS. To use it anyway, first set Private DNS to \"Automatic\" in the phone\'s settings.';
  }

  @override
  String get stabilizerOtherVpnTitle => 'Another VPN is on';

  @override
  String get stabilizerOtherVpnBody =>
      'Android runs one VPN at a time. Turning on Fast DNS disconnects the VPN that is on now (a work VPN, an ad blocker…), along with the protection or access it gives you.';

  @override
  String get stabilizerStartAnywayAction => 'Turn on anyway';

  @override
  String get stabilizerDnsUnreachableTitle => 'DNS servers unreachable';

  @override
  String get stabilizerDnsUnreachableBody =>
      'No DNS server answered. Either you are offline or this network blocks outside DNS servers (some hotel, school and office networks do). With Fast DNS on, apps could not look up any address, so it was not started.';

  @override
  String get stabilizerDnsAllSlowTitle => 'No DNS server is under 50 ms';

  @override
  String stabilizerDnsAllSlowBody(String label, String ms) {
    return 'The fastest is $label at $ms ms. That means the delay comes from the connection itself, not from DNS: a weak Wi-Fi signal, a busy line or your operator\'s international link. Fast DNS cannot fix that. Moving closer to the router, switching to 5 GHz or a cable, or pausing downloads that fill the line helps more.';
  }

  @override
  String stabilizerDnsAllSlowSystemFasterBody(String system, String best) {
    return 'The fastest public DNS server takes $best ms, but your network\'s own DNS answers in $system ms. With Fast DNS on, lookups would get slower; leave it off.';
  }

  @override
  String get stabilizerDnsSystemFasterTitle =>
      'Your network\'s DNS is already fast';

  @override
  String stabilizerDnsSystemFasterBody(String system, String best) {
    return 'Your network\'s own DNS answers in $system ms, the fastest public one in $best ms. Here Fast DNS will not speed up lookups, so there is no DNS reason to turn it on. You can still use it to watch your ping live.';
  }

  @override
  String get stabilizerRemeasureDns => 'Measure again';

  @override
  String get stabilizerMeasuringDns => 'Measuring DNS servers…';

  @override
  String get stabilizerSystemDnsLabel => 'Your network\'s DNS';

  @override
  String get stabilizerSystemDnsHint =>
      'For comparison; used while Fast DNS is off';

  @override
  String get stabilizerAutoDnsHint =>
      'Auto: picks the fastest server and switches when a clearly faster one turns up.';

  @override
  String get privacyStunTitle => 'Call quality test (STUN)';

  @override
  String get privacyStunBody =>
      'When you start the call quality test, the app sends a few small STUN packets to stun.l.google.com and stun1.l.google.com. These servers see only your public IP address and port — the same check call apps make. The test runs only when you start it.';

  @override
  String get failureVpnPermissionDenied =>
      'VPN permission was not given. Fast DNS only works with it; turn it on again and tap \"OK\" when Android asks.';

  @override
  String get failureStabilizerStart =>
      'Fast DNS could not start. Try again; if it keeps failing, restart the phone.';

  @override
  String get failureCallHealth =>
      'The call quality test could not finish. Check your internet connection and try again; some networks block the STUN servers this test uses.';

  @override
  String get speedStart => 'Start';

  @override
  String get speedIdleHint =>
      'Latency, download and upload are measured in about 20 seconds.';

  @override
  String get speedAllFigures => 'All figures and what they mean';

  @override
  String get speedFindCauseCta => 'Find the cause and improve it';

  @override
  String get speedTestAgain => 'Measure again';

  @override
  String get speedRibbonTitle => 'Speed during the test';

  @override
  String speedRibbonPeak(String mbps) {
    return 'peak $mbps Mbps';
  }

  @override
  String speedRibbonSemantics(String mbps) {
    return 'Speed curve of the test, peak $mbps Mbps';
  }

  @override
  String get speedFailOfflineTitle => 'The internet could not be reached';

  @override
  String get speedFailOfflineBody =>
      'The test server did not answer. Check your connection and try again. Nothing was saved.';

  @override
  String get speedFailBusyTitle => 'The test server is busy';

  @override
  String get speedFailBusyBody =>
      'Your internet works, but the server did not accept the test. Try again in a few minutes.';

  @override
  String get deleteEntryTooltip => 'Delete this result';

  @override
  String get activityFitTitle => 'What is this enough for?';

  @override
  String get activityFitNote =>
      'For one device at a time; others in the house share the same line.';

  @override
  String get activityFitGood => 'Fine';

  @override
  String get activityFitLimited => 'Borderline';

  @override
  String get activityFitPoor => 'Not enough';

  @override
  String get activityVideo4k => '4K films and series';

  @override
  String get activityVideoCall => 'Video calls';

  @override
  String get activityGaming => 'Online games';

  @override
  String get activityLargeFiles => 'Large downloads';

  @override
  String get fitLimitDownload => 'Download is slow';

  @override
  String get fitLimitUpload => 'Upload is slow';

  @override
  String get fitLimitLatency => 'Replies are slow when the line is busy';

  @override
  String get fitLimitStability => 'The connection is unsteady';

  @override
  String get categoryInternet => 'Internet';

  @override
  String get primaryCauseNoInternetTitle => 'No internet';

  @override
  String get primaryCauseNoInternetDesc =>
      'The phone is connected to the router, but nothing beyond it answers. The problem is the router or the provider\'s line.';

  @override
  String get statusTitleNoInternet => 'No internet coming in';

  @override
  String get statusCauseNoInternet =>
      'You\'re connected to the router, but it can\'t reach the internet.';

  @override
  String get fixGuideTitleNoInternet => 'Get the internet back';

  @override
  String get sdNoInternetWhatIs =>
      'The phone is on Wi-Fi, but no address beyond the router answered.';

  @override
  String get sdNoInternetWhyItMatters =>
      'Until this is back, no other setting makes a difference.';

  @override
  String get sdNoInternetHowToFix1 =>
      'Unplug the router, wait 30 seconds, plug it back in. It takes 2–3 minutes to settle.';

  @override
  String get sdNoInternetHowToFix2 =>
      'In a hotel, café or dorm, open the browser: a sign-in page may appear first.';

  @override
  String get sdNoInternetHowToFix3 =>
      'Try another device. If it works there, turn Wi-Fi off and on on this phone.';

  @override
  String get sdNoInternetHowToFix4 =>
      'If the router\'s internet (or DSL/PON) light stays off, the line is down: call your provider.';

  @override
  String sdMetricDnsCurrent(int latency, String name, int best) {
    return 'DNS in use $latency ms · fastest $name $best ms';
  }

  @override
  String get oneTapTitle => 'Measure and improve';

  @override
  String get oneTapStepMeasure =>
      'Measures signal, speed and DNS (about 30 seconds)';

  @override
  String get oneTapStepCause => 'Names what slows it down, with the evidence';

  @override
  String get oneTapStepFix =>
      'Tells you what can be done on the phone, then does it with one tap';

  @override
  String get oneTapPreparing => 'Checking what can be done…';

  @override
  String get oneTapPlanTitle => 'What Torcav will do';

  @override
  String get oneTapDoneTitle => 'Done';

  @override
  String get oneTapApply => 'Apply';

  @override
  String get oneTapApplying => 'Applying…';

  @override
  String get oneTapUndo => 'Undo';

  @override
  String get oneTapScopeNote =>
      'Only this phone is changed; your router is not touched. Android may ask for permission. Everything can be undone.';

  @override
  String get oneTapItemFailed =>
      'Could not be turned on. If you declined the permission, you can try again.';

  @override
  String get oneTapNothingToDo =>
      'Your connection is fine and there is nothing left to do on this phone.';

  @override
  String get oneTapDnsTitle => 'Switch to a faster DNS';

  @override
  String oneTapDnsBody(int after, int before) {
    return 'Site addresses are found in $after ms instead of $before ms, so pages start loading sooner. This runs a local VPN on the phone; only DNS lookups pass through it.';
  }

  @override
  String get oneTapProbeTitle => 'Measure your speed twice a day';

  @override
  String get oneTapWatchTitle => 'Watch the connection while the app is closed';

  @override
  String get oneTapYourStep => 'The step left for you';

  @override
  String get oneTapShowSteps => 'Show the steps';

  @override
  String get playTitle => 'Games and calls';

  @override
  String get playIntro =>
      'Pick your app and start. Torcav checks your connection, keeps the Wi-Fi awake and, if you like, pauses other apps.';

  @override
  String get playPickApp => 'Pick an app';

  @override
  String get playGames => 'Games';

  @override
  String get playTalk => 'Calls and messages';

  @override
  String get playOther => 'Other apps';

  @override
  String get playPauseTitle => 'Pause other apps';

  @override
  String get playPauseBody =>
      'They stay offline until you finish. Phone, SMS and common messaging apps (WhatsApp, Telegram, Signal and the like) stay on.';

  @override
  String get playOtherVpn =>
      'Another VPN is on. To leave it running, other apps are not paused.';

  @override
  String get playKeepOpen => 'Choose what stays online';

  @override
  String get playKeepOpenHint =>
      'Phone, SMS, common messaging apps and the app you start stay on. Calls inside apps like Instagram or Snapchat, and some emergency apps, are paused; add them here if you need them.';

  @override
  String get playStart => 'Start';

  @override
  String get playChecking => 'Checking your connection, about 10 seconds';

  @override
  String playRunningFor(String app) {
    return 'On for $app';
  }

  @override
  String playPausedCount(String n) {
    return '$n apps paused';
  }

  @override
  String get playNothingPaused => 'No app is paused';

  @override
  String get playRadioAwake => 'Wi-Fi is kept awake';

  @override
  String get playRadioNeedsWindow =>
      'The small ping window must stay on screen to keep the Wi-Fi awake';

  @override
  String get playNoWindow =>
      'This phone cannot show a floating window. The Wi-Fi may save power while you play.';

  @override
  String get playFinish => 'Finish';

  @override
  String get playWifiUnsteadyTitle => 'Your Wi-Fi is unsteady right now';

  @override
  String get playWifiUnsteadyBody =>
      'Even your modem answers late. Moving closer to it helps the most.';

  @override
  String get playMoveTo5Ghz =>
      'You are on 2.4 GHz. If your modem has a 5 GHz network, switch to it.';

  @override
  String get playLineUnsteadyTitle => 'Your line is unsteady right now';

  @override
  String get playLineUnsteadyBody =>
      'Your modem answers quickly; the delay starts after it. If something at home is downloading or uploading a lot, stop it.';

  @override
  String get playMobileUnsteadyTitle =>
      'Your mobile connection is unsteady right now';

  @override
  String get playMobileUnsteadyBody =>
      'Move to where the signal is stronger, or use Wi-Fi if you can.';

  @override
  String get playOfflineTitle => 'The internet cannot be reached';

  @override
  String get playOfflineBody => 'Check your connection and try again.';

  @override
  String get playMobileBetter =>
      'Your mobile data was measured at the same time and was steadier. If you turn Wi-Fi off, your app uses mobile data.';

  @override
  String get playOpenPanel => 'Connection settings';

  @override
  String get playStartAnyway => 'Start anyway';

  @override
  String playRadioGain(String before, String after) {
    return 'With the Wi-Fi kept awake, your modem\'s late answers went from $before ms to $after ms.';
  }

  @override
  String get playRadioNoGain =>
      'In the last check, keeping the Wi-Fi awake made no clear difference.';

  @override
  String get playStartFailed => 'The session could not start. Try again.';

  @override
  String get playConsentDesc =>
      'This opens a local VPN on your phone, and Android will ask you to allow it. Only the paused apps enter it, and their connections are refused there.';

  @override
  String get playConsentPrivate =>
      'Your game, the apps you keep open, phone calls and SMS do not enter the VPN. No traffic is read or sent to a server.';

  @override
  String get playConsentEffect =>
      'Downloads and backups of paused apps stop, and their notifications may arrive late.';

  @override
  String get playConsentEnd =>
      'They reconnect when you finish. If you forget, the session ends by itself after the screen has been off for 10 minutes.';

  @override
  String get playConsentAction => 'Continue';

  @override
  String get playLastTitle => 'Last session';

  @override
  String playLastLength(String app, String minutes) {
    return '$app · $minutes min';
  }

  @override
  String playLastPing(String ms) {
    return 'Usually $ms ms';
  }

  @override
  String playLastSpikes(String n) {
    return '$n spikes';
  }

  @override
  String get playReviewCalm => 'Your connection was calm.';

  @override
  String get playReviewWifi =>
      'Most spikes came from the Wi-Fi. Move closer to the modem or switch to 5 GHz.';

  @override
  String get playReviewLine =>
      'Your Wi-Fi was fine; the spikes started after the modem. Other devices at home downloading or uploading is the usual cause. If it goes on, ask your provider.';

  @override
  String get playReviewMobile =>
      'The spikes came from your mobile connection. Try where the signal is stronger, or on Wi-Fi.';

  @override
  String get playReviewMixed =>
      'The spikes had no single source. Next time, try close to the modem.';

  @override
  String get playLimitsTitle => 'What it can and cannot do';

  @override
  String get playCanRadio =>
      'Keeps the Wi-Fi from saving power between packets.';

  @override
  String get playCanPause =>
      'Keeps backups and updates on this phone from filling the line.';

  @override
  String get playCanTell =>
      'Tells you whether a spike came from the Wi-Fi or the line.';

  @override
  String get playCannotDistance =>
      'It cannot shorten the distance to the game server; your lowest ping stays the same.';

  @override
  String get playCannotOthers =>
      'It cannot stop other devices at home from using the line.';

  @override
  String get playDnsSection => 'Fast DNS and live view';

  @override
  String get playHudSteady => 'Steady';

  @override
  String get playHudWifi => 'Wi-Fi delay';

  @override
  String get playHudLine => 'Line delay';

  @override
  String get playHudMobile => 'Mobile delay';

  @override
  String get playHudUnknown => 'Connection delay';

  @override
  String playHudBack(String app) {
    return 'Back to $app';
  }

  @override
  String playNotifPaused(String n) {
    return '$n apps are offline until you finish';
  }

  @override
  String get playEndedTitle => 'Session ended';

  @override
  String get playEndedBody =>
      'It was left on, so Torcav ended it. All apps are back online.';

  @override
  String get playChannelName => 'Game and call session';

  @override
  String get playChannelDesc => 'Shown while a session runs.';

  @override
  String get privacyPlayTitle => 'Game and call session';

  @override
  String get privacyPlayBody =>
      'The list of installed apps is read only on your phone, so you can pick an app and to decide which ones are paused. It is not sent anywhere. Pausing is a local VPN that only the paused apps enter; their traffic is not read or stored, only refused. During a session your modem is pinged once a second and a small cloudflare.com query goes to a public DNS server. Before the start, the same query is also asked about 20 times over mobile data.';

  @override
  String get playPhoneBusyTitle =>
      'This phone is using a lot of internet right now';

  @override
  String get playPhoneBusyBody =>
      'An app is downloading or uploading in the background. Pausing other apps frees the line.';

  @override
  String get statusTitleNotMeasured => 'Not measured yet';

  @override
  String get statusCauseNotMeasured =>
      'You\'re connected, but I haven\'t measured your speed yet. Once I do, I can tell you whether it\'s good.';

  @override
  String get statusCauseHealthyNoSignal =>
      'Your connection looks good right now.';

  @override
  String get ruleSameNameTitle => 'Same name, other device';

  @override
  String get ruleSameNameDesc =>
      'Another access point uses this network\'s name on different hardware. A repeater or second router looks like this; so can an imitation.';

  @override
  String get ruleSameNameRec =>
      'If you have no repeater or second router, check which one you are on before entering passwords.';

  @override
  String get rule_wifi_wpa3_transition_title => 'WPA2/WPA3 mixed mode';

  @override
  String get rule_wifi_wpa3_transition_desc =>
      'The network offers WPA3 and still accepts WPA2, so a device can be steered to the older method.';

  @override
  String get rule_wifi_wpa3_transition_rec =>
      'Once all your devices support WPA3, switch the router to WPA3 only.';

  @override
  String get securityNotCheckedTitle => 'Not checked yet';

  @override
  String get securityNotCheckedBody =>
      'I couldn\'t find your network in a scan. With Wi-Fi connected and location permission and location services on, I can check it.';

  @override
  String get auditConnectedNotTested =>
      'Your connected network was not tested: it wasn\'t found in a scan. Wi-Fi, location permission and location services need to be on.';

  @override
  String get auditPartialClear =>
      'Nothing found by the other tests, but your network itself was not tested.';

  @override
  String get dnsUndetermined => 'Couldn\'t tell';

  @override
  String get dnsProtocolPrivate => 'Encrypted (Android Private DNS)';

  @override
  String get dnsProtocolPlain => 'Not encrypted';

  @override
  String get dnssecValidating => 'Validating';

  @override
  String get dnssecNotValidating => 'Not validating';

  @override
  String get dnsOwnerNetwork => 'Your network\'s or operator\'s';

  @override
  String dnsOwnerPublic(String name) {
    return 'Public DNS ($name)';
  }

  @override
  String get dnsInfoResolverTitle => 'DNS resolver';

  @override
  String get dnsInfoResolverDesc =>
      'The server answering your lookups, identified by the address seen from outside. This is not a VPN leak test.';

  @override
  String get primaryCauseMobileSlowTitle => 'Slow mobile connection';

  @override
  String get primaryCauseMobileSlowDesc =>
      'This was measured over mobile data; it says nothing about your modem or home line.';

  @override
  String get statusTitleMobileSlow => 'Your mobile connection is slow';

  @override
  String get statusCauseMobileSlow =>
      'Measured over mobile data, and it came out slow.';

  @override
  String get fixGuideTitleMobileSlow => 'Things to try on mobile data';

  @override
  String get categoryMobile => 'Mobile data';

  @override
  String get sdMobileSlowWhatIs =>
      'The speed your phone gets over mobile data is low right now.';

  @override
  String get sdMobileSlowWhyItMatters =>
      'Mobile speed varies a lot with place, time of day and how busy the cell is.';

  @override
  String get sdMobileSlowHowToFix1 =>
      'Measure again near a window or outdoors.';

  @override
  String get sdMobileSlowHowToFix2 =>
      'Turn airplane mode on and off so the phone reconnects.';

  @override
  String get sdMobileSlowHowToFix3 =>
      'Check that 4G/5G is allowed in the mobile network settings.';

  @override
  String get sdMobileSlowHowToFix4 =>
      'If it stays slow at different times, contact your operator.';

  @override
  String get fixResultNotMeasured => 'Couldn\'t measure it again';

  @override
  String get fixResultNotMeasuredBody =>
      'This run couldn\'t measure the problem, so I can\'t say whether it\'s fixed. Try again while on the same network.';

  @override
  String get currentChannelBannerNoGain =>
      'Changing channel wouldn\'t make a clear difference';

  @override
  String get metricNewNetworks => 'New networks';

  @override
  String a11yNewNetworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new Wi-Fi networks nearby',
      one: '1 new Wi-Fi network nearby',
      zero: 'no new Wi-Fi network nearby',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceTitleFew => 'Torcav — internet speed measurements';

  @override
  String get ispEvidenceDisclaimerFew =>
      'Note: these measurements were taken on this phone with Torcav over the home Wi-Fi. So few measurements don\'t prove a problem; more are needed, on different days and at different times.';

  @override
  String get uploadNotMeasuredTitle => 'Upload couldn\'t be measured';

  @override
  String get uploadNotMeasuredBody =>
      'The upload step gave no result; that doesn\'t mean your upload speed is zero. Measure again.';

  @override
  String get latencyHighBodyMobile =>
      'Noticeable delay. Calls and games may feel sluggish. Try again where reception is better.';

  @override
  String get jitterUnstableBodyMobile =>
      'High variation; calls may drop. On mobile data, weak reception or a busy cell can cause this.';

  @override
  String get downloadSlowBodyMobile =>
      'Very limited. Mobile speed depends on place and time; measure again somewhere else.';

  @override
  String get loadedLatencyPoorBodyMobile =>
      'Delay rises a lot while the link is busy; calls may stutter during a large download.';

  @override
  String get failureCallHealthNoReply =>
      'The test server never answered, so call quality couldn\'t be measured. Check your internet connection; some networks block the UDP traffic this test uses.';

  @override
  String get callHealthNatUndetermined => 'Undetermined';

  @override
  String get trustLevelUnchecked => 'Not checked';

  @override
  String get trustHeadlineRouterClean =>
      'Your router. No risky service on the ports checked.';

  @override
  String get trustHeadlineRouterUnchecked =>
      'Your router. Its ports haven\'t been checked yet.';

  @override
  String get trustHeadlineNoRiskyPorts =>
      'No risky service on the ports checked.';

  @override
  String get trustHeadlinePortsUnchecked =>
      'This device\'s ports haven\'t been checked yet. Open the card to run a port scan.';

  @override
  String get trustHeadlineUnfamiliar =>
      'This device looks unfamiliar; make sure it\'s yours.';

  @override
  String get trustHeadlineMultipleIssues =>
      'Several issues show on this device.';

  @override
  String get trustHeadlineSomeWeakSignals =>
      'A few things worth a look; not urgent.';

  @override
  String trustReasonExposure(String score) {
    return 'Exposure score $score/100: several weak points stacked on this device.';
  }

  @override
  String get trustReasonUnfamiliar =>
      'Its vendor or name doesn\'t match your other devices.';

  @override
  String get trustReasonUnfamiliarFix =>
      'If you don\'t recognise it, change your Wi-Fi password and check the router\'s admin page.';

  @override
  String get healthHeadlinePartial =>
      'What was measured looks good; some areas haven\'t been measured yet.';

  @override
  String get healthActionMeasureRest =>
      'Run a speed test and a device scan to fill the gaps; then the report is complete.';

  @override
  String get healthDialNotMeasured => 'not measured';

  @override
  String healthOverallIncomplete(int count) {
    return '$count/4 areas measured';
  }

  @override
  String get failureScanNeedsLocalNetwork =>
      'Device scanning works only on Wi-Fi or a wired network. On mobile data, the operator\'s network is not scanned.';

  @override
  String a11yTopologyGraph(int devices, int networks) {
    String _temp0 = intl.Intl.pluralLogic(
      devices,
      locale: localeName,
      other: '$devices devices',
      one: '1 device',
      zero: 'no devices',
    );
    String _temp1 = intl.Intl.pluralLogic(
      networks,
      locale: localeName,
      other: '$networks Wi-Fi networks nearby',
      one: '1 Wi-Fi network nearby',
      zero: 'no Wi-Fi networks nearby',
    );
    return 'Network map: $_temp0, $_temp1. The device list carries the same information as text.';
  }

  @override
  String get reportShared => 'Report shared';

  @override
  String get reportDisclaimerTitle => 'Legal notice';

  @override
  String get reportDisclaimerBody =>
      'This report contains observations of networks the user is authorised to access. If it shows information about other people\'s devices, consider your consent obligations (GDPR/KVKK) before sharing it.';

  @override
  String get onboardingLocationBlocked =>
      'Android no longer shows the permission dialog. You can allow location in Torcav\'s settings.';

  @override
  String eventsRetentionInfo(int days) {
    return 'Events are kept for $days days. Swipe left to dismiss.';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get scanSourceAndroid => 'Android Wi-Fi scan';

  @override
  String get scanProfileFast => 'Fast';

  @override
  String get scanProfileBalanced => 'Balanced';

  @override
  String get scanProfileThorough => 'Thorough';

  @override
  String get evidenceDeepScan =>
      'A deep scan (active probing) you started is enabled.';

  @override
  String evidenceWep(String bssid) {
    return 'The access point $bssid advertises WEP encryption.';
  }

  @override
  String get evidenceLegacyWpa =>
      'The access point reports legacy WPA instead of WPA2/WPA3.';

  @override
  String get evidenceSaePsk =>
      'The access point advertises both SAE (WPA3) and PSK (WPA2).';

  @override
  String get evidenceHiddenSsid =>
      'The network broadcasts without showing its name.';

  @override
  String evidenceWeakRssi(String dbm) {
    return 'Measured signal is $dbm dBm, well below the recommended range.';
  }

  @override
  String evidenceWps(String bssid) {
    return 'The access point $bssid advertises WPS support.';
  }

  @override
  String get evidenceNoPmf =>
      'The scan did not report management frame protection (PMF) for this WPA2/WPA3 network.';

  @override
  String evidenceLureName(String ssid) {
    return 'The name \"$ssid\" matches a pattern often used to imitate public hotspots.';
  }

  @override
  String evidenceCrowdedChannel(int count, int channel) {
    return '$count nearby networks were seen on channel $channel.';
  }

  @override
  String get evidenceNo5ghz =>
      'No 5 GHz access point with the same name was seen in this scan.';

  @override
  String evidenceBaselineChanged(String items, String bssid) {
    return 'Changed since you trusted it: $items. Access point: $bssid.';
  }

  @override
  String get evidenceDriftSecurity => 'encryption';

  @override
  String evidenceVulnerableHardware(String prefix) {
    return 'Hardware starting with $prefix matches a model group with known vulnerabilities.';
  }

  @override
  String evidenceNxdomain(String ips) {
    return 'A domain that does not exist resolved to $ips. This may be ISP ad redirection or a sign-in page.';
  }

  @override
  String evidenceDnsNoAnswer(String domain) {
    return 'No address came back for $domain. The network may be blocking it, or DNS may be failing.';
  }

  @override
  String evidenceCaptivePortal(String code) {
    return 'The connectivity check returned HTTP $code instead of 204: a sign-in page is redirecting traffic.';
  }

  @override
  String evidenceGatewayChanged(String before, String now) {
    return 'The gateway changed: $before when trusted, $now now. The router may have been replaced, this may be another network, or a rogue DHCP server.';
  }

  @override
  String get evidenceDnsUnreachable =>
      'DNS did not answer, or timed out, during the scan.';

  @override
  String evidenceArp(String ip, String count) {
    return 'The gateway $ip shares its hardware maker ID with $count addresses. This may be ARP poisoning.';
  }

  @override
  String evidenceService(String service, String port) {
    return 'The $service service is listening on port $port.';
  }

  @override
  String evidenceTwin(String confidence, String peer) {
    return 'Confidence $confidence%. Compared with access point $peer.';
  }

  @override
  String evidenceTwinSignals(String list) {
    return 'Signals: $list';
  }

  @override
  String evidenceTwinMitigations(String list) {
    return 'In its favour: $list';
  }

  @override
  String get signalTierExcellent => 'Excellent';

  @override
  String get signalTierGood => 'Good';

  @override
  String get signalTierFair => 'Fair';

  @override
  String get signalTierWeak => 'Weak';

  @override
  String get signalTierPoor => 'Poor';

  @override
  String get statusTitleSpeedLow => 'Your speed is low';

  @override
  String get statusCauseSpeedLow =>
      'The last test came out slow, but I couldn\'t tell why. Another test may show it.';

  @override
  String statusCauseIspSlowPlan(int pct) {
    return 'Your Wi-Fi at home is fine. Only $pct% of your plan is arriving from your provider.';
  }

  @override
  String get statusCauseNotMeasuredStrong =>
      'Wi-Fi is strong here. I can\'t call it good or bad before checking your line.';

  @override
  String get statusMeasureCta => 'Measure, 20 seconds';

  @override
  String statusCauseHealthyPlan(int pct) {
    return '$pct% of your plan is arriving. Nothing for you to do.';
  }

  @override
  String get statusCauseHealthyPlanFull =>
      'Your full plan is arriving. Nothing for you to do.';

  @override
  String statusCauseHealthyMeasured(String mbps) {
    return 'The last test got $mbps Mbps. Nothing for you to do.';
  }

  @override
  String get statusLoading => 'Looking at your connection';

  @override
  String get statusStopCta => 'Stop';

  @override
  String get statusRunWifi => 'Asking your router';

  @override
  String get statusRunWifiBody => 'First, the Wi-Fi.';

  @override
  String get statusRunLine => 'Checking your line';

  @override
  String get statusRunLineBody => 'Now measuring your way out to the internet.';

  @override
  String get statusRunDownloadBody => 'Now measuring how fast your line is.';

  @override
  String get statusRunUploadBody => 'Measuring how fast you can send.';

  @override
  String get statusRunLast => 'One last look';

  @override
  String get statusRunLastBody =>
      'Trying address lookups, then I\'ll tell you the result.';

  @override
  String get legSolid => 'Fine';

  @override
  String get legSlow => 'Slow';

  @override
  String get legCut => 'Down';

  @override
  String get legNotChecked => 'Not checked';

  @override
  String get legHidden => 'Can\'t tell';

  @override
  String get legCrowded => 'Crowded';

  @override
  String get legNotConnected => 'Not connected';

  @override
  String get legHomeWifi => 'Wi-Fi at home';

  @override
  String get legMobileSignal => 'Mobile signal';

  @override
  String get legProviderLine => 'Provider\'s line';

  @override
  String get legLooking => 'Looking';

  @override
  String get legNext => 'Next';

  @override
  String get legMeasuring => 'Measuring';

  @override
  String get pathPhone => 'Phone';

  @override
  String get pathTower => 'Cell tower';

  @override
  String get pathInternet => 'Internet';

  @override
  String pathSemantics(String wifi, String line) {
    return 'Phone to network: $wifi. Line to the internet: $line.';
  }

  @override
  String get rawRouterAnswer => 'Router reply';

  @override
  String get rawSignal => 'Signal';

  @override
  String get rawLinkSpeed => 'Link speed';

  @override
  String get rawPing => 'Ping';

  @override
  String get rawDnsAnswer => 'DNS reply';

  @override
  String get rawMobileNetwork => 'Network';

  @override
  String get statusRowWifiSignal => 'Wi-Fi signal';

  @override
  String get statusRowNoIssue => 'No issues';

  @override
  String get statusRowSecure => 'Your network is encrypted.';

  @override
  String get statusRowSpeedNotMeasured =>
      'I haven\'t measured this connection yet.';

  @override
  String get statusRowPreviousResult => 'Previous test';

  @override
  String statusRowSpeedVsPlan(String plan, String when) {
    return 'Your plan is $plan Mbps · $when';
  }

  @override
  String get solveTitle => 'What\'s wrong?';

  @override
  String get solveSlowTitle => 'The internet is slow';

  @override
  String get solveSlowBody =>
      'I\'ll measure and tell you whether it\'s the Wi-Fi or the line. 20 seconds.';

  @override
  String get solveRoomTitle => 'One room has no signal';

  @override
  String get solveRoomBody => 'Walk around and I\'ll map the signal';

  @override
  String get solveLagTitle => 'Games or calls stutter';

  @override
  String get solveLagBody => 'I can pause the other apps on this phone';

  @override
  String get solveStrangerTitle => 'Is a stranger on my Wi-Fi?';

  @override
  String get solveStrangerBody =>
      'I\'ll list the devices and set aside the unknown ones';

  @override
  String get solveProviderTitle => 'I\'m calling my provider';

  @override
  String get solveProviderBody =>
      'I\'ll turn your results into a report you can send';

  @override
  String get solveGuestTitle => 'Give a guest my Wi-Fi';

  @override
  String get solveGuestBody => 'I\'ll make a code they scan to join';

  @override
  String get solveToolsTitle => 'Measuring tools';

  @override
  String get solveSignalGraphNeedsWifi =>
      'Connect to Wi-Fi first to see the signal graph.';

  @override
  String get toolSpeedHistory => 'Speed test and history';

  @override
  String get toolRawData => 'Raw data';

  @override
  String get toolChannels => 'Channels';

  @override
  String get toolSignalGraph => 'Signal graph';

  @override
  String get toolDnsTest => 'DNS test';

  @override
  String get toolNetworkMap => 'Network map';

  @override
  String devicesUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I don\'t recognise $count devices',
      one: 'I don\'t recognise 1 device',
    );
    return '$_temp0';
  }

  @override
  String devicesScannedOn(String ssid, String ago) {
    return '$ssid, scanned $ago';
  }

  @override
  String devicesScannedAgo(String ago) {
    return 'Scanned $ago';
  }

  @override
  String get devicesStillLooking => 'Still looking, the list may grow.';

  @override
  String get devicesLooking => 'Looking for devices';

  @override
  String get devicesCouldNotLook => 'I couldn\'t look for devices';

  @override
  String get devicesRescan => 'Scan again';

  @override
  String get devicesKnownTitle => 'Devices you know';

  @override
  String get devicesStrangerAdvice =>
      'If there is still one you can\'t place, change your Wi-Fi password on the router. Whoever doesn\'t know it can\'t rejoin.';

  @override
  String get deviceAskCta => 'What is it?';

  @override
  String deviceAskTitle(String name) {
    return 'What is $name?';
  }

  @override
  String get deviceAskBody => 'Pick one and I won\'t ask again.';

  @override
  String get deviceAskOther => 'Let me type it';

  @override
  String get deviceChangeKind => 'Change its kind';

  @override
  String deviceSavedAs(String kind) {
    return 'Saved as $kind';
  }

  @override
  String get deviceFindShort => 'Find it';

  @override
  String get deviceFindTitle => 'Find out which one it is';

  @override
  String get deviceFindBody =>
      'Turn off Wi-Fi on the device you suspect, then scan again. The one that disappears is it.';

  @override
  String get deviceFindCta => 'It\'s off, scan again';

  @override
  String deviceFindGone(String ip) {
    return '$ip no longer answers. It was most likely the device you turned off.';
  }

  @override
  String deviceFindStill(String ip) {
    return '$ip is still connected. Try another device.';
  }

  @override
  String get deviceNeedsLook => 'It has an open door, tap to see';

  @override
  String get devicePortsTitle => 'Open door check';

  @override
  String get devicePortsBody =>
      'Looks at the services this device leaves open to the network. Changes nothing on it.';

  @override
  String get deviceTypeComputer => 'Computer';

  @override
  String get deviceTypePrinter => 'Printer';

  @override
  String get deviceTypeSmartHome => 'Smart home';

  @override
  String get guideStepsTitle => 'Try these';

  @override
  String guidePatternAll(int count) {
    return 'None of your last $count tests came close to your plan';
  }

  @override
  String guidePatternSome(int count, int short) {
    return '$short of your last $count tests were clearly below your plan';
  }

  @override
  String guidePatternBody(String best, String median) {
    return 'Highest $best, median $median Mbps.';
  }

  @override
  String guidePlanLine(String plan) {
    return 'Your plan: $plan Mbps';
  }

  @override
  String guidePlanBarsSemantics(String values, String plan) {
    return 'Tests from oldest to newest: $values Mbps. Plan: $plan Mbps.';
  }

  @override
  String get onboardingTourOperationsLabel => 'Solve';

  @override
  String get onboardingTourOperationsDesc =>
      'Pick what\'s wrong, we\'ll take it from there';

  @override
  String get onboardingTourDiscoveryDesc => 'Who is on your Wi-Fi';

  @override
  String statusRowMeasured(String when) {
    return 'Measured: $when';
  }

  @override
  String get legWifi => 'Wi-Fi';

  @override
  String get deviceNameless => 'Unnamed device';

  @override
  String get providerNoPlanTitle => 'What speed do you pay for?';

  @override
  String get providerNoPlanBody =>
      'It\'s on your bill or in your provider\'s app. I compare your tests with it.';

  @override
  String get providerNoTestsTitle => 'I need to measure first';

  @override
  String get providerNoTestsBody =>
      'Measure a few times while on your home Wi-Fi. I\'ll put the report together.';

  @override
  String get providerUnderTitle => 'You\'re not getting the speed you pay for';

  @override
  String get providerBelowTitle => 'You\'re a bit below your plan';

  @override
  String get providerGoodTitle => 'You\'re getting what you pay for';

  @override
  String providerAverageBody(String average, String plan) {
    return 'Your tests average $average Mbps; your plan is $plan Mbps.';
  }

  @override
  String get providerTestsRow => 'Number of tests';

  @override
  String providerMoreTests(int target) {
    return '$target tests are more convincing. Measure on different days, evenings too.';
  }

  @override
  String get providerShare => 'Send the report';

  @override
  String get providerMeasure => 'Measure now';

  @override
  String get providerMeasureAgain => 'Measure once more';

  @override
  String get dataRetentionBody =>
      'Scans, speed tests and alerts are deleted from the phone after this long.';

  @override
  String get scanTargetLabel => 'Network to scan';

  @override
  String get dnsTestAgain => 'Test again';

  @override
  String get dnsFastest => 'fastest';

  @override
  String get channelStay => 'No need to change your channel';

  @override
  String channelSwitch(int channel) {
    return 'Move your modem to channel $channel';
  }

  @override
  String channelSwitchWhy(int channel, String rating) {
    return 'Channel $channel is clearly quieter ($rating/10)';
  }

  @override
  String channelQuietest(int channel) {
    return 'Quietest channel on this band: $channel';
  }

  @override
  String get channelsMore => 'All channels and details';

  @override
  String get reportsScanSection => 'Latest Wi-Fi scan';

  @override
  String get walkStartTitle => 'Start walking';

  @override
  String get walkStartBody => 'Hold the phone in front of you and go slowly.';

  @override
  String get walkSweepTitle => 'Go into the other rooms too';

  @override
  String get walkWeakTitle => 'The signal is weak here';

  @override
  String get walkWeakBody =>
      'Walk around it a little so I can find where it ends.';

  @override
  String get walkEnoughTitle => 'You have walked enough';

  @override
  String get walkEnoughBody => 'You can finish or keep walking.';

  @override
  String get walkPausedTitle => 'Recording paused';

  @override
  String get walkOtherAccessPoint =>
      'Your phone switched to another access point. Recording goes on when it returns to the first one.';

  @override
  String get walkWaitingTitle => 'Waiting for the signal';

  @override
  String get walkWaitingBody =>
      'Take a few steps; recording goes on by itself.';

  @override
  String get walkNoSignalTitle => 'There is almost no signal here';

  @override
  String get walkNoSignalBody => 'I have noted it. Keep walking.';

  @override
  String get walkSignalHere => 'Signal here';

  @override
  String walkRecorded(int count) {
    return '$count spots recorded';
  }

  @override
  String get walkMapEmpty => 'The map is drawn here as you walk.';

  @override
  String get walkFinish => 'Finish';

  @override
  String get walkDone => 'Done';

  @override
  String get walkLeaveTooltip => 'Leave the walk';

  @override
  String get walkDiscard => 'Delete and leave';

  @override
  String get walkKeepGoing => 'Keep walking';

  @override
  String walkSpotTitle(String level) {
    return 'Signal here: $level';
  }

  @override
  String get heatmapTutorialTitle => 'Map the signal in your home';

  @override
  String get heatmapNewSurveyDialogTitle => 'New walk';

  @override
  String get heatmapNewSurveyHint => 'The signal is recorded as you walk.';

  @override
  String get surveyComplete => 'Walk finished';

  @override
  String get heatmapTutorialStep1 =>
      'Tap “Start walking”. The signal is recorded as you walk.';

  @override
  String get heatmapTutorialStep2 =>
      'Go into every room; pass through hallways and corners too.';

  @override
  String get discardSurveyTooltip => 'Delete this walk';

  @override
  String get placementTooShort => 'Too short to tell';

  @override
  String get placementTooShortDetail =>
      'Go into a few more rooms, then finish.';

  @override
  String get mapFitTooltip => 'Show the whole map';
}
