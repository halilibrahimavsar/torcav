// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Torcav';

  @override
  String get deviceTypeRouterGateway => 'Router/gateway';

  @override
  String get deviceTypeAccessPoint => 'Access point';

  @override
  String get deviceTypeDesktop => 'Desktop';

  @override
  String get deviceTypeLaptop => 'Laptop';

  @override
  String get deviceTypeMobileDevice => 'Mobile device';

  @override
  String get deviceTypeTablet => 'Tablet';

  @override
  String get deviceTypeSmartTV => 'Smart TV';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count networks',
      one: '1 network',
      zero: 'no networks',
    );
    return '$_temp0';
  }

  @override
  String filteredNetworksCount(int count, int total) {
    return '$count OF $total NETWORKS';
  }

  @override
  String get securityAlertsTooltip => 'View security alerts';

  @override
  String get livePulse => 'Measurements';

  @override
  String get liveLabel => 'Live';

  @override
  String get networkLogs => 'Network logs';

  @override
  String get connectedStatusCaps => 'Connected';

  @override
  String get disconnectedStatusCaps => 'Disconnected';

  @override
  String get ipLabel => 'IP';

  @override
  String get gatewayLabel => 'Gateway';

  @override
  String get latestSnapshotTitle => 'Latest network snapshot';

  @override
  String get noSnapshotAvailable =>
      'No scan snapshot is available yet. Run a Wi-Fi scan first.';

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
  String get initiatingSpectrumScan => 'Initiating spectrum scan...';

  @override
  String get broadcastingProbeRequests =>
      'Analyzing local signal environment...';

  @override
  String get noRadiosInRange => 'No radios in range';

  @override
  String get noNetworksMatchFilter => 'No networks match your filter';

  @override
  String get searchSsidBssidVendor => 'Search SSID, BSSID or Vendor...';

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
  String get avgSignalLabel => 'Avg signal';

  @override
  String get notAvailable => 'N/A';

  @override
  String get dbmCaps => 'dBm';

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
  String get deviceTypePrinterIoT => 'Printer/IoT';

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
  String savedToast(String path) {
    return 'Report saved to $path';
  }

  @override
  String get errorLabel => 'Error';

  @override
  String get savePdfReportDialog => 'Save PDF report';

  @override
  String get scanning => 'Scanning...';

  @override
  String get shieldActive => 'Shield active';

  @override
  String get threatsDetected => 'Threats detected';

  @override
  String get intelligenceReportTitle => 'Intelligence report';

  @override
  String get discoveredEndpointsTitle => 'Discovered endpoints';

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
  String get trafficLabel => 'Traffic';

  @override
  String get normalSpeed => 'Normal';

  @override
  String get fastSpeed => 'Fast';

  @override
  String get overdriveSpeed => 'Overdrive';

  @override
  String get noTopologyData => 'No topology data';

  @override
  String get runScanFirst => 'Run a scan first to build the network map';

  @override
  String get retry => 'Retry';

  @override
  String get thisDevice => 'This device';

  @override
  String get gatewayDevice => 'Gateway';

  @override
  String get mobileDevice => 'Mobile';

  @override
  String get deviceLabel => 'Device';

  @override
  String get iotDevice => 'IoT';

  @override
  String get analyzingNode => 'Analyzing node';

  @override
  String get topologyGuideTitle => 'Topology guide';

  @override
  String get topologyGuideDesc =>
      'Understand your network structure and device connectivity.';

  @override
  String get gatewayTitle => 'The gateway';

  @override
  String get gatewayDesc =>
      'The central brain of your network. All external traffic flows through this node.';

  @override
  String get deviceLayersTitle => 'Device layers';

  @override
  String get deviceLayersDesc =>
      'Devices are categorized by their role: Core (Routers/APs), Mobile, and IoT/Peripheral.';

  @override
  String get pathwaysTitle => 'Pathways';

  @override
  String get pathwaysDesc =>
      'Modern networks mix wired (Ethernet) and wireless (Wi-Fi) connections. Solid lines indicate high-speed wired links, while dashed lines show wireless segments.';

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
  String get settingsBackgroundStyle => 'Background style';

  @override
  String get backgroundNeomorphic => 'Neomorphic (high performance)';

  @override
  String get backgroundClassic => 'Classic grid';

  @override
  String get backgroundAuroraMesh => 'Aurora mesh (experimental)';

  @override
  String get backgroundHoloSphere => 'Holographic sphere (3D)';

  @override
  String get backgroundNeuralPulse => 'Neural pulse (animated)';

  @override
  String get backgroundAegisShield => 'Aegis shield';

  @override
  String get backgroundSignalTopography => 'Signal topography';

  @override
  String get backgroundQuantumMesh => 'Quantum mesh';

  @override
  String get settingsScanBehavior => 'Scan behavior';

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
  String get systemTheme => 'System';

  @override
  String get sectionStatus => 'Status';

  @override
  String get reportsSubtitle => 'Network scan & security intelligence';

  @override
  String get exportOptionsTitle => 'Export options';

  @override
  String get exportJson => 'Export JSON';

  @override
  String get exportHtml => 'Export HTML';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get printPdf => 'Print PDF';

  @override
  String get navWifi => 'Wi-Fi';

  @override
  String get backendLabel => 'Backend';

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
  String get dnsPerformanceBenchmark => 'Performance benchmark';

  @override
  String get dnsRecommended => 'Recommended';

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
  String get portScanAction => 'Port scan';

  @override
  String get latencyLabel => 'Latency';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String get filterAll => 'All';

  @override
  String get filterCore => 'Core';

  @override
  String get filterMobile => 'Mobile';

  @override
  String get filterIot => 'IoT';

  @override
  String get filterOther => 'Other';

  @override
  String get authLocalSystem => 'Auth local system';

  @override
  String remoteNodeIdLabel(String id) {
    return 'REMOTE_NODE_ID: $id';
  }

  @override
  String logIdLabel(String id) {
    return 'LOG_ID: $id';
  }

  @override
  String targetLabel(String target) {
    return 'TARGET: $target';
  }

  @override
  String get dnsStatusPending => 'Pending';

  @override
  String get dnsStatusNotAssessed => 'Not assessed';

  @override
  String get dnsStatusInconsistent => 'Inconsistent';

  @override
  String get dnsStatusEnabled => 'Enabled';

  @override
  String get dnsStatusDisabled => 'Disabled';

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
  String get portScanCustomRange => 'Custom range';

  @override
  String get portScanAllPorts => 'All ports';

  @override
  String get portScanFullScanWarning =>
      'Scanning all 65,535 ports will take considerable time.';

  @override
  String get portScanStartPort => 'Start port';

  @override
  String get portScanEndPort => 'End port';

  @override
  String get portScanTooManyPorts => 'Scanning too many ports might be slow';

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
  String get portScanNoPortsProbed =>
      'No ports probed yet. Run a port scan to discover open services.';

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
      'WPS (Wi-Fi Protected Setup) has known security vulnerabilities. It can allow attackers to brute-force the PIN and gain access.';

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
  String get scanProfileLabel => 'Scan profile';

  @override
  String get infoScanProfileFastDesc =>
      'Fast: Quick ping sweep — finds devices in seconds.';

  @override
  String get infoScanProfileBalancedDesc =>
      'Balanced: Ping + common ports — finds more detail.';

  @override
  String get infoScanProfileAggressiveDesc =>
      'Aggressive: Full port scan — most thorough but slowest.';

  @override
  String get activeNodeRecon => 'Active node reconnaissance';

  @override
  String get interrogatingSubnet =>
      'Interrogating subnet for responsive hosts...';

  @override
  String get nodesLabel => 'Nodes';

  @override
  String get scanElapsedLabel => 'Elapsed';

  @override
  String get scanRateLabel => 'Rate';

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
      'Warning: This network is not secure. Anyone nearby may be able to see your internet traffic. Use a VPN or switch networks.';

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
    return 'SIGNAL MONITORING: $ssid';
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
  String errorPrefix(String message) {
    return 'Error: $message';
  }

  @override
  String bandChannels(String band) {
    return '$band CHANNELS';
  }

  @override
  String get recommendedChannel => 'Recommended channel';

  @override
  String channelInfo(int ch, int freq) {
    return 'Channel $ch · $freq MHz';
  }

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
  String get spectrumOptimizationCaps => 'Spectrum optimization';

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
  String get navOperations => 'Tools';

  @override
  String get navLan => 'LAN';

  @override
  String get systemStatus => 'System status';

  @override
  String get interfaceTheme => 'Interface theme';

  @override
  String get phasePing => 'Phase: ping';

  @override
  String get phaseDownload => 'Phase: download';

  @override
  String get phaseUpload => 'Phase: upload';

  @override
  String get phaseDone => 'Phase: done';

  @override
  String get loading => 'Loading...';

  @override
  String get profileTitle => 'Profile hub';

  @override
  String get activeSessionLabel => 'Active session';

  @override
  String get networkStatusLabel => 'Network status';

  @override
  String get ssid => 'SSID';

  @override
  String get lastScanTitle => 'Last scan';

  @override
  String get lastSnapshot => 'Last snapshot';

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
  String get dnsSecure => 'Secure';

  @override
  String get dnsWarning => 'Warning';

  @override
  String get dnsLeakDetected => 'Leak detected';

  @override
  String get dnsHijacked => 'Hijacked';

  @override
  String dnsLastCheck(String hour, String minute) {
    return 'Last check: $hour:$minute';
  }

  @override
  String get dnsTestNow => 'Test now';

  @override
  String get dnsTesting => 'Testing...';

  @override
  String get dnsCurrentDns => 'Current DNS';

  @override
  String get dnsIspProvider => 'ISP provider';

  @override
  String get phaseIdle => 'Ready';

  @override
  String get performanceTitle => 'Speed test';

  @override
  String get jitterLabel => 'Jitter';

  @override
  String get whatThisMeans => 'What this means';

  @override
  String get channelRecommendation => 'Channel Recommendation';

  @override
  String switchToChannel(int channel) {
    return 'Switch to Channel $channel';
  }

  @override
  String get channelCongestionHint =>
      'Your current channel is congested. Switching may improve speed.';

  @override
  String get evilTwinAlertTitle => 'Critical: Evil Twin detected';

  @override
  String get evilTwinAlertBody =>
      'A suspicious access point with a matching SSID but different security parameters has been identified.';

  @override
  String get wpsWarningTitle => 'WPS vulnerability detected';

  @override
  String get wpsWarningBody =>
      'One or more nearby networks have WPS active. This can be exploited to gain unauthorized access.';

  @override
  String get heatmapTutorialTitle => 'How to read the heatmap';

  @override
  String get heatmapTutorialStep1 =>
      'Start a new survey. The app collects signal samples automatically as you walk.';

  @override
  String get heatmapTutorialStep2 =>
      'Walk each room and pass through corridor and corner transitions. That builds the survey trail.';

  @override
  String get heatmapTutorialStep3 =>
      'If the outline is weak, switch to AR and face the walls. That pass is used to build the home plan.';

  @override
  String get heatmapTutorialStep4 =>
      'Finish and open the result. The screen will then show the plan, signal, and weak zones together.';

  @override
  String get gotIt => 'Got it';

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
      'Not connected to a Wi-Fi network. Connect first to run tests.';

  @override
  String get vulnLabAllClear =>
      'All tests passed. No vulnerabilities found on this network.';

  @override
  String vulnLabFoundCount(int count) {
    return '$count issue(s) found';
  }

  @override
  String get trustNetwork => 'Trust network';

  @override
  String get untrustNetwork => 'Untrust network';

  @override
  String get trustedBaselineBadge => 'Trusted baselines';

  @override
  String get dnsEvidenceTitle => 'DNS evidence';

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
  String get dnsInfoLeakTitle => 'DNS leak';

  @override
  String get dnsInfoLeakDesc =>
      'Even when using a VPN, your queries might bypass the secure tunnel and go to your ISP\'s servers. This \'leaks\' your browsing history to the network provider.';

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
  String get dnsInfoLatencyTitle => 'DNS latency (RTT)';

  @override
  String get dnsInfoLatencyDesc =>
      'Round Trip Time (RTT) measures how long it takes for a query to travel to the server and back. Lower latency means faster web browsing and better performance.';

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
  String get dnsReadyStatus => 'Ready for assessment';

  @override
  String get dnsIdleDescription =>
      'Run a scan to verify DNS integrity and performance.';

  @override
  String get netSecInfoTitle => 'Network security module';

  @override
  String get netSecInfoDesc =>
      'Monitors the integrity of connected networks, detects rogue access points, and manages your trusted Wi-Fi profiles to protect against Evil Twin attacks.';

  @override
  String get spectrumOptimizationOpsSubtitle => 'Channel rating · interference';

  @override
  String get aboutSpectrumTitle => 'What is Spectrum Optimization?';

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
  String get bandSpectrumTitle => 'Channel spectrum';

  @override
  String get bandSpectrumInfoTitle => 'Channel spectrum';

  @override
  String get bandSpectrumInfoBody =>
      'Each bar is one channel. Taller and greener bars are quieter; shorter red bars are crowded. Tap a bar to see the score (0-10). The score drops by 2 for every Wi-Fi network sharing the channel (Co-channel Interference) and by smaller amounts for networks on neighboring 2.4 GHz channels (Adjacent Channel Interference). Strong nearby networks penalise more than weak distant ones.';

  @override
  String get recommendationInfoTitle => 'How is the Recommendation Made?';

  @override
  String get recommendationInfoBody =>
      'We start every channel at 10 points, then subtract for each interfering network. Co-channel networks take 2 points each (×signal strength). Adjacent 2.4 GHz networks take 0.2-1.5 points based on distance. DFS channels lose 0.5 points (radar-shared). The channel with the highest remaining score wins. If two channels tie, the lower-numbered one is preferred.';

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
  String get howToChangeChannelSubtitle => 'Step-by-step guide for your router';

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
      'Yes — completely safe. Changing the channel has no security or performance side-effects beyond a 5-10 second pause while the router restarts the radio. Your network name (SSID), password, port-forwarding rules, parental controls and every other setting stay exactly the same. Connected devices reconnect automatically. If anything seems worse afterwards, you can return to Auto in the same menu and the router will pick a channel itself.';

  @override
  String get guideNoConnection =>
      'Not connected to a Wi-Fi network — connect first to see your router\'s admin address and a tailored guide.';

  @override
  String get currentChannelLabel => 'On now';

  @override
  String currentChannelBannerYouAreOn(String channel) {
    return 'Currently on $channel';
  }

  @override
  String currentChannelBannerSwitchTo(String channel, String delta) {
    return 'Switch to $channel for +$delta points';
  }

  @override
  String get currentChannelBannerOptimal =>
      'You\'re already on the recommended channel';

  @override
  String get spectrumOverlapTitle => 'Network overlap';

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
    return 'Your router\'s $band radio: $channel';
  }

  @override
  String get acknowledgedLabel => 'Acknowledged';

  @override
  String get speedDoctorTitle => 'Speed Doctor';

  @override
  String get speedDoctorTagline => 'Why is the internet slow?';

  @override
  String get evilTwinDetailTitle => 'Evil Twin detail';

  @override
  String get pingStabilizerTitle => 'Ping stabilizer';

  @override
  String get pingStabilizerSubtitle => 'On-device latency tunnel';

  @override
  String get pingStabilizerToggleHint => 'Tap to stabilize';

  @override
  String get pingStabilizerDrawerLabel => 'Ping stabilizer';

  @override
  String get onboardingStartScanning => 'Start scanning';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Torcav';

  @override
  String get onboardingWelcomeBody =>
      'A cyberpunk Wi-Fi analyzer that helps you understand your wireless environment, find the best channel, and detect security threats.';

  @override
  String get onboardingLocationTitle => 'Location permission';

  @override
  String get onboardingLocationBody =>
      'Android requires Location permission to scan for Wi-Fi networks. To show signal heatmaps, we also use activity sensors. All data stays on your device and is never uploaded. Your location is only used to read nearby Wi-Fi signals.';

  @override
  String get onboardingLocationEnable => 'Enable location';

  @override
  String get onboardingLocationGranted => 'Location permission granted';

  @override
  String get onboardingAcceptAllHint =>
      'Please accept all terms above to continue';

  @override
  String get onboardingNotificationsTitle => 'Security alerts';

  @override
  String get onboardingNotificationsBody =>
      'Get notified the moment Torcav detects a security event on your network — evil-twin access points, open ports, DNS hijacking. All notifications are generated on-device; nothing is sent to a server.';

  @override
  String get onboardingNotificationsEnable => 'Enable notifications';

  @override
  String get onboardingNotificationsSkip => 'Skip for now';

  @override
  String get onboardingTourTitle => 'Three tabs';

  @override
  String get onboardingTourDashboardLabel => 'Status';

  @override
  String get onboardingTourDashboardDesc =>
      'Is your connection OK — and what to do if not';

  @override
  String get onboardingTourDiscoveryLabel => 'Devices';

  @override
  String get onboardingTourDiscoveryDesc =>
      'Who\'s on your network; share Wi-Fi with guests';

  @override
  String get onboardingTourOperationsLabel => 'Tools';

  @override
  String get onboardingTourOperationsDesc =>
      'Speed test, coverage, security and expert tools';

  @override
  String get onboardingContextTitle => 'Where will you use Torcav?';

  @override
  String get onboardingContextBody =>
      'This shapes how strict the security score is when we can\'t tell on our own. You can change it any time, and it can be overridden per network later.';

  @override
  String get onboardingContextHomeTitle => 'Mostly my own home / office';

  @override
  String get onboardingContextHomeBody =>
      'Strict scoring. Any unexpected change in encryption or new devices on the LAN gets flagged loudly.';

  @override
  String get onboardingContextPublicTitle => 'Mostly cafés / hotels / airports';

  @override
  String get onboardingContextPublicBody =>
      'Relaxed scoring on encryption (these networks are often open) but heightened sensitivity to lure SSIDs and evil-twin patterns. Active LAN scanning is suppressed by default.';

  @override
  String get onboardingContextGuestTitle => 'Mostly guest / shared networks';

  @override
  String get onboardingContextGuestBody =>
      'Same Wi-Fi as friends, family, or coworkers. Drift is expected; we don\'t alert on every new device.';

  @override
  String get onboardingContextUnknownTitle => 'Not sure yet';

  @override
  String get onboardingContextUnknownBody =>
      'No strong default. We\'ll guess from each network\'s fingerprint and let you correct it.';

  @override
  String get onboardingDoneTitle => 'All set';

  @override
  String get onboardingDoneBody =>
      'Torcav is a privacy-first network assistant. It provides safe network diagnostics and hardening tools for networks you own or are authorized to assess. No data is collected or transmitted externally.';

  @override
  String get onboardingAcceptPrefix => 'I have read and accept the ';

  @override
  String get onboardingTosLink => 'Terms of Service';

  @override
  String get onboardingAcceptAnd => ' and ';

  @override
  String get onboardingPrivacyLink => 'Privacy policy';

  @override
  String get onboardingAcceptSuffix => '.';

  @override
  String get onboardingConfirmPermission =>
      'I confirm I have permission to scan the networks I will analyze.';

  @override
  String get onboardingConfirmAge => 'I confirm I am 13 years of age or older.';

  @override
  String get appTitle => 'Torcav';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get noSecurityFindings => 'No security findings detected.';

  @override
  String get resetToInferred => 'Reset to inferred';

  @override
  String get internetSlowQuestion => 'Is internet slow?';

  @override
  String get securityAlertsTitle => 'Security alerts';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get clearAll => 'Clear all';

  @override
  String get eventsRetentionInfo =>
      'Events are retained for 30 days. Swipe left to dismiss.';

  @override
  String get allSystemsClear => 'All systems clear';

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
  String get networkAuditConsentTitle => 'Network audit consent';

  @override
  String get networkAuditConsentDesc =>
      'Active network scanning generates traffic to identify devices and services. This may be flagged by network security systems.';

  @override
  String get consentScanNodes => 'Scan local network for active nodes';

  @override
  String get consentFingerprint => 'Fingerprint open services and OS';

  @override
  String get consentIdentifyVulns => 'Identify potential vulnerabilities';

  @override
  String get consentConfirmAuth =>
      'Confirm you have authorization for this network';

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
  String get speedDoctorLongDesc =>
      'Runs signal, channel, speed and DNS probes in ~30 seconds and tells you which link in the chain is the bottleneck.';

  @override
  String get startDiagnosis => 'Start diagnosis';

  @override
  String speedDoctorDataCostKnown(int megabytes) {
    return 'This diagnosis uses about $megabytes MB — based on your last measured speed. Prefer Wi-Fi so it does not come out of a mobile allowance.';
  }

  @override
  String speedDoctorDataCostUnknown(int megabytes) {
    return 'This diagnosis runs 10 s of download and 10 s of upload; the data it uses scales with your link speed — about $megabytes MB on a 100 Mbps connection. Prefer Wi-Fi so it does not come out of a mobile allowance.';
  }

  @override
  String get evidenceLabel => 'Evidence';

  @override
  String get runAgain => 'Run again';

  @override
  String get aboutSpeedDoctorTitle => 'About speed Doctor';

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
  String get backgroundMonitoringLabel => 'Background monitoring';

  @override
  String get backgroundMonitoringDesc =>
      'While the app is closed, checks your connection about every 30 minutes: you get a notification if Wi-Fi loses the internet or the modem\'s DNS stops answering. Android may delay checks to save battery.';

  @override
  String get portScanTimeoutLabel => 'Port scan timeout';

  @override
  String get privacyAndDataLabel => 'Privacy & data';

  @override
  String get dataRetentionLabel => 'Data retention';

  @override
  String get scanHistoryRetentionLabel => 'Scan history';

  @override
  String get speedTestsRetentionLabel => 'Speed tests';

  @override
  String get securityEventsRetentionLabel => 'Security events';

  @override
  String get replayOnboardingLabel => 'Replay onboarding';

  @override
  String get replayOnboardingDesc => 'View the welcome tour again.';

  @override
  String get wipeAllDataLabel => 'Wipe all local data';

  @override
  String get wipeAllDataDesc =>
      'Deletes all scan history, speed tests, security events and channel ratings from this device.';

  @override
  String get aboutLabel => 'About';

  @override
  String get legalDisclaimerTitle => 'Legal disclaimer';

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
  String get transparentSignalAnalysisTitle => 'Transparent signal analysis';

  @override
  String get transparentSignalAnalysisDesc =>
      'Advanced spectrum analysis for security auditing. Local processing only.';

  @override
  String get cachedResultsWarning =>
      'Showing cached results — Android limits scan frequency. Wait ~30 s and refresh for live data.';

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
  String get lightLabel => 'Light';

  @override
  String get darkLabel => 'Dark';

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
  String get dnsLeakDetectedTitle => 'DNS leak detected';

  @override
  String get dnsLeakDetectedDesc =>
      'Your DNS queries are leaking outside the expected resolver, potentially exposing your browsing activity to your ISP or third parties.';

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
  String get dnsLeakRecommendation =>
      'Configure a trusted DNS resolver (e.g. 1.1.1.1 or 9.9.9.9) and enable DNS-over-HTTPS (DoH) or DNS-over-TLS (DoT).';

  @override
  String get dnsHijackingRecommendation =>
      'Switch to a VPN immediately. Your DNS queries are being tampered with.';

  @override
  String get dnsConfigRecommendation =>
      'Review your DNS settings and consider switching to a privacy-focused DNS provider.';

  @override
  String openNetworksNearbyTitle(int count) {
    return '$count Open Network(s) Nearby';
  }

  @override
  String openNetworksNearbyDesc(int count) {
    return 'Detected $count unencrypted network(s) in range. Open networks are trivially sniffable.';
  }

  @override
  String wpsEnabledNearbyTitle(int count) {
    return '$count Network(s) with WPS Enabled';
  }

  @override
  String wpsEnabledNearbyDesc(int count) {
    return 'WPS is enabled on $count nearby network(s). WPS PIN can be brute-forced, bypassing the Wi-Fi password entirely.';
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
  String get pingStabilizerConsentTitle => 'Activate ping stabilizer';

  @override
  String get pingStabilizerConsentDesc =>
      'A local on-device VPN tunnel will be set up to measure your jitter and route DNS for stable gaming/streaming.';

  @override
  String get pingStabilizerConsentRouting =>
      'Traffic stays on your device. Nothing is sent to a remote server.';

  @override
  String get pingStabilizerConsentDns =>
      'Only DNS queries are redirected; other packets pass through unchanged.';

  @override
  String get pingStabilizerConsentControl =>
      'You can stop the tunnel at any time from this screen or the notification.';

  @override
  String get pingStabilizerConsentAction => 'Start stabilizer';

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
      'Torcav is built on the principle of \"Privacy by Default\". Almost every byte stays on your device — no accounts, no cloud sync, no analytics, no advertising. A handful of features connect to public technical endpoints (Cloudflare, Google\'s captive-portal probe, public DNS resolvers) — those see only your IP, never any Torcav-internal identifier. You can wipe every persisted record with one tap.';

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
      'Android requires the location permission to enable Wi-Fi scanning. Torcav uses it strictly for that — we do not read GPS coordinates and we do not track movement. Only if you turn on the optional access-point watch does it ask for “all the time”, so the background check can see which access point you are on.';

  @override
  String get privacySensorsTitle => 'Sensors & heatmap';

  @override
  String get privacySensorsBody =>
      'Activity recognition + IMU/barometer are used during heatmap surveys to map signal strength to your relative path (origin = scan start). GPS is not used.';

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
      'Speed Doctor and the speed test page run 10 seconds of download and 10 seconds of upload against speed.cloudflare.com; the data used scales with your link speed (about 250 MB on 100 Mbps, several times that on a gigabit line). Cloudflare sees your IP — no Torcav identifier or telemetry is attached.';

  @override
  String get privacyDnsProbesTitle => 'Public DNS probes';

  @override
  String get privacyDnsProbesBody =>
      '1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS and AdGuard are queried for DNS benchmark and leak detection; the background check asks 1.1.1.1 only when your modem\'s DNS does not answer. They see standard DNS queries for well-known names such as google.com and cloudflare.com (no user identifiers).';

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
  String get privacyEffectiveDate => 'Effective 2026-05-08 • version 1.0';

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
      'WPS lets attackers bypass your Wi-Fi password in hours. Turn it off.';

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
  String get exportLocalDataTitle => 'Export local data';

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
  String get heatmapSettingsTitle => 'Heatmap settings';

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
  String get howPingStabilizerWorksTitle => 'How Ping Stabilizer works';

  @override
  String get stabilizerExplainerSubtitle =>
      'On-device, no remote servers, free.';

  @override
  String get whatItDoesTitle => 'What it does';

  @override
  String get whatItDoesBullet1 =>
      'Establishes a local VPN tunnel on your device — no traffic leaves through any third-party server.';

  @override
  String get whatItDoesBullet2 =>
      'Routes DNS queries to the fastest resolver (1.1.1.1, 8.8.8.8, 9.9.9.9, …) measured live.';

  @override
  String get whatItDoesBullet3 =>
      'Watches latency / jitter every second and warns you when a spike persists, with what you can do about it.';

  @override
  String get whatItDoesBullet4 =>
      'Uses an EWMA filter (recent samples weighted heavier) so it reacts to real degradation, not single-packet noise.';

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
      'Only one VPN can run at a time. If you have another VPN app connected, this will refuse to start.';

  @override
  String get risksBullet3 =>
      'A persistent live notification (current ping + Stop button) stays in the shade while the tunnel runs — that is your in-game HUD; do not swipe it away.';

  @override
  String get risksBullet4 =>
      'On Xiaomi/MIUI, OnePlus/OxygenOS and similar skins, you may need to allow Torcav under Settings → Notifications and Settings → Battery → No restrictions, or the OS will silently hide the notification.';

  @override
  String get risksBullet5 =>
      'DNS auto-switch will change which resolver answers your queries while the tunnel is on. That switch reverts when you stop the stabilizer.';

  @override
  String get risksBullet6 =>
      'Battery use is small (~3-5%/hr in our tests) but non-zero — turn it off when you\'re done playing.';

  @override
  String get shieldIntegrityLabel => 'Shield integrity';

  @override
  String get activeThreatsLabel => 'Active threats';

  @override
  String get shieldStatusOptimal => 'Optimal';

  @override
  String get shieldStatusWarning => 'Warning';

  @override
  String get shieldStatusCritical => 'Critical';

  @override
  String get securityScoreLabel => 'Security score';

  @override
  String get systemStatusLabel => 'System status';

  @override
  String get scanningAllCaps => 'Scanning';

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
      'No encryption detected. All traffic can be sniffed in plaintext.';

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
      'Wi-Fi Protected Setup (WPS) is enabled. The WPS PIN mode can be brute-forced in hours, bypassing any password.';

  @override
  String get rule_wifi_wps_enabled_rec =>
      'Disable WPS in your router admin panel. Use WPA2/WPA3 passphrase only.';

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
      'A nearby access point shares this SSID but its fingerprint doesn\'t match — that\'s the pattern an attacker uses to impersonate a real Wi-Fi.';

  @override
  String get rule_wifi_suspicious_sibling_ap_rec =>
      'Don\'t enter passwords on this network until you\'ve verified the BSSID on the back of your router.';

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
      'This access point no longer matches the fingerprint you previously trusted.';

  @override
  String get rule_trusted_baseline_drift_rec =>
      'Re-validate the router configuration and only re-trust if the change was intentional.';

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
  String get outOf100Label => '/100';

  @override
  String get networkLabel => 'Network';

  @override
  String get noActivityYet => 'No activity yet';

  @override
  String get runFirstScanDesc =>
      'Run your first scan to populate the timeline.';

  @override
  String get networkContextTitle => 'Network context';

  @override
  String get networkContextHomeDesc =>
      'Your home, office, or known router. Strict standards apply.';

  @override
  String get networkContextPublicDesc =>
      'Café, hotel, airport, or open hotspot. VPN/HTTPS strongly advised.';

  @override
  String get networkContextGuestDesc =>
      'Guest segment of a known network. Natural drift expected.';

  @override
  String get networkContextUnknownDesc =>
      'Let Torcav infer the context from passive signals.';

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
  String networksWithCount(int count) {
    return 'Networks ($count)';
  }

  @override
  String signalStability(String stability) {
    return 'Stability $stability';
  }

  @override
  String get metricSignal => 'Signal';

  @override
  String get metricScoreTrend => 'Score trend';

  @override
  String get metricChannels => 'Channels';

  @override
  String get metricNewDevices => 'New devices';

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
  String get packetLossLabel => 'Packet loss';

  @override
  String get loadedLatencyLabel => 'Loaded latency';

  @override
  String get clearHistoryTooltip => 'Clear all history';

  @override
  String get whatIsThisSection => 'What is this?';

  @override
  String get whyItMattersSection => 'Why it matters';

  @override
  String get covShort => 'COV';

  @override
  String get sigShort => 'SIG';

  @override
  String get motShort => 'MOT';

  @override
  String get wifiShort => 'Wi-Fi';

  @override
  String get camShort => 'CAM';

  @override
  String get discardSurveyTooltip => 'Discard survey';

  @override
  String get finishReviewTooltip => 'Finish & review';

  @override
  String get noDataAtLocation => 'No data at this location';

  @override
  String get rssiLabel => 'RSSI';

  @override
  String get statusLabel => 'Status';

  @override
  String get floorLabel => 'Floor';

  @override
  String get positionLabel => 'Position';

  @override
  String get samplesLabel => 'Samples';

  @override
  String get capturedLabel => 'Captured';

  @override
  String get heatmapPermissionsTitle => 'Heatmap permissions';

  @override
  String get realignCompassTooltip => 'Realign compass';

  @override
  String get exportCsvLabel => 'Export CSV';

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
  String get scanPortsCaps => 'Scan ports';

  @override
  String get noOpenPortsFound => 'No open ports found';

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
  String get severityHigh => 'High';

  @override
  String get severityMed => 'Med';

  @override
  String get severityLow => 'Low';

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
  String get primaryCauseIspSlowTitle => 'ISP throughput limit';

  @override
  String get primaryCauseIspSlowDesc =>
      'Your Wi-Fi link is healthy but the download speed is low. The bottleneck is most likely your internet plan or upstream provider.';

  @override
  String get primaryCauseSlowDnsTitle => 'Slow DNS';

  @override
  String get primaryCauseSlowDnsDesc =>
      'Names take too long to resolve. Switching DNS provider or enabling DoH/DoT typically removes the delay.';

  @override
  String get primaryCauseHealthyTitle => 'Network healthy';

  @override
  String get primaryCauseHealthyDesc =>
      'No bottleneck reached an alert threshold. Your link looks fine right now.';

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
  String get surveyComplete => 'Survey complete';

  @override
  String get coverage => 'Coverage';

  @override
  String get blindSpots => 'Blind spots';

  @override
  String get saveAndFinish => 'Save & finish';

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
  String get heatmapPageTitle => 'Home plan + Wi-Fi heatmap';

  @override
  String get heatmapPageSubtitle => 'Outline, coverage, and weak zones';

  @override
  String get heatmapHistoryTooltip => 'Open saved surveys';

  @override
  String get heatmapThemeToggleTooltip => 'Toggle view (Blueprint / Neon)';

  @override
  String get heatmapSamplesShort => 'samples';

  @override
  String get heatmapRestartSurvey => 'Restart survey';

  @override
  String get heatmapRenameSurvey => 'Rename survey';

  @override
  String get heatmapShareHeatmap => 'Share heatmap';

  @override
  String get heatmapRenameDialogTitle => 'Rename survey';

  @override
  String get heatmapSave => 'Save';

  @override
  String get heatmapShareSubject => 'My Torcav AR Wi-Fi scan';

  @override
  String get heatmapShareText =>
      'I just mapped my home Wi-Fi with Torcav! Check out the dead zones. Find out why your internet is slow and download Torcav today: torcav.com';

  @override
  String get heatmapSamplesLabel => 'Samples';

  @override
  String get heatmapAvgSignalLabel => 'Avg signal';

  @override
  String get heatmapNotAvailable => 'Not ready';

  @override
  String get heatmapNoSurveyYetTitle => 'Start a survey';

  @override
  String get heatmapNoSurveyYetBody =>
      'Start a walkthrough first. The result view will then show the outline and heatmap together.';

  @override
  String get heatmapWalkToBeginTitle => 'Start walking';

  @override
  String get heatmapWalkToBeginBody =>
      'The trail and signal points appear as you take a few steps in each room.';

  @override
  String get heatmapStartSurvey => 'Start survey';

  @override
  String get heatmapNewSurveyDialogTitle => 'New survey';

  @override
  String heatmapDefaultSessionName(String time) {
    return 'Survey $time';
  }

  @override
  String get heatmapSessionNameField => 'Survey name';

  @override
  String get heatmapNewSurveyHint =>
      'Once the survey starts, signal samples are added automatically as you move. Switch to AR if you want a stronger room outline.';

  @override
  String get heatmapSavedSurveysTitle => 'Saved surveys';

  @override
  String get heatmapNoSavedSurveys => 'No saved surveys yet.';

  @override
  String heatmapSavedSurveySubtitle(int samples, int weak, String timestamp) {
    return '$samples samples · $weak weak zones · $timestamp';
  }

  @override
  String get heatmapDeleteSurveyTooltip => 'Delete survey';

  @override
  String channelShort(int channel) {
    return 'CH $channel';
  }

  @override
  String get langEnglish => 'English';

  @override
  String get langTurkish => 'Türkçe';

  @override
  String get langKurdish => 'Kurdî';

  @override
  String get langGerman => 'Deutsch';

  @override
  String get startNowCaps => 'Start';

  @override
  String get howToFixSection => 'How to fix';

  @override
  String get endSurveyDialogTitle => 'End survey?';

  @override
  String get endSurveyDialogBody =>
      'Your current survey data will be lost if you discard it. Save or Discard?';

  @override
  String get endSurveyReviewBody => 'Exit session review?';

  @override
  String get discardAction => 'Discard';

  @override
  String get exitAction => 'Exit';

  @override
  String get continueAction => 'Continue';

  @override
  String get discardSurveyDialogTitle => 'Discard survey?';

  @override
  String get discardSurveyDialogBody =>
      'All recorded data for this session will be permanently deleted.';

  @override
  String get autoSamplingDistance => 'Auto-sampling Distance';

  @override
  String get appearanceLabel => 'Appearance';

  @override
  String get clearHistoryAction => 'Clear history';

  @override
  String get dataUsageWarningTitle => 'Data usage warning';

  @override
  String get dataUsageWarningBody =>
      'This speed test downloads ~300–500 MB of data. If you are on a mobile/metered connection this may incur charges or consume your data allowance.';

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
      'Noticeable lag. Video calls and gaming may feel sluggish. Try moving closer to your router.';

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
      'Stable enough for calls and streaming. Minor variation is normal on Wi-Fi.';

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
      'Very limited. Consider moving closer to your router or checking for interference.';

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
  String get packetLossPerfectTitle => 'Packet loss: 0% — perfect';

  @override
  String packetLossMinimalTitle(String pct) {
    return 'Packet Loss: $pct% — Minimal';
  }

  @override
  String packetLossHighTitle(String pct) {
    return 'Packet Loss: $pct% — High';
  }

  @override
  String get packetLossPerfectBody =>
      'Solid connection. No data packets were lost during the assessment.';

  @override
  String get packetLossMinimalBody =>
      'Very minor loss. Likely unnoticeable for most activities.';

  @override
  String get packetLossHighBody =>
      'Data is being dropped. This causes stuttering in calls and gaming. Check for Wi-Fi interference.';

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
  String get wipeAllDialogTitle => 'Wipe all data';

  @override
  String get wipeAllDialogBody =>
      'This will permanently delete all local scan history, speed test records, security events, channel ratings and in-memory snapshots. This action cannot be undone.';

  @override
  String get wipeAllAction => 'Wipe all';

  @override
  String get allDataWiped => 'All local data wiped.';

  @override
  String get systemDefault => 'System default';

  @override
  String portScanTimeoutMs(int ms) {
    return '$ms ms';
  }

  @override
  String get legendAndNodes => 'Legend & nodes';

  @override
  String get legendGateway => 'Gateway';

  @override
  String get legendGatewayDesc => 'Central network entry point';

  @override
  String get legendAccessPoint => 'Access point';

  @override
  String get legendAccessPointDesc => 'WiFi signal distributor';

  @override
  String get legendMobile => 'Mobile';

  @override
  String get legendMobileDesc => 'Personal handheld devices';

  @override
  String get legendIot => 'IoT';

  @override
  String get legendIotDesc => 'Smart home & sensors';

  @override
  String get legendDevice => 'Device';

  @override
  String get legendDeviceDesc => 'Computers, TVs, etc.';

  @override
  String get surveyStageStandby => 'Standby';

  @override
  String get surveyStageInitializing => 'Initializing';

  @override
  String get surveyStageSweepRooms => 'Sweep rooms';

  @override
  String get surveyStageWeakZone => 'Weak zone';

  @override
  String get surveyStageWrapUp => 'Wrap up';

  @override
  String get surveyStageReview => 'Review';

  @override
  String get connectionTypesHeader => 'Connection types';

  @override
  String get connTypeSolidLineLabel => 'Solid line (blue)';

  @override
  String get connTypeSolidLineDesc => 'High-speed wired Ethernet connection';

  @override
  String get connTypeGradientLabel => 'Glowing gradient (cyan)';

  @override
  String get connTypeGradientDesc => 'Wireless WiFi connection';

  @override
  String get connTypePulsingLabel => 'Pulsing data point';

  @override
  String get connTypePulsingDesc => 'Active traffic detected on the link';

  @override
  String get uploadLabel => 'Upload';

  @override
  String get downloadLabel => 'Download';

  @override
  String get speedTestSemanticsIdle => 'Speed test gauge. Tap to start.';

  @override
  String speedTestSemanticsRunning(String mbps) {
    return 'Speed test running — $mbps Mbps download. Tap to stop.';
  }

  @override
  String speedTestSemanticsComplete(String dl, String ul) {
    return 'Speed test complete — $dl Mbps download, $ul Mbps upload.';
  }

  @override
  String get measurementLockedTitle => 'Measurement locked';

  @override
  String get measurementLockNoWifi =>
      'Connect to a Wi-Fi network to lock the survey target.';

  @override
  String measurementLockReconnect(String bssid) {
    return 'Reconnect to $bssid to resume sampling.';
  }

  @override
  String get waitingForSignalTitle => 'Waiting for fresh signal';

  @override
  String get waitingForSignalBody =>
      'RSSI is older than 3 seconds. Walk briefly or hold position for a new scan.';

  @override
  String get signalDroppedTitle => 'Signal dropped';

  @override
  String get signalDroppedBody =>
      'Wi-Fi signal is below -85dBm. Move closer to the Access Point.';

  @override
  String get compassDriftTitle => 'Compass drift detected';

  @override
  String get measurementLockMagnetic =>
      'Magnetic interference found. Walk in a figure-8 or tap Realign.';

  @override
  String get placeSurveyOriginTitle => 'Place survey origin';

  @override
  String get measurementLockAnchor =>
      'Tap a detected plane to anchor the AR survey before recording points.';

  @override
  String get trackingLostTitle => 'Tracking lost';

  @override
  String get measurementLockTracking =>
      'Motion tracking is unavailable. Move slowly until tracking returns.';

  @override
  String get readyBannerTapFinish => 'Tap to finish scan';

  @override
  String get ssidChipLock => 'Lock';

  @override
  String get ssidChipHold => 'Hold';

  @override
  String get guidanceStageIdle => 'Idle';

  @override
  String get guidanceStageInitializing => 'Initializing';

  @override
  String get guidanceStageMappingSignal => 'Mapping signal';

  @override
  String get guidanceStageScanningWeakZones => 'Scanning weak zones';

  @override
  String get guidanceStageReadyToFinish => 'Ready to Finish';

  @override
  String get guidanceStageReviewing => 'Reviewing';

  @override
  String get signalProbeHint =>
      'Try tapping closer to a captured signal point.';

  @override
  String get wifiSecurityOpen => 'Open';

  @override
  String get newSessionPermissionsBody =>
      'To generate accurate heatmaps and map your network coverage, Torcav requires access to certain device features:';

  @override
  String get newSessionPermLocation =>
      'Location (to map signal to coordinates)';

  @override
  String get newSessionPermCamera =>
      'Camera (optional, for visual mapping features)';

  @override
  String get reportsMacMaskDesc =>
      'Masks last 3 octets (XX:XX:XX) before export';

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
  String get tapToStart => 'Tap to start';

  @override
  String get tapToStop => 'Tap to stop';

  @override
  String get liveWifi => 'Live Wi-Fi';

  @override
  String get signalProbeTitle => 'Signal probe';

  @override
  String get statusOptimal => 'Optimal';

  @override
  String get statusFair => 'Fair';

  @override
  String get statusCritical => 'Critical';

  @override
  String daysCount(int count) {
    return '${count}d';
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
      'Move closer to the router or to a less obstructed spot.';

  @override
  String get sdWeakSignalHowToFix2 =>
      'Add a mesh node / Wi-Fi extender in this area.';

  @override
  String get sdWeakSignalHowToFix3 =>
      'If your router supports 5 GHz or 6 GHz on this SSID, use that band when you are in line-of-sight of it.';

  @override
  String get sdWeakSignalHowToFix4 =>
      'Check that the router is not buried inside a cabinet, behind a TV, or next to a microwave.';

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
      'Open the router admin page and switch the Wi-Fi channel manually (Channel Rating in the app suggests the cleanest one).';

  @override
  String get sdCrowdedChannelHowToFix2 =>
      'On 2.4 GHz, prefer channels 1 / 6 / 11 — they do not overlap.';

  @override
  String get sdCrowdedChannelHowToFix3 =>
      'If your router supports 5 GHz or 6 GHz, move the device to that band: there are far more clean channels available.';

  @override
  String get sdCrowdedChannelHowToFix4 =>
      'For dual-band routers, give each band its own SSID so devices stop flipping back to a crowded 2.4 GHz channel.';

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
      'Enable QoS / SQM (sometimes called \"Smart Queue Management\" or \"Adaptive QoS\") in your router admin page.';

  @override
  String get sdBufferbloatHowToFix2 =>
      'Update the router firmware — modern firmware ships better queue discipline by default.';

  @override
  String get sdBufferbloatHowToFix3 =>
      'If the router is many years old and lacks SQM, replacing it with a recent model is often the only real fix.';

  @override
  String get sdBufferbloatHowToFix4 =>
      'Cap upload bandwidth in the router slightly below your real plan (e.g. 90%) so the queue lives on the router, not at the ISP.';

  @override
  String sdBufferbloatEstimate(String reduction) {
    return 'Estimated gain: about −$reduction ms loaded latency. Calls and gaming will feel responsive even during large downloads.';
  }

  @override
  String get sdIspSlowWhatIs =>
      'Your Wi-Fi link is healthy and the radio could carry far more than what is actually flowing through it. The bottleneck sits upstream of the router.';

  @override
  String get sdIspSlowWhyItMatters =>
      'No amount of router or Wi-Fi tuning will help — the link from your ISP to the router is the ceiling. Treat this as data for a plan-upgrade or support call, not as a Wi-Fi problem.';

  @override
  String get sdIspSlowHowToFix1 =>
      'Re-run the test with a wired Ethernet cable to confirm the radio is not at fault.';

  @override
  String get sdIspSlowHowToFix2 =>
      'Check the ISP plan you are paying for — the test result should match it within ~80% on a good day.';

  @override
  String get sdIspSlowHowToFix3 =>
      'Try at different times of day. If only evenings are slow, the ISP segment may be congested.';

  @override
  String get sdIspSlowHowToFix4 =>
      'If the result is consistently far below your plan, contact the ISP with the speed test output.';

  @override
  String sdIspSlowEstimate(String phy, String download) {
    return 'Your Wi-Fi can carry up to ~$phy Mbps; you are currently getting $download Mbps. The gap is upstream of the router.';
  }

  @override
  String get sdSlowDnsWhatIs =>
      'DNS turns names like example.com into the IP addresses your device actually connects to. Every page load fires off a handful of these lookups before any data flows.';

  @override
  String get sdSlowDnsWhyItMatters =>
      'Slow DNS does not lower your download speed — it adds a delay at the start of every connection. The web feels \"laggy\" even when speed tests look fine.';

  @override
  String get sdSlowDnsHowToFix1 =>
      'Switch your device or router DNS to a fast public resolver — 1.1.1.1 (Cloudflare), 8.8.8.8 (Google), or 9.9.9.9 (Quad9).';

  @override
  String get sdSlowDnsHowToFix2 =>
      'Enable DNS-over-HTTPS (DoH) or DNS-over-TLS (DoT) in your OS or browser to also encrypt the lookups.';

  @override
  String get sdSlowDnsHowToFix3 =>
      'If your ISP\'s DNS is slow, set the resolver on the router so the whole household benefits, not just one device.';

  @override
  String sdSlowDnsEstimate(int reduction) {
    return 'Estimated gain: about −$reduction ms per name lookup. Page loads usually feel 5–20% snappier because each page kicks off a dozen lookups.';
  }

  @override
  String get sdHealthyWhatIs =>
      'Speed Doctor checks five things: signal strength, channel congestion, speed-under-load (bufferbloat), download throughput vs Wi-Fi capacity, and DNS resolution time.';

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
  String get stabilizerPacketLossTitle => 'Persistent packet loss';

  @override
  String stabilizerJitterSpikeBody(String threshold, int window) {
    return 'Jitter exceeded $threshold ms for $window samples. The cause is on the network path, not this device: move closer to the router, prefer 5 GHz or cable, and pause large downloads.';
  }

  @override
  String stabilizerFasterDnsBody(String label) {
    return 'A faster DNS ($label) is available.';
  }

  @override
  String stabilizerPacketLossBody(String loss) {
    return 'Packet loss is $loss%. Moving to a stronger network (closer to the router, or cellular) usually helps.';
  }

  @override
  String get connCompareTitle => 'Connection comparison';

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
  String get connCompareInUse => 'in use for data';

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
  String get stabilizerAlertChannelName => 'Stabilizer alerts';

  @override
  String get stabilizerAlertChannelDesc =>
      'Jitter, packet-loss and DNS recommendations from the ping stabilizer.';

  @override
  String get stabilizerHudChannelDesc =>
      'Persistent notification while the on-device ping stabilizer tunnel is active.';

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
  String get callHealthScoreLabel => 'MOS quality score';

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
  String get batteryOptimizationTitle => 'Allow background operation';

  @override
  String get batteryOptimizationBody =>
      'To keep alerts working while the app is closed, Torcav needs to be excluded from battery optimization. Android may otherwise silence monitoring on this device.';

  @override
  String get batteryOptimizationAction => 'Allow';

  @override
  String get batteryOptimizationLater => 'Not now';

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
    return 'CH $channel ($rating)';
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
  String get recommendedActionsTitle => 'Recommended actions';

  @override
  String get ptsLabel => 'pts';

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
  String get speedHubCompareSection =>
      'Paying vs getting · Wi-Fi/mobile comparison';

  @override
  String get speedModeQuickTest => 'Quick test';

  @override
  String get speedModeDiagnose => 'Diagnose';

  @override
  String get opsGroupSecurity => 'Is my network safe?';

  @override
  String get opsGroupSpeed => 'Am I getting the speed?';

  @override
  String opsStatusAlerts(int count) {
    return '$count open alerts';
  }

  @override
  String get opsStatusNoAlerts => 'No open alerts';

  @override
  String opsStatusLastSpeed(String ago, String mbps) {
    return '$ago · ↓ $mbps Mbps';
  }

  @override
  String get opsStatusNeverRun => 'Not run yet';

  @override
  String get opsGroupCoverage => 'How\'s my coverage?';

  @override
  String get opsGroupReports => 'I need evidence';

  @override
  String get opsGroupApp => 'App';

  @override
  String get opsProfileSubtitle => 'Device, network and permission state';

  @override
  String get opsSettingsSubtitle => 'Theme, retention and privacy';

  @override
  String get opsSpeedSubtitle => 'Speed test & slow-internet diagnosis';

  @override
  String get opsSecuritySubtitle => 'Threats, encryption & deep audit';

  @override
  String get opsHeatmapSubtitle => 'Map coverage, find dead zones';

  @override
  String get opsReportsSubtitle => 'Export a network health report';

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
      'DoH encrypts the DNS queries that reveal which sites you visit, hiding them inside ordinary HTTPS web traffic. This stops your internet provider or an attacker on the network from seeing your queries or redirecting you to a fake site. \'Reachable\' means this network allows DoH.';

  @override
  String get dnsInfoDotTitle => 'DNS over TLS (DoT)';

  @override
  String get dnsInfoDotDesc =>
      'DoT also encrypts your DNS queries, but over a separate encrypted channel on port 853. The goal is the same: keeping DNS lookups private. Some networks block port 853 — then you see \'Blocked\' and your device may fall back to unencrypted DNS.';

  @override
  String get dashAdvancedMetrics => 'Advanced metrics';

  @override
  String get dashSectionTools => 'Tools';

  @override
  String get dashHeroOtherIssues => 'Other findings';

  @override
  String get dashSignalLabel => 'Signal';

  @override
  String get dashSsidHidden => 'Network name hidden';

  @override
  String get dashGrantLocationHint =>
      'Allow location access to see the network name';

  @override
  String get dashConnDetailTitle => 'Connection details';

  @override
  String get dashConnDetailCopyHint => 'Tap a value to copy it';

  @override
  String dashValueCopied(String label) {
    return '$label copied';
  }

  @override
  String get dashHeroTopAction => 'Best next move';

  @override
  String get dashHeroSeeFullDiagnosis => 'See full diagnosis';

  @override
  String get dashHeroDisconnectedHint =>
      'Connect to Wi-Fi and I\'ll analyze your network and summarize its health.';

  @override
  String get planSpeedTitle => 'Paying vs getting';

  @override
  String get planSpeedEnterCta => 'Enter plan speed';

  @override
  String get planSpeedSheetHint =>
      'The download speed your internet plan promises (Mbps). You\'ll find it on your ISP contract or invoice.';

  @override
  String get planSpeedPlanLabel => 'Plan';

  @override
  String get planSpeedMeasuredLabel => 'Average';

  @override
  String get planSpeedNoData => 'No measurements yet — run a speed test below.';

  @override
  String planSpeedSamples(int count) {
    return 'average of $count tests';
  }

  @override
  String planSpeedPercentOfPlan(int percent) {
    return '$percent% of your plan';
  }

  @override
  String get planSpeedVerdictDelivering => 'You\'re getting what you pay for.';

  @override
  String get planSpeedVerdictAcceptable =>
      'Somewhat below your plan — worth watching.';

  @override
  String get planSpeedVerdictUnder => 'Well below what you pay for.';

  @override
  String get planSpeedReportCta => 'Prepare ISP report';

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
      'Note: measured over Wi-Fi with the Torcav app. Individual results vary with time of day and in-home conditions; the average over multiple tests is the meaningful figure.';

  @override
  String get scheduledSpeedTestLabel => 'Scheduled speed measurements';

  @override
  String get scheduledSpeedTestDesc =>
      'Measures download speed about twice a day, only on Wi-Fi and never on mobile data. It stops once the speed settles, using from a few MB up to 100 MB per run depending on your line. Builds the paying-vs-getting trend automatically.';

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
  String get openMenuTooltip => 'Open menu';

  @override
  String get closeTooltip => 'Close';

  @override
  String get showPasswordTooltip => 'Show password';

  @override
  String get hidePasswordTooltip => 'Hide password';

  @override
  String get placementTitle => 'Where to put your router';

  @override
  String get placementNoSurvey =>
      'Walk around your space with the survey running so we can suggest where to place your router.';

  @override
  String get placementGoodCoverage =>
      'Coverage looks good — under 5% of the area you walked had a weak signal.';

  @override
  String get placementGoodCoverageDetail =>
      'No router move needed. Re-run the survey if you move the router or add new walls or furniture.';

  @override
  String get placementRelocate =>
      'The weak spots cluster together — try moving the router toward that area.';

  @override
  String get placementRelocateDetail =>
      'Aim for roughly halfway between where the router is now and the centre of the dead zone, away from large metal objects (TVs, microwaves, fridges).';

  @override
  String get placementAddMesh =>
      'Weak spots are spread across several rooms, so moving the router alone will not fix it.';

  @override
  String get placementAddMeshDetail =>
      'Add a mesh node near the centre of the dead zone, in line of sight of your existing router. Two access points fix scattered weak zones in a way relocation cannot.';

  @override
  String placementDeadZoneCount(int dead, int total) {
    return '$dead of $total measurement points were weak';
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
  String get healthDialLan => 'LAN exposure';

  @override
  String get healthHeadlineGreat => 'Your home network is in good shape.';

  @override
  String healthHeadlineFocus(String dial) {
    return '$dial is the area to focus on.';
  }

  @override
  String healthHeadlineAttention(String dial) {
    return '$dial needs attention — see the steps below.';
  }

  @override
  String get healthActionMonthlyRecheck =>
      'Re-run this report monthly so you notice if anything drifts.';

  @override
  String get healthActionWifi =>
      'Move the router higher and away from large metal objects, or add a mesh node where the signal drops.';

  @override
  String get healthActionSecurity =>
      'Open the security center and resolve the flagged findings — the router-hardening wizard walks through the common ones.';

  @override
  String get healthActionInternet =>
      'Run Speed Doctor for a root-cause breakdown: bufferbloat, a crowded channel or an ISP plan limit.';

  @override
  String healthActionLanRisky(String ip, String vendor) {
    return 'The device at $ip ($vendor) is flagged as risky. Open its card in the network scan to see why.';
  }

  @override
  String get healthActionLanCaution =>
      'Several devices have minor exposure. Tap each CAUTION badge in the network scan to review what is open.';

  @override
  String get healthActionShare =>
      'Share this report with whoever maintains the network so the same picture is on record.';

  @override
  String get healthReportShare => 'Share health report';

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
  String a11yNewDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new devices',
      one: '1 new device',
      zero: 'no new devices',
    );
    return '$_temp0';
  }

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
  String a11ySpeedTrendChart(int count, String min, String max, String plan) {
    return 'Speed trend: $count tests between $min and $max megabits, against a $plan megabit plan';
  }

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
  String a11yTopologyGraph(int nodes, int edges) {
    String _temp0 = intl.Intl.pluralLogic(
      nodes,
      locale: localeName,
      other: '$nodes devices',
      one: '1 device',
      zero: 'no devices',
    );
    String _temp1 = intl.Intl.pluralLogic(
      edges,
      locale: localeName,
      other: '$edges links',
      one: '1 link',
      zero: 'no links',
    );
    return 'Network map: $_temp0, $_temp1. The device list below carries the same information as text.';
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
      'While it runs, other apps cannot ping the intercepted resolvers (e.g. 8.8.8.8) and encrypted DNS to them (DoH/DoT) is refused, so browsers fall back to regular DNS.';

  @override
  String get callHealthAdviceSymmetricNat =>
      'Your router uses symmetric NAT, which can force calls through relays. Enabling UPnP on the router, or using mobile data for the call, usually helps.';

  @override
  String get callHealthAdviceJitter =>
      'Call quality is limited by jitter or loss on your connection. Move closer to the router, prefer 5 GHz or cable, and pause large downloads during the call.';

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
  String get opsGroupGuests => 'Having guests?';

  @override
  String get opsWifiShareSubtitle =>
      'Guests join by scanning — no typing the password';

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
  String get statusTitleHealthy => 'All good';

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
  String get statusTitleIspSlow =>
      'You may not be getting the speed you pay for';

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
  String statusMeasured(String metric) {
    return 'Measured: $metric';
  }

  @override
  String get statusFixCta => 'How do I fix it?';

  @override
  String get statusFixCtaSub => 'Step-by-step guide';

  @override
  String get statusSpeedTestCta => 'Run a speed test';

  @override
  String get statusSpeedTestCtaSub => 'About 20 seconds';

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
  String get statusFixShort => 'Fix';

  @override
  String get statusRecheck => 'Check again';

  @override
  String get statusConnectedNetwork => 'Connected network';

  @override
  String get statusRevealSsid => 'Allow to see the network name';

  @override
  String statusHealthScore(int score) {
    return 'Health score $score/100';
  }

  @override
  String get statusExpertDetails => 'Expert details';

  @override
  String get tileSignal => 'Signal';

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
  String get signalCaptionStrong => 'Good reception';

  @override
  String get signalCaptionFair => 'May slow down at times';

  @override
  String get signalCaptionWeak => 'Speed may drop';

  @override
  String get speedGood => 'Good';

  @override
  String get speedLow => 'Low';

  @override
  String get speedVeryLow => 'Very low';

  @override
  String get speedNotMeasured => 'Not measured';

  @override
  String speedCaptionVsPlan(int pct) {
    return '$pct% of your plan';
  }

  @override
  String get speedCaptionRunTest => 'Tap to test';

  @override
  String get securityCaptionNoAlerts => 'No alerts';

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
  String get securityCaptionUnknown => 'Not checked yet';

  @override
  String get connCompareBasis =>
      'Compared by signal strength, not by a speed test.';

  @override
  String get fixGuideLabel => 'Fix guide';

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
  String get fixWhatHappened => 'What happened?';

  @override
  String get fixStepsTitle => 'Steps · tap the ones you\'ve done';

  @override
  String fixStepsProgress(int done, int total) {
    return '$done / $total steps';
  }

  @override
  String get fixOpenRouterPage => 'Open the router page';

  @override
  String fixRecommendedChannel(int channel) {
    return 'Recommended channel: $channel';
  }

  @override
  String get fixOpenDnsOptimizer => 'Change DNS on this phone';

  @override
  String get fixOpenPlanReport => 'Open the provider report';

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
  String get expertViewTitle => 'Expert view';

  @override
  String get expertViewSubtitle =>
      'Shows raw values (dBm, channel, IP) and the expert tools.';

  @override
  String get toolsExpertGroup => 'Expert tools';

  @override
  String get toolsExpertHint =>
      'Turn on the expert view to see more tools and raw values.';

  @override
  String get toolsNearbyNetworks => 'Nearby Wi-Fi networks';

  @override
  String get toolsNearbyNetworksSubtitle =>
      'Live signal, channel and security type';

  @override
  String get settingsPlanSpeed => 'My plan speed';

  @override
  String get settingsPlanSpeedDesc =>
      'We use it to tell you whether you get what you pay for.';

  @override
  String get settingsPlanSpeedNotSet => 'Not set';

  @override
  String get settingsAdvanced => 'Advanced';

  @override
  String get settingsAdvancedSubtitle =>
      'Scanning, deep scan and other details';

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
}
