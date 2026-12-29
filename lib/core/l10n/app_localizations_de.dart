// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get deviceTypeRouterGateway => 'Router/Gateway';

  @override
  String get deviceTypeAccessPoint => 'Access Point';

  @override
  String get deviceTypeDesktop => 'Desktop';

  @override
  String get deviceTypeLaptop => 'Laptop';

  @override
  String get deviceTypeMobileDevice => 'Handy';

  @override
  String get deviceTypeTablet => 'Tablet';

  @override
  String get deviceTypeSmartTV => 'Fernseher';

  @override
  String get deviceTypeNASStorage => 'NAS/Speicher';

  @override
  String get deviceTypeGameConsole => 'Spielkonsole';

  @override
  String get deviceTypeIPCamera => 'IP-Kamera';

  @override
  String get deviceTypeSmartSpeaker => 'Smart Speaker';

  @override
  String get deviceTypeServer => 'Server';

  @override
  String get deviceTypeUnknown => 'Unbekannt';

  @override
  String get notificationOpenAction => 'Benachrichtigung öffnen';

  @override
  String get quickScan => 'Schnellscan';

  @override
  String get deepScan => 'Tiefenscan';

  @override
  String get scanModesTitle => 'Scan-Modi';

  @override
  String get scanModesInfo =>
      'Der Schnellscan hört auf Broadcasts. Der Tiefenscan sucht aktiv nach Netzwerken.';

  @override
  String get readyToScan => 'Bereit zum Scannen';

  @override
  String get noSignalsDetected => 'Keine Signale erkannt';

  @override
  String get compareWithPreviousScan => 'Mit vorigem Scan vergleichen';

  @override
  String networksCount(int count) {
    return '$count Netze';
  }

  @override
  String filteredNetworksCount(int count, int total) {
    return '$count von $total Netzen';
  }

  @override
  String get securityAlertsTooltip => 'Sicherheitswarnungen anzeigen';

  @override
  String get livePulse => 'Messwerte';

  @override
  String get networkLogs => 'Netzwerk-Logs';

  @override
  String get ipLabel => 'IP';

  @override
  String get gatewayLabel => 'Gateway';

  @override
  String get noSnapshotAvailable =>
      'Noch kein Scan. Öffne zuerst Netze in der Nähe.';

  @override
  String get scanComparisonTitle => 'Scan-Vergleich';

  @override
  String get comparisonNeedsTwoScans =>
      'Der Vergleich erfordert mindestens 2 Scans.\n\nFühren Sie einen weiteren Scan durch, um Änderungen zu sehen.';

  @override
  String get noChangesDetected =>
      'Keine Änderungen zwischen den letzten beiden Scans erkannt.';

  @override
  String newNetworksCountLabel(int count) {
    return 'NEU ($count)';
  }

  @override
  String goneNetworksCountLabel(int count) {
    return 'ENTFERNT ($count)';
  }

  @override
  String changedNetworksCountLabel(int count) {
    return 'GEÄNDERT ($count)';
  }

  @override
  String get hiddenLabel => '[Versteckt]';

  @override
  String channelLabel(int channel) {
    return 'CH $channel';
  }

  @override
  String get securityLabel => 'Sicherheit';

  @override
  String get initiatingSpectrumScan => 'Netze in der Nähe werden geprüft...';

  @override
  String get broadcastingProbeRequests => 'Probe-Anfragen werden gesendet...';

  @override
  String get noRadiosInRange => 'Keine Funkgeräte in Reichweite';

  @override
  String get noNetworksMatchFilter =>
      'Keine Netzwerke entsprechen Ihrem Filter';

  @override
  String get searchSsidBssidVendor => 'Netz suchen';

  @override
  String sortPrefix(String option) {
    return 'Sortieren: $option';
  }

  @override
  String get bandAll => 'Alle Bänder';

  @override
  String get sortSignal => 'Signal';

  @override
  String get sortName => 'Name';

  @override
  String get sortChannel => 'Kanal';

  @override
  String get sortSecurity => 'Sicherheit';

  @override
  String get sortByTitle => 'Sortieren nach';

  @override
  String recommendationTip(String channels, String band) {
    return 'Optimale Kanäle auf $band: $channels';
  }

  @override
  String get channelInterferenceTitle => 'Kanalstörungen';

  @override
  String get networksLabel => 'Netzwerke';

  @override
  String openCount(int count) {
    return '$count OFFEN';
  }

  @override
  String get interfaceLabel => 'Schnittstelle';

  @override
  String bandwidthLabel(int width) {
    return '$width MHz';
  }

  @override
  String get wifiStandardLegacy => 'Wi-Fi (veraltet)';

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
  String get deviceTypePrinterIoT => 'Drucker oder Smart-Home-Gerät';

  @override
  String get vendorAndroidRestricted => 'Android-Gerät (eingeschränkt)';

  @override
  String get vendorAndroidLimited => 'Unbekannt (Android-Limit)';

  @override
  String frequencyLabel(int freq) {
    return '$freq MHz';
  }

  @override
  String get reportsTitle => 'Berichte';

  @override
  String get saveReportDialog => 'Bericht speichern';

  @override
  String get errorLabel => 'Fehler';

  @override
  String get savePdfReportDialog => 'PDF-Bericht speichern';

  @override
  String get scanning => 'Scannen...';

  @override
  String get intelligenceReportTitle => 'Scan-Übersicht';

  @override
  String get discoveredEndpointsTitle => 'Gefundene Geräte';

  @override
  String newDeviceFound(String ip) {
    return '1 neues Gerät: $ip';
  }

  @override
  String newDevicesFound(int count) {
    return '$count neue Geräte in Ihrem Netzwerk';
  }

  @override
  String get targetSubnet => 'Ziel-IP / Subnetz';

  @override
  String get scanAllCaps => 'Scannen';

  @override
  String get refreshScanTooltip => 'Scan aktualisieren';

  @override
  String get band24Ghz => '2,4 GHz';

  @override
  String get band5Ghz => '5 GHz';

  @override
  String get band6Ghz => '6 GHz';

  @override
  String get no24GhzChannels => 'Keine 2,4-GHz-Kanäle gefunden.';

  @override
  String get no5GhzChannels => 'Keine 5-GHz-Kanäle gefunden.';

  @override
  String get no6GhzChannels => 'Keine 6-GHz-Kanäle gefunden.';

  @override
  String get analyzing => 'Analysieren...';

  @override
  String get runScanFirst =>
      'Führen Sie zuerst einen Scan durch, um die Netzwerkkarte zu erstellen';

  @override
  String get retry => 'Wiederholen';

  @override
  String get thisDevice => 'Dieses Gerät';

  @override
  String get gatewayDevice => 'Gateway';

  @override
  String get pingAction => 'Latenz testen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get theme => 'Design';

  @override
  String get settingsDefaultScanPasses => 'Standard-Scan-Durchgänge';

  @override
  String get settingsMonitoringInterval => 'Überwachungsintervall';

  @override
  String get settingsBackendPreference => 'Backend-Präferenz';

  @override
  String get settingsIncludeHidden => 'Versteckte SSIDs einbeziehen';

  @override
  String get settingsStrictSafety => 'Strenger Sicherheitsmodus';

  @override
  String get settingsStrictSafetyDesc => 'Gefährliche Operationen einschränken';

  @override
  String get settingsAiClassification => 'KI-Geräteklassifizierung';

  @override
  String get settingsAiClassificationDesc =>
      'Aktiviert lokale KI-gestützte Geräteerkennung und -identifikation.';

  @override
  String get aiBadgeLabel => 'AI';

  @override
  String get darkTheme => 'Dunkel';

  @override
  String get lightTheme => 'Hell';

  @override
  String get exportJson => 'Als JSON senden';

  @override
  String get exportHtml => 'Als Webseite senden (HTML)';

  @override
  String get exportPdf => 'Als PDF senden';

  @override
  String get printPdf => 'Drucken';

  @override
  String get navWifi => 'WLAN';

  @override
  String get backendLabel => 'Methode';

  @override
  String get defenseTitle => 'Sicherheit';

  @override
  String get knownNetworks => 'Bekannte Netzwerke';

  @override
  String get noIdentifiedNetworks =>
      'Keine identifizierten Netzwerke im Laborarchiv';

  @override
  String get securityTimeline => 'Sicherheits-Zeitlinie';

  @override
  String get noSecurityEvents => 'Keine Sicherheitsereignisse aufgezeichnet';

  @override
  String get dnsSecurityTitle => 'DNS-Integrität';

  @override
  String get dnsPerformanceBenchmark => 'Welcher ist am schnellsten?';

  @override
  String dnsResultLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get osNetworkDevice => 'Netzwerkgerät (TTL≈255)';

  @override
  String get osWindows => 'Windows (TTL≈128)';

  @override
  String get osLinuxMacOS => 'Linux / macOS (TTL≈64)';

  @override
  String get osUnknown => 'Unbekanntes OS';

  @override
  String get osDetectedLabel => 'OS erkannt';

  @override
  String get hostnameLookupAction => 'Hostname Abfragen';

  @override
  String get osDetectAction => 'OS erkennen';

  @override
  String get latencyLabel => 'Latenz';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String logIdLabel(String id) {
    return 'LOG_ID: $id';
  }

  @override
  String targetLabel(String target) {
    return 'ZIEL: $target';
  }

  @override
  String get dnsStatusInconsistent => 'Inkonsistent';

  @override
  String get notAvailableCaps => 'N/V';

  @override
  String get evilTwinSignalOuiMismatch =>
      'Die beiden Access Points stammen von unterschiedlichen Hardware-Herstellern (MAC-Präfixe stimmen nicht überein).';

  @override
  String get evilTwinSignalSecurityDowngrade =>
      'Das Paar meldet unterschiedliche Verschlüsselung — typisch für einen Downgrade-Angriff (z. B. echtes Netzwerk = WPA3, Fälschung = WPA2 oder offen).';

  @override
  String get evilTwinSignalSameBandChannelDrift =>
      'Beide senden im selben Frequenzband, aber auf sehr unterschiedlichen Kanälen — echte Funkmodule springen selten so weit.';

  @override
  String get evilTwinSignalChannelWidthMismatch =>
      'Sie nutzen unterschiedliche Kanalbreiten (z. B. 80 MHz vs. 20 MHz). Billige Rogue-Hardware funkt oft schmaler als das kopierte Gerät.';

  @override
  String get evilTwinSignalWpsToggleMismatch =>
      'WPS ist auf einem Access Point aktiviert, auf dem anderen nicht.';

  @override
  String get evilTwinSignalPmfToggleMismatch =>
      'Protected Management Frames (802.11w) sind nur auf einer Seite aktiviert.';

  @override
  String get evilTwinSignalHiddenVsVisible =>
      'Ein Access Point ist versteckt, der andere sendet seinen Namen offen.';

  @override
  String get evilTwinSignalSharedMldMac =>
      'Beide teilen dieselbe Wi-Fi-7-Multi-Link-MAC — sie sind buchstäblich derselbe physische Access Point.';

  @override
  String get evilTwinSignalBssidProximity =>
      'Ihre MAC-Adressen unterscheiden sich nur in den letzten Stellen — Hersteller nutzen dieses Muster für Funkmodule desselben Routers.';

  @override
  String get evilTwinSignalCrossBandSibling =>
      'Sie liegen auf verschiedenen Wi-Fi-Bändern (2,4 / 5 / 6 GHz), teilen aber Hersteller und Sicherheit — klassisches Dualband-Router-Muster.';

  @override
  String get evilTwinSignalKnownMeshVendor =>
      'Beide MAC-Adressen gehören zu einer bekannten Mesh-Router-Familie (Eero, Google Nest, Asus AiMesh, Netgear Orbi, TP-Link Deco oder Linksys Velop). Mesh-Knoten teilen den Wi-Fi-Namen absichtlich.';

  @override
  String get evilTwinSafeHeadline =>
      'Sieht nach demselben Router auf verschiedenen Bändern aus';

  @override
  String get evilTwinSafeWhatIs =>
      'Die meisten Heimrouter senden denselben Wi-Fi-Namen (SSID) über 2,4 GHz, 5 GHz und manchmal 6 GHz. Ihr Handy sieht sie als getrennte Access Points, obwohl es ein Gerät ist. Mesh-Systeme arbeiten genauso — jeder Knoten nutzt einen gemeinsamen Namen.';

  @override
  String get evilTwinSafeWhyItMatters =>
      'Diese Paarung ist normal und erwartet — nichts zu tun. Wir zeigen sie nur, damit Sie wissen, dass wir es geprüft und ausgeschlossen haben.';

  @override
  String get evilTwinSafeAction =>
      'Nichts zu tun. Das ist derselbe Router oder Teil Ihres Mesh.';

  @override
  String get evilTwinSafePhrase =>
      'Wir haben dieses Paar geprüft: Es entspricht dem Muster eines normalen Dualband-Routers oder Mesh — kein Angriff.';

  @override
  String get evilTwinNoPatternHeadline => 'Kein Evil-Twin-Muster erkannt';

  @override
  String get evilTwinNoPatternAction =>
      'Nichts Dringendes. Scannen Sie erneut, wenn Sie eine Veränderung in Ihrer Umgebung vermuten.';

  @override
  String get evilTwinNoPatternPhrase =>
      'Zwischen den Access Points mit diesem Namen gibt es kleine Unterschiede, aber nicht genug, um nach einem Angriff auszusehen.';

  @override
  String get evilTwinWhatIs =>
      'Ein \"Evil Twin\" ist ein gefälschtes Wi-Fi-Netzwerk, das den Namen eines echten kopiert — meist Ihr Heim- oder Firmennetz oder ein beliebter Café-Hotspot. Ziel ist, dass sich Ihr Handy mit dem Router des Angreifers statt dem echten verbindet.';

  @override
  String get evilTwinWhyItMatters =>
      'Sobald Ihr Gerät im Wi-Fi des Angreifers ist, kann dieser unverschlüsselten Verkehr mitlesen oder manipulieren, gefälschte Login-Seiten einblenden, Sie auf täuschend ähnliche Websites umleiten oder Passwörter aus Apps abgreifen, die HTTPS nicht sauber nutzen. Banking, E-Mail und Messaging sind die üblichen Ziele.';

  @override
  String get evilTwinHighHeadline =>
      'Starkes Evil-Twin-Muster — behandeln Sie dieses Netzwerk als nicht vertrauenswürdig';

  @override
  String get evilTwinMediumHeadline =>
      'Verdächtiges Twin-Muster — vor dem Verbinden prüfen';

  @override
  String get evilTwinLowHeadline => 'Schwaches Twin-Signal — im Auge behalten';

  @override
  String evilTwinHighPhrase(int pct) {
    return 'Konfidenz: $pct %. Mehrere starke Abweichungen zwischen den beiden Access Points mit diesem Namen. Genau dieses Muster erzeugt ein Angreifer, der ein Wi-Fi imitiert.';
  }

  @override
  String evilTwinMediumPhrase(int pct) {
    return 'Konfidenz: $pct %. Mehrere Details passen zwischen den Access Points mit diesem Namen nicht zusammen. Es kann harmlos sein — prüfen Sie es, bevor Sie vertrauen.';
  }

  @override
  String evilTwinLowPhrase(int pct) {
    return 'Konfidenz: $pct %. Ein paar kleine Abweichungen bemerkt. Sehr wahrscheinlich harmlos — markiert, damit Sie nachsehen können.';
  }

  @override
  String get evilTwinActionPasswords =>
      'Geben Sie in diesem Wi-Fi keine Passwörter, Zahlungsdaten oder Zwei-Faktor-Codes ein.';

  @override
  String get evilTwinActionCheckMac =>
      'Wenn Sie zu Hause sind: Vergleichen Sie die auf dem Router aufgedruckte MAC (BSSID) mit den hier angezeigten BSSIDs.';

  @override
  String get evilTwinActionForgetNetwork =>
      'Entfernen Sie das Netzwerk aus den Wi-Fi-Einstellungen und verbinden Sie sich nur manuell mit der verifizierten BSSID.';

  @override
  String get evilTwinActionSecurityDowngrade =>
      'Einer der beiden Access Points nutzt schwächere Verschlüsselung. Wählen Sie immer den stärkeren (WPA3 vor WPA2 vor Offen).';

  @override
  String get evilTwinActionDisconnectNow =>
      'Trennen Sie sich jetzt von diesem Wi-Fi und nutzen Sie mobile Daten, bis Sie geklärt haben, welche BSSID die echte ist.';

  @override
  String get evilTwinActionHardwareVendor =>
      'Die beiden Router stammen von verschiedenen Herstellern — Ihr echter Router wechselt nicht plötzlich den Hersteller.';

  @override
  String get ipAddrLabel => 'IP Adresse';

  @override
  String get macValLabel => 'MAC Wert';

  @override
  String get mnfrLabel => 'Hersteller';

  @override
  String get hiddenNetwork => 'Verstecktes Netzwerk';

  @override
  String get signalGraph => 'Signal-Graph';

  @override
  String get riskFactors => 'Risikofaktoren';

  @override
  String get vulnerabilities => 'Schwachstellen';

  @override
  String get bssId => 'BSSID';

  @override
  String get channel => 'Kanal';

  @override
  String get security => 'Sicherheit';

  @override
  String get signal => 'Signal';

  @override
  String recommendationLabel(String text) {
    return 'EMPFEHLUNG: $text';
  }

  @override
  String get noVulnerabilities => 'Keine Schwachstellen erkannt.';

  @override
  String get securityScoreTitle => 'Sicherheitsbewertung';

  @override
  String get securityScoreDesc =>
      'Die Sicherheitsbewertung (0–100) gibt an, wie gut dieses Netzwerk geschützt ist. Höher ist besser. Sie berücksichtigt Verschlüsselungstyp, WPS-Status und andere Sicherheitsmerkmale.';

  @override
  String get networkSecurity => 'Netzwerksicherheit';

  @override
  String get portScanCommonPorts => 'Übliche Ports';

  @override
  String get portScanCustomRange => 'Bereich';

  @override
  String get portScanAllPorts => 'Alle';

  @override
  String get portScanFullScanWarning =>
      'Alle 65.535 Ports zu prüfen dauert lange.';

  @override
  String get portScanStartPort => 'Start-Port';

  @override
  String get portScanEndPort => 'End-Port';

  @override
  String get portScanTooManyPorts =>
      'Mehr als 1000 Ports zu prüfen kann dauern.';

  @override
  String get portScanSearching =>
      'Suche nach offenen Ports. Dies kann einen Moment dauern...';

  @override
  String portScanProbing(int port) {
    return 'Port $port wird gescannt...';
  }

  @override
  String portScanFoundCount(int count) {
    return 'Bisher $count offene Dienste gefunden.';
  }

  @override
  String get capabilitiesLabel => 'Funktionen';

  @override
  String get wifi7MldLabel => 'Wi-Fi 7 MLD';

  @override
  String get tagWpa3Desc =>
      'WPA3 ist der neueste Wi-Fi-Sicherheitsstandard – sehr sicher.';

  @override
  String get tagWpa2Desc =>
      'WPA2 ist ein starker Sicherheitsstandard – sicher für den täglichen Gebrauch.';

  @override
  String get tagWpaDesc =>
      'WPA ist ein älterer Sicherheitsstandard mit bekannten Schwachstellen.';

  @override
  String get tagWpsDesc =>
      'WPS (Wi-Fi Protected Setup) ist aktiv. Erlaubt der Router die PIN-Methode, lässt sich die PIN durchprobieren; WPS per Taste ist deutlich weniger angreifbar.';

  @override
  String get tagPmfDesc =>
      'Protected Management Frames (PMF/MFP) schützt vor Deauthentifizierungsangriffen.';

  @override
  String get tagEssDesc =>
      'ESS (Extended Service Set) bedeutet, dass dies ein Standard-Access-Point-Netzwerk ist.';

  @override
  String get tagCcmpDesc =>
      'CCMP (AES) ist eine starke Verschlüsselung, die mit WPA2/WPA3 verwendet wird.';

  @override
  String get tagTkipDesc =>
      'TKIP ist eine ältere, schwächere Verschlüsselung. CCMP/AES wird bevorzugt.';

  @override
  String get tagUnknownDesc => 'Netzwerkfunktions-Flag aus dem Beacon-Frame.';

  @override
  String get activeNodeRecon => 'Geräte werden gesucht…';

  @override
  String get interrogatingSubnet =>
      'Jede Adresse in deinem Netz wird gefragt, wer da ist.';

  @override
  String get nodesLabel => 'Knoten';

  @override
  String get riskAvgLabel => 'Risiko-Schnitt';

  @override
  String get servicesLabel => 'Dienste';

  @override
  String get openPortsLabel => 'Offene Ports';

  @override
  String get subnetLabel => 'Subnetz';

  @override
  String get cidrTargetLabel => 'CIDR-Ziel';

  @override
  String portsCountLabel(int count) {
    return '$count PORTS';
  }

  @override
  String get riskLabel => 'Risiko';

  @override
  String get searchLanPlaceholder =>
      'Suche nach IP, Hostname oder Hersteller...';

  @override
  String get hasVulnerabilitiesLabel => 'Hat Schwachstellen';

  @override
  String get securityStatusSecure => 'Sicher';

  @override
  String get securityStatusModerate => 'Moderat';

  @override
  String get securityStatusAtRisk => 'Gefährdet';

  @override
  String get securityStatusCritical => 'Sicherheitskritisch';

  @override
  String get securitySummarySecure =>
      'Ihre Verbindung sieht gut aus! Dieses Netzwerk verwendet eine starke Verschlüsselung und ist gut gegen gängige Angriffe geschützt.';

  @override
  String get securitySummaryModerate =>
      'Dieses Netzwerk weist eine ordentliche Sicherheit auf, hat jedoch einige potenzielle Schwachstellen. Es ist sicher für den täglichen Gebrauch, aber vermeiden Sie sensible Transaktionen.';

  @override
  String get securitySummaryAtRisk =>
      'Dieses Netzwerk weist Sicherheitsprobleme auf, die Ihre Daten gefährden. Vermeiden Sie die Eingabe von Passwörtern oder persönlichen Informationen, während Sie verbunden sind.';

  @override
  String get securitySummaryCritical =>
      'Warnung: Dieses Netzwerk ist nicht sicher. Personen in der Nähe können sehen, mit welchen Seiten Sie sich verbinden, und alles ohne HTTPS mitlesen. Verwenden Sie ein VPN oder wechseln Sie das Netzwerk.';

  @override
  String get riskFactorNoEncryption => 'Keine Verschlüsselung verwendet';

  @override
  String get riskFactorDeprecatedEncryption =>
      'Veraltete Verschlüsselung (WEP)';

  @override
  String get riskFactorLegacyWpa => 'Veraltetes WPA in Gebrauch';

  @override
  String get riskFactorHiddenSsid => 'Verhalten bei versteckter SSID';

  @override
  String get riskFactorWeakSignal => 'Schwache Signalumgebung';

  @override
  String get riskFactorWpsEnabled => 'WPS-PIN-Angriffsfläche exponiert';

  @override
  String get riskFactorPmfNotEnforced =>
      'PMF nicht erzwungen – Deauth-Spoofing möglich';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get waitingForData => 'Warten auf Daten...';

  @override
  String signalMonitoringTitle(String ssid) {
    return 'Signal: $ssid';
  }

  @override
  String get heatmapTooltip => 'Heatmap';

  @override
  String get signalCaps => 'Signal';

  @override
  String get channelCaps => 'Kanal';

  @override
  String get frequencyCaps => 'Freq';

  @override
  String bandChannels(String band) {
    return '$band-Kanäle';
  }

  @override
  String get recommendedChannel => 'Empfohlener Kanal';

  @override
  String get riskFactorFingerprintDrift => 'SSID-Fingerabdruck-Drift erkannt';

  @override
  String get riskFactorHoneypotPattern =>
      'SSID entspricht bekanntem Honeypot-Muster';

  @override
  String get riskFactorNo5Ghz => 'Kein 5-GHz-Band erkannt';

  @override
  String get riskFactorKnownVulnerability => 'Bekannte Hardware-Schwachstelle';

  @override
  String get riskFactorEvilTwinCandidate =>
      'Evil-Twin-Kandidat mit derselben SSID';

  @override
  String get riskFactorChannelCongested => 'Kanal ist stark überlastet';

  @override
  String get historyCaps => 'Verlauf';

  @override
  String get consistentlyBestChannel => 'Konsistent bester Kanal';

  @override
  String get avgScore => 'Durchschn. Score';

  @override
  String get channelBondingTitle => 'Kanalbündelung';

  @override
  String get channelBondingDesc =>
      'Kanalbündelung kombiniert 2 oder mehr benachbarte Kanäle, um die Bandbreite zu erhöhen (40 MHz = 2×, 80 MHz = 4×, 160 MHz = 8×). Breitere Kanäle liefern höhere Geschwindigkeiten, können aber mehr benachbarte Netzwerke stören.';

  @override
  String get qualityExcellent => 'Exzellent';

  @override
  String get qualityVeryGood => 'Sehr gut';

  @override
  String get qualityGood => 'Gut';

  @override
  String get qualityFair => 'Passabel';

  @override
  String get qualityCongested => 'Überlastet';

  @override
  String channelBondingHeader(int count) {
    return 'KANALBÜNDELUNG ($count APs)';
  }

  @override
  String get hiddenSsidLabel => '[Versteckt]';

  @override
  String get noHistoryPlaceholder =>
      'Noch kein Verlauf vorhanden.\nKanalbewertungen werden jedes Mal aufgezeichnet, wenn Sie diesen Bildschirm öffnen.';

  @override
  String historySummaryInfo(int sessions, int samples) {
    return '$sessions Sitzungen · $samples Stichproben · höher = weniger überlastet';
  }

  @override
  String get scanReportTitle => 'Torcav Wi-Fi-Scanbericht';

  @override
  String get reportTime => 'Zeit';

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
  String get navDiscovery => 'Geräte';

  @override
  String get navOperations => 'Lösen';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get ssid => 'SSID';

  @override
  String get channelInterferenceDescription =>
      'Wi-Fi-Kanäle sind wie Radiosender. Wenn viele Netzwerke denselben Kanal nutzen, verlangsamen sie sich gegenseitig – als würden alle gleichzeitig sprechen. Ein Wechsel zu einem weniger überfüllten Kanal kann Ihre Geschwindigkeit und Zuverlässigkeit verbessern.';

  @override
  String securityEventType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'rogueApSuspected': 'Rogue AP Verdacht',
      'deauthBurstDetected': 'Deauth-Serie Erkannt',
      'captivePortalDetected': 'Captive Portal Erkannt',
      'evilTwinDetected': 'Evil Twin Erkannt',
      'deauthAttackSuspected': 'Deauth-Angriff Verdacht',
      'encryptionDowngraded': 'Verschlüsselung Herabgestuft',
      'unsupportedOperation': 'Nicht Unterstützter Vorgang',
      'arpSpoofingDetected': 'ARP-Spoofing Erkannt',
      'dnsHijackingDetected': 'DNS-Hijacking Erkannt',
      'other': '$type',
    });
    return '$_temp0';
  }

  @override
  String get historyAllBands => 'Alle';

  @override
  String get historyBestChannel => 'Bester Kanal';

  @override
  String get historyAvgRating => 'Durchschn.';

  @override
  String get historySessions => 'Sitzungen';

  @override
  String get historyLineChart => 'Liniendiagramm';

  @override
  String get historyHeatmap => 'Heatmap';

  @override
  String get historyNoDataForFilter =>
      'Keine Daten für den ausgewählten Filter.';

  @override
  String get historyChannelRatings => 'Kanalbewertungen';

  @override
  String get dnsSecurityTest => 'DNS-Sicherheitstest';

  @override
  String get dnsSecure => 'Kein Problem mit deinem DNS gefunden';

  @override
  String get dnsWarning => 'An deinem DNS solltest du etwas prüfen';

  @override
  String get dnsHijacked => 'Deine DNS-Antworten werden verändert';

  @override
  String dnsLastCheck(String hour, String minute) {
    return 'Letzte Prüfung: $hour:$minute';
  }

  @override
  String get dnsTestNow => 'Test starten';

  @override
  String get dnsTesting => 'Teste...';

  @override
  String get dnsCurrentDns => 'Aktueller DNS';

  @override
  String get dnsIspProvider => 'Resolver';

  @override
  String get jitterLabel => 'Jitter';

  @override
  String get evilTwinAlertTitle => 'Evil Twin erkannt';

  @override
  String get evilTwinAlertBody =>
      'Ein Netzwerk gibt vor, ein bekannter Access Point zu sein. Verbinden Sie sich nicht mit unbekannten Netzwerken.';

  @override
  String get wpsWarningTitle => 'WPS ist aktiviert';

  @override
  String get wpsWarningBody =>
      'In der Nähe ist WPS aktiv. Mit PIN-Methode lässt sich das Passwort umgehen; wenn es dein Router ist, schalte es ab.';

  @override
  String get speedTestHistory => 'Testverlauf';

  @override
  String get noSpeedTestHistory =>
      'Noch keine Tests. Starten Sie den ersten Test oben.';

  @override
  String get vulnLabTitle => 'Schwachstellen-Labor';

  @override
  String get vulnLabSubtitle =>
      'Sicherheitstests gegen Ihr verbundenes Netzwerk ausführen';

  @override
  String get vulnLabRunAll => 'Alle Tests ausführen';

  @override
  String get vulnLabRunning => 'Scanne...';

  @override
  String get vulnLabNoNetwork =>
      'Noch kein Scan zum Testen. Aktiviere WLAN und Standortberechtigung, scanne die Netze in der Nähe und starte dann hier die Tests.';

  @override
  String get vulnLabAllClear =>
      'Alle Tests bestanden. Keine Schwachstellen in diesem Netzwerk gefunden.';

  @override
  String vulnLabFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Probleme gefunden',
      one: '1 Problem gefunden',
    );
    return '$_temp0';
  }

  @override
  String get trustNetwork => 'Netzwerk vertrauen';

  @override
  String get untrustNetwork => 'Vertrauen entziehen';

  @override
  String get trustedBaselineBadge => 'Vertrauens-Baselines';

  @override
  String get dnsProtocol => 'Protokoll';

  @override
  String get dnsSsec => 'DNSSEC';

  @override
  String get dnsDohLabel => 'DoH';

  @override
  String get dnsDotLabel => 'DoT';

  @override
  String get dnsReachable => 'Erreichbar';

  @override
  String get dnsBlocked => 'Blockiert';

  @override
  String get dnsEncryptedBlocked =>
      'Dieses Netzwerk blockiert verschlüsseltes DNS — Ihre Anfragen werden im Klartext übertragen.';

  @override
  String get dnsInfoHijackingTitle => 'DNS-Hijacking';

  @override
  String get dnsInfoHijackingDesc =>
      'Wenn Ihr Netzanbieter oder ein Angreifer Ihre DNS-Anfragen auf fremde Server umleitet. So lassen sich Aktivitäten überwachen oder Websites blockieren.';

  @override
  String get dnsInfoEncryptedTitle => 'Verschlüsseltes DNS (DoH/DoT)';

  @override
  String get dnsInfoEncryptedDesc =>
      'DNS over HTTPS (DoH) und DNS over TLS (DoT) verpacken Ihre Anfragen in eine verschlüsselte Schicht. Lokale Mitleser und Netzwerk-Admins können sie so nicht lesen.';

  @override
  String get dnsInfoDnssecTitle => 'DNSSEC';

  @override
  String get dnsInfoDnssecDesc =>
      'DNS Security Extensions fügen Anfragen kryptografische Signaturen hinzu. Das verhindert \"Spoofing\", bei dem ein Server gefälschte IP-Adressen für legitime Seiten liefert.';

  @override
  String get dnsInfoResolverDriftTitle => 'DNS-Resolver-Drift';

  @override
  String get dnsInfoResolverDriftDesc =>
      'Erkannt, wenn Ihre DNS-Anfragen von anderen Anbietern beantwortet werden als konfiguriert — möglich durch transparentes Proxying oder Routing-Änderungen.';

  @override
  String get netInfoSsidTitle => 'SSID (Service Set Identifier)';

  @override
  String get netInfoSsidDesc =>
      'Der öffentliche Name Ihres Wi-Fi-Netzwerks. Er kann von Angreifern gefälscht werden, um Sie auf einen Rogue Access Point zu locken.';

  @override
  String get netInfoBssidTitle => 'BSSID (Basic Service Set ID)';

  @override
  String get netInfoBssidDesc =>
      'Die eindeutige Hardware-Adresse (MAC) des Routers. Nützlich, um zu prüfen, ob Sie mit der echten Hardware verbunden sind und nicht mit einem Software-Klon.';

  @override
  String get netInfoGatewayTitle => 'Standard-Gateway';

  @override
  String get netInfoGatewayDesc =>
      'Die lokale IP-Adresse Ihres Routers. Ihr gesamter Verkehr läuft über diesen Punkt. Ändert sie sich unerwartet, kann das auf einen Man-in-the-Middle-Angriff hindeuten.';

  @override
  String get dnsReadyStatus => 'Ist dein DNS in Ordnung?';

  @override
  String get dnsIdleDescription =>
      'Prüft, wer Seitennamen für dich auflöst, ob Antworten verändert werden und welcher Dienst am schnellsten ist.';

  @override
  String get netSecInfoTitle => 'Netzwerksicherheits-Modul';

  @override
  String get netSecInfoDesc =>
      'Überwacht die Integrität verbundener Netzwerke, erkennt Rogue Access Points und verwaltet vertrauenswürdige Wi-Fi-Profile zum Schutz vor Evil-Twin-Angriffen.';

  @override
  String get aboutSpectrumTitle => 'Was ist ein Kanal?';

  @override
  String get aboutSpectrumWhatHeader => 'Was ist es?';

  @override
  String get aboutSpectrumWhatBody =>
      'WLAN-Geräte kommunizieren über Frequenzabschnitte des Funkspektrums, sogenannte Kanäle. Das 2,4-GHz-Band hat nur 3 wirklich überschneidungsfreie Kanäle (1, 6, 11) und ist am stärksten belegt. Das 5-GHz-Band bietet viel mehr Kanäle und weniger Störungen. Das neueste 6-GHz-Band (Wi-Fi 6E/7) ist in den meisten Haushalten fast leer.';

  @override
  String get aboutSpectrumWhyHeader => 'Wozu dient es?';

  @override
  String get aboutSpectrumWhyBody =>
      'Wenn viele Netzwerke denselben Kanal teilen, müssen sie sich abwechseln, was alles verlangsamt (Co-Channel-Interferenz). Auf 2,4 GHz überlappen sich auch benachbarte Kanäle und erzeugen Rauschen (Adjacent-Channel-Interferenz). Die Wahl eines ruhigen Kanals verbessert direkt Geschwindigkeit, Latenz und Stabilität.';

  @override
  String get aboutSpectrumHowHeader => 'Wie funktioniert es?';

  @override
  String get aboutSpectrumHowBody =>
      'Diese Seite scannt alle WLAN-Netzwerke in Reichweite und bewertet jeden Kanal von 0 bis 10 anhand der konkurrierenden Netzwerke, deren Signalstärke und der Überlappung mit Nachbarn. Wählen Sie einen grün markierten Kanal (≥8): er ist gerade am wenigsten belegt. Der Verlauf-Tab zeigt, ob er auch dauerhaft frei bleibt.';

  @override
  String get bandSpectrumTitle => 'Wie ruhig jeder Kanal ist';

  @override
  String get bandSpectrumInfoTitle => 'Kanalspektrum';

  @override
  String get bandSpectrumInfoBody =>
      'Jeder Balken ist ein Kanal. Hohe und grüne Balken sind ruhig; kurze rote Balken sind belegt. Tippen Sie auf einen Balken, um die Bewertung (0-10) zu sehen. Jedes WLAN-Netzwerk auf demselben Kanal verringert die Bewertung um 2 Punkte (Co-Channel-Interferenz); auf 2,4 GHz auch benachbarte Kanäle in geringerem Maß (Adjacent-Channel-Interferenz). Starke nahe Netzwerke gewichten stärker als schwache entfernte.';

  @override
  String get consistentChannelInfoTitle => 'Beständig bester Kanal';

  @override
  String get consistentChannelInfoBody =>
      'Eine Momentaufnahme kann täuschen: ein jetzt ruhiger Kanal kann später belebt sein. Wir mitteln alle bisherigen Scans pro Kanal und heben den Kanal hervor, der durchgehend am besten abschneidet. Weicht dieser von der aktuellen Empfehlung ab, ist der historisch stabile Kanal langfristig oft die sicherere Wahl.';

  @override
  String get dfsBadgeLabel => 'DFS';

  @override
  String get dfsBadgeTooltip =>
      'DFS — wird mit Wetter/Militärradar geteilt; Ihr Router kann diesen Kanal kurz verlassen';

  @override
  String get dfsInfoTitle => 'Was ist DFS?';

  @override
  String get dfsInfoBody =>
      'DFS-Kanäle (Dynamic Frequency Selection) im 5-GHz-Band (52-64 und 100-144) werden gesetzlich mit Wetter- und Militärradar geteilt. WLAN muss diesen Radaren Vorrang geben: Erkennt der Router einen Radarimpuls, muss er den Kanal mindestens 60 Sekunden verlassen — Ihre Geräte werden kurz getrennt und wechseln auf einen anderen Kanal. DFS-Kanäle sind meist weniger belegt (daher die hohe Bewertung), können jedoch in der Nähe von Flughäfen, Häfen oder Wetterstationen unzuverlässig sein. Wir ziehen 0,5 Punkte ab, um dieses Risiko widerzuspiegeln. Nutzen Sie sie, wenn keine Radarquelle in der Nähe ist; andernfalls vermeiden.';

  @override
  String get howToChangeChannelTitle => 'Wie ändere ich meinen WLAN-Kanal?';

  @override
  String get guideConnectedTo => 'Verbunden mit';

  @override
  String get guideRouterVendor => 'Router-Marke';

  @override
  String get guideRouterUnknown =>
      'Unbekannt — generische Anleitung wird angezeigt';

  @override
  String get guideStep1 => 'Schritt 1 · Adminoberfläche öffnen';

  @override
  String get guideStep1Body =>
      'Tippen Sie unten auf ÖFFNEN — Ihr Standardbrowser startet auf der Admin-Seite des Routers. (Sie können die Adresse alternativ kopieren und manuell einfügen.) Sie müssen mit diesem WLAN verbunden sein; mobile Daten allein erreichen die Adresse nicht.';

  @override
  String get guideOpenInBrowser => 'Öffnen';

  @override
  String get guideOpenFailedMessage =>
      'Browser konnte nicht automatisch geöffnet werden — Adresse kopieren und manuell einfügen.';

  @override
  String get guideCredentialsHeader => 'Benutzername & Passwort';

  @override
  String get guideCredentialsBody =>
      'Wenn die Adminseite eine Anmeldung verlangt:\n\n1. Schauen Sie auf die Unter- oder Rückseite des Routers — dort befindet sich meist ein Aufkleber mit dem WLAN-Passwort UND den Admin-Zugangsdaten. Die Admin-Anmeldung ist als \"Admin password\", \"Web password\", \"Modem password\" oder \"Geräteanmeldung\" beschriftet. Das ist NICHT das WLAN-Passwort.\n\n2. Falls kein Aufkleber vorhanden ist, probieren Sie diese Werkseinstellungen:\n   • admin / admin\n   • admin / password\n   • admin / 1234\n   • root / admin\n   • Benutzername leer / Passwort admin\n\n3. Wurde der Router vom Internetanbieter installiert (Telekom, Vodafone, 1&1, o2, etc.), ist das Admin-Passwort oft auf dem Aufkleber als „Geräte-PIN\" oder die letzten 6-8 Zeichen der Seriennummer angegeben. Viele Anbieter drucken ein gerätespezifisches Passwort.\n\n4. Wenn nichts funktioniert, wurde das Passwort geändert. Sie können den RESET-Knopf auf der Rückseite 10-15 Sekunden gedrückt halten, um die Werkseinstellungen wiederherzustellen — dies löscht aber auch den WLAN-Namen und das WLAN-Passwort.\n\n5. Manche neue Router ersetzen die Weboberfläche durch eine App (z. B. TP-Link Tether, ASUS Router, Mi WiFi, Huawei AI Life). Wenn die Webseite Sie zur App-Installation auffordert, installieren Sie diese und fahren Sie dort fort.';

  @override
  String get guideCopyAddress => 'Kopieren';

  @override
  String get guideAddressCopied => 'Adresse kopiert — im Browser öffnen';

  @override
  String get guideStep2 => 'Schritt 2 · WLAN/Wireless-Menü finden';

  @override
  String get guideStep2Body =>
      'Suchen Sie nach der Anmeldung ein Menü namens WLAN, Wireless oder Netzwerkeinstellungen. Verschiedene Hersteller benennen es unterschiedlich — der Pfad unten passt zu Ihrer Marke:';

  @override
  String get guideStep3 => 'Schritt 3 · Kanal einstellen und übernehmen';

  @override
  String get guideStep3Body =>
      'Suchen Sie die Option Kanal (Channel oder Wireless Channel). Ändern Sie Auto auf den im vorherigen Bildschirm empfohlenen Kanal. Wenn 2,4 GHz und 5 GHz getrennt sind, stellen Sie für jedes Band den eigenen empfohlenen Kanal ein. Speichern/Übernehmen klicken. Der Router startet das WLAN kurz neu.';

  @override
  String get guideMenuPathLabel => 'Menüpfad';

  @override
  String get guideGenericMenuPath =>
      'Wireless / WLAN → Basis / Erweiterte Einstellungen → Kanal';

  @override
  String get channelWidthHeader => 'Kanalbreite — 20 / 40 / 80 / 160 MHz';

  @override
  String get channelWidthBody =>
      'Die Kanalbreite ist wie die Anzahl der Spuren einer Autobahn:\n• 20 MHz = 1 Spur. Langsam, aber resistent gegen Verkehr. Ideal für volles 2,4 GHz.\n• 40 MHz = 2 Spuren. Doppelter Durchsatz, überlappt mehr Nachbarn.\n• 80 MHz = 4 Spuren. Schnell — nur auf 5 GHz/6 GHz.\n• 160 MHz = 8 Spuren. Höchste Geschwindigkeit, belegt aber das halbe 5-GHz-Band; nur lohnenswert ohne Nachbarn.\n\nFaustregel: 20 MHz auf 2,4 GHz; 80 MHz auf 5 GHz; 160 MHz auf 6 GHz wenn verfügbar.';

  @override
  String get guideRisksHeader => 'Ist ein Kanalwechsel sicher?';

  @override
  String get guideRisksBody =>
      'In der Regel ja. Während der Router das Funkmodul neu startet, ist die Verbindung kurz weg; Geräte verbinden sich selbst neu, Netzwerkname und Passwort bleiben. Wähle bei 2,4 GHz 1, 6 oder 11. Bei 5 GHz sind 52–144 Radarkanäle: erkennt der Router Radar, sendet er unter Umständen minutenlang nicht. Manche Kanäle passen nicht zu deinem Land oder älteren Geräten. Wird etwas schlechter, stelle im selben Menü wieder auf Auto.';

  @override
  String get guideNoConnection =>
      'Nicht mit einem WLAN verbunden — verbinden Sie sich, um die Admin-Adresse und eine markenspezifische Anleitung zu sehen.';

  @override
  String get currentChannelLabel => 'Aktiv';

  @override
  String currentChannelBannerYouAreOn(String channel) {
    return 'Jetzt auf $channel';
  }

  @override
  String get currentChannelBannerOptimal => 'Das ist hier schon der ruhigste';

  @override
  String get spectrumOverlapTitle => 'Wer ist auf welchem Kanal?';

  @override
  String get spectrumOverlapInfoTitle => 'Netzwerk-Überlappung';

  @override
  String get spectrumOverlapInfoBody =>
      'Jede farbige Form ist ein WLAN-Netzwerk. Position auf der X-Achse zeigt die Mittenfrequenz, die Breite entspricht der Kanalbreite (20/40/80/160 MHz) und die Höhe gibt die Signalstärke an (oben = stark, unten = schwach). Überschneiden sich Formen, teilen sich die Netzwerke die Sendezeit und bremsen sich gegenseitig. Suchen Sie eine senkrechte Lücke ohne Formen (oder nur schwache am Boden) — das ist ein ruhiger Kanal. Tippen Sie auf eine Form, um das Netzwerk zu identifizieren.';

  @override
  String get spectrumOverlapEmptyHint =>
      'Keine Netzwerke auf diesem Band sichtbar';

  @override
  String get channelDrilldownHeader => 'Netzwerke auf diesem Kanal';

  @override
  String get channelDrilldownEmpty => 'Keine Netzwerke senden hier';

  @override
  String get hiddenSsidPlaceholder => '<verstecktes Netz>';

  @override
  String scanComparisonImproved(String delta) {
    return '$delta Punkte ggü. letztem Scan (besser)';
  }

  @override
  String scanComparisonWorsened(String delta) {
    return '$delta Punkte ggü. letztem Scan (schlechter)';
  }

  @override
  String get scanComparisonStable => 'Seit letztem Scan stabil';

  @override
  String get countryAllowlistHeader => 'Region';

  @override
  String get channelIllegalBadge => 'Nicht erlaubt';

  @override
  String get channelIllegalTooltip =>
      'Dieser Kanal ist in der gewählten Region nicht zulässig.';

  @override
  String get regionUS => 'USA';

  @override
  String get regionEU => 'Europa / Türkei';

  @override
  String get regionJP => 'Japan';

  @override
  String get regionWorld => 'Welt (am wenigsten restriktiv)';

  @override
  String get hourlyHeatmapTitle => 'Bester Kanal nach Tageszeit';

  @override
  String get hourlyHeatmapInsufficient =>
      'Mehr Verlauf nötig. Öffnen Sie diesen Bildschirm zu verschiedenen Tageszeiten, um das Muster aufzubauen.';

  @override
  String get afcInfoTitle => '6 GHz Leistungsklassen (AFC)';

  @override
  String get afcInfoBody =>
      '6 GHz WLAN ist in drei Leistungsklassen unterteilt:\n\n• LPI (Low Power Indoor) — Standard für Heimrouter. Bis 30 dBm EIRP, nur in Innenräumen zulässig. Keine Standortkoordination nötig.\n\n• Standard Power (SP) — Außenbereich + leistungsstarke Innenanwendungen. Bis 36 dBm. Erfordert AFC (Automated Frequency Coordination): der Router meldet seinen GPS-Standort an eine Regulierungsdatenbank und erhält die freien Kanäle (frei von Satelliten-Uplinks und festen Richtfunkstrecken).\n\n• VLP (Very Low Power) — Mobile/tragbare Nutzung, bis 14 dBm. Keine Koordination, sehr kurze Reichweite; vor allem für AR/VR-Headsets und Laptops.\n\nIn den meisten Heimnetzwerken sieht man nur LPI; ein starker 6-GHz-AP im Außenbereich ist meist SP-AFC-koordiniert.';

  @override
  String get advancedTopicsHeader => 'Fortgeschrittene Themen';

  @override
  String get advancedMeshTitle => 'Mesh & Roaming';

  @override
  String get advancedMeshBody =>
      'In Mesh-Netzwerken (z. B. Google Nest, Eero, TP-Link Deco) wählen Sie den Kanal nicht manuell — der Controller wählt einen pro Knoten und gleicht aus, wenn sich Nachbarn ändern. Manche Controller bieten eine knotenspezifische Override-Option, aber Auto ist meist am besten, weil das System auch die Interferenz zwischen den Mesh-Knoten misst. Wenn Sie es überschreiben müssen, stellen Sie das Front-Haul-Radio (Client-Seite) des Hauptknotens auf den empfohlenen Kanal und lassen Sie das Back-Haul-Radio auf Auto.';

  @override
  String get advancedBandSteeringTitle => 'Band Steering & 1 SSID vs 2';

  @override
  String get advancedBandSteeringBody =>
      'Moderne Router bieten Band-Steering: eine SSID für 2,4 und 5 GHz, der Router schiebt fähige Geräte auf 5 GHz. Vorteile: einfach, automatisches Roaming. Nachteile: einige IoT-Geräte (Smart Plugs, Kameras) sehen nur 2,4 GHz und scheitern, wenn der Router das Band während des Steerings versteckt. Workaround: SSIDs trennen (z. B. \"MeinHeim\" auf 5 GHz, \"MeinHeim-IoT\" auf 2,4 GHz) für die Einrichtung und ggf. später zusammenführen.';

  @override
  String get advancedWmmTitle => 'WMM / QoS';

  @override
  String get advancedWmmBody =>
      'WMM (Wi-Fi Multimedia) priorisiert Datenverkehr in 4 Klassen: Sprache, Video, Best-Effort, Hintergrund. Für Wi-Fi 4+ Zertifizierung erforderlich und sollte immer aktiv bleiben. Deaktivieren limitiert den Durchsatz auf 802.11g (~54 Mbit/s). Die Kanalwahl beeinflusst WMM nicht, aber ein freier Kanal verbessert alle 4 Klassen gleichzeitig.';

  @override
  String get dfsCacWarning =>
      '⚠ DFS-Kanal: wechselt der Router hierher, muss er 60 Sekunden lautlos lauschen (Channel Availability Check), bevor er sendet. Während dieses Fensters ist WLAN nicht verfügbar.';

  @override
  String get densityTrendStable => 'Stabile Dichte';

  @override
  String densityTrendVolatile(String delta) {
    return 'Volatile Umgebung · Dichte schwankte in der letzten Stunde um $delta APs';
  }

  @override
  String get routerGroupsHeader => 'Router in der Nähe (Dual-Band)';

  @override
  String get routerGroupsInfoBody =>
      'Wenn derselbe Router dieselbe SSID auf mehr als einem Band ausstrahlt (z. B. 2,4 GHz CH 6 und 5 GHz CH 36), gruppieren wir sie hier, damit Sie beide Funkmodule nebeneinander vergleichen können. Tippen Sie auf einen Band-Chip, um zu wechseln.';

  @override
  String crossBandSiblingHint(String band, String channel, String rating) {
    return 'Selber Router auf $band CH $channel · $rating/10';
  }

  @override
  String get connectedChannelGuideLabel => 'Sie';

  @override
  String get unstableChannelTooltip =>
      'Die Bewertung dieses Kanals schwankte in den letzten Sitzungen um mehr als 1,5 Punkte';

  @override
  String get historyHeatmapInfoTitle => 'Was ist die Heatmap?';

  @override
  String get historyHeatmapInfoBody =>
      'Jede Zeile ist ein Kanal, jede Spalte ein Scan-Zeitpunkt. Die Zellfarbe zeigt die Bewertung zu diesem Moment: rot (schlecht) → gelb (ok) → grün (sehr gut). Leere Zellen bedeuten, dass der Kanal in diesem Scan nicht sichtbar war. Achten Sie auf durchgehend grüne Zeilen — diese Kanäle bleiben über Zeit sauber.';

  @override
  String get clearChannelHistoryTitle => 'Kanalverlauf löschen';

  @override
  String get clearChannelHistoryConfirmBody =>
      'Alle Kanal-Bewertungseinträge löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAllLabel => 'Alles löschen';

  @override
  String get dualBandSiblingLabel => 'Dualband';

  @override
  String dualBandSiblingBanner(String band, String channel) {
    return 'Das $band-Signal deines Routers: $channel';
  }

  @override
  String get speedDoctorTagline => 'Warum ist das Internet langsam?';

  @override
  String get evilTwinDetailTitle => 'Evil-Twin-Details';

  @override
  String get pingStabilizerTitle => 'Schnell-DNS und Ping-Anzeige';

  @override
  String get pingStabilizerToggleHint => 'Aus';

  @override
  String get pingStabilizerDrawerLabel => 'Schnell-DNS und Ping';

  @override
  String get onboardingLocationEnable => 'Standort aktivieren';

  @override
  String get onboardingLocationGranted => 'Standortberechtigung erteilt';

  @override
  String get onboardingAcceptAllHint =>
      'Bitte akzeptieren Sie alle obigen Bedingungen, um fortzufahren';

  @override
  String get onboardingDoneBody =>
      'Torcav schaut sich dein eigenes Netz an und ändert daran nichts. Deine Ergebnisse bleiben auf diesem Handy: kein Konto, keine Cloud, keine Analyse. Von dir gestartete Tests verbinden sich nur mit den in der Datenschutzerklärung genannten Diensten (z. B. dem Speedtest-Server).';

  @override
  String get onboardingAcceptPrefix => 'Ich habe gelesen und akzeptiere die ';

  @override
  String get onboardingTosLink => 'Nutzungsbedingungen';

  @override
  String get onboardingAcceptAnd => ' und die ';

  @override
  String get onboardingPrivacyLink => 'Datenschutzerklärung';

  @override
  String get onboardingConfirmPermission =>
      'Ich bestätige, dass ich die Netzwerke, die ich analysiere, scannen darf.';

  @override
  String get onboardingConfirmAge =>
      'Ich bestätige, dass ich mindestens 13 Jahre alt bin.';

  @override
  String get appTitle => 'Torcav';

  @override
  String get resetToInferred => 'Zur automatischen Wahl zurück';

  @override
  String get securityAlertsTitle => 'Sicherheitswarnungen';

  @override
  String get markAllRead => 'Alle als gelesen';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get allSystemsClear => 'Keine neuen Warnungen';

  @override
  String get heuristicDetectionNote =>
      'Heuristische Erkennung — kein bestätigter Angriff. In überfüllten Umgebungen sind Fehlalarme möglich.';

  @override
  String get markAsRead => 'Als gelesen markieren';

  @override
  String get eventTypeRogueAp => 'Rogue AP';

  @override
  String get eventTypeEvilTwin => 'Evil Twin';

  @override
  String get eventTypeDeauthAttack => 'Deauth-Angriff';

  @override
  String get eventTypeEncryptionWeakened => 'Verschlüsselung geschwächt';

  @override
  String get eventTypeDeauthBurst => 'Deauth-Serie';

  @override
  String get eventTypeCaptivePortal => 'Captive Portal';

  @override
  String get eventTypeUnsupported => 'Nicht unterstützt';

  @override
  String get eventTypeArpSpoofing => 'ARP-Spoofing';

  @override
  String get eventTypeDnsHijacking => 'DNS-Hijacking';

  @override
  String deepScanSuppressed(String context) {
    return 'Deep Scan unterdrückt — verbunden mit einem Netzwerk vom Typ „$context“. Zum Überschreiben die Schutzsperre in den Einstellungen deaktivieren.';
  }

  @override
  String get securityAssessmentFailed => 'Sicherheitsbewertung fehlgeschlagen';

  @override
  String get retryAnalytics => 'Analyse wiederholen';

  @override
  String get publicContextLabel => 'öffentlich';

  @override
  String get guestContextLabel => 'Gast';

  @override
  String get clearScanHistoryTitle => 'Scan-Verlauf löschen';

  @override
  String get clearScanHistoryBody =>
      'Alle LAN-Scan-Einträge löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get cancelLabel => 'Abbrechen';

  @override
  String get networkAuditConsentTitle => 'Geräte in deinem Netz finden';

  @override
  String get networkAuditConsentDesc =>
      'Torcav fragt kurz jede Adresse in deinem lokalen Netz an, um zu sehen, welche Geräte antworten. Manche Router oder Sicherheitswerkzeuge bemerken das.';

  @override
  String get consentScanNodes =>
      'Listet die Geräte, die in deinem WLAN antworten';

  @override
  String get consentFingerprint =>
      'Errät den Gerätetyp aus dem, was das Gerät über sich preisgibt';

  @override
  String get consentIdentifyVulns =>
      'Zeigt Geräte mit Diensten, die nicht offen sein sollten';

  @override
  String get consentConfirmAuth =>
      'Scanne nur Netze, die dir gehören oder die du prüfen darfst';

  @override
  String get iUnderstand => 'Verstanden';

  @override
  String get iosLanDiscoveryLimited =>
      'iOS: LAN-Erkennung ist eingeschränkt. mDNS-Browsing und ARP-Tabellen-Zugriff können vom OS blockiert werden.';

  @override
  String get androidLanVendorLimited =>
      'Android beschränkt den Zugriff auf LAN-MACs. Herstellernamen erscheinen ggf. nur für Router/Gateway; andere Geräte werden über IP, Hostname und Dienste identifiziert.';

  @override
  String get vendorUnavailableAndroid =>
      'Hersteller nicht verfügbar: Android gibt die LAN-MAC dieses Geräts nicht an Apps weiter.';

  @override
  String speedDoctorDataCostKnown(int megabytes) {
    return 'Verbraucht etwa $megabytes MB Daten.';
  }

  @override
  String speedDoctorDataCostUnknown(int megabytes) {
    return 'Verbraucht Daten: etwa $megabytes MB bei 100 Mbit/s.';
  }

  @override
  String get evidenceLabel => 'Nachweis';

  @override
  String get runAgain => 'Erneut ausführen';

  @override
  String get aboutSpeedDoctorTitle => 'Über diese Messung';

  @override
  String get sdAboutWhatTitle => 'Was ist das?';

  @override
  String get sdAboutWhatBody =>
      'Eine Ein-Tipp-Diagnose, die den wahrscheinlichen Engpass zwischen Ihnen und dem Internet findet — ohne Zahlen über mehrere Screens vergleichen zu müssen.';

  @override
  String get sdAboutHowTitle => 'Wie funktioniert es?';

  @override
  String get sdAboutHowBody =>
      'Fünf kurze Proben laufen Ende-zu-Ende; die Ergebnisse werden mit veröffentlichten Schwellenwerten verglichen:';

  @override
  String get sdAboutHowBullet1 =>
      'Signal — liest RSSI vom verbundenen Access Point.';

  @override
  String get sdAboutHowBullet2 =>
      'Kanal — bewertet Ihren Kanal gegen Nachbar-APs.';

  @override
  String get sdAboutHowBullet3 =>
      'Speed — echter Download-/Upload-Test gegen Cloudflare.';

  @override
  String get sdAboutHowBullet4 =>
      'Bufferbloat — misst Latenz unter Last (Waveform A–F).';

  @override
  String get sdAboutHowBullet5 =>
      'DNS — vergleicht öffentliche Resolver mit Ihrem aktuellen.';

  @override
  String get sdAboutCategoriesTitle => 'Was bedeuten die Kategorien?';

  @override
  String get sdAboutCategoriesBullet1 =>
      'Schwaches Signal — Distanz/Wände zwingen den Wi-Fi-Link in langsamere Modi.';

  @override
  String get sdAboutCategoriesBullet2 =>
      'Überfüllter Kanal — Nachbar-APs auf demselben Kanal fressen Ihre Sendezeit.';

  @override
  String get sdAboutCategoriesBullet3 =>
      'Bufferbloat — Latenz explodiert unter Volllast; Calls und Games leiden.';

  @override
  String get sdAboutCategoriesBullet4 =>
      'ISP langsam — Wi-Fi ist okay, aber Tarif/Upstream ist die Decke.';

  @override
  String get sdAboutCategoriesBullet5 =>
      'Langsames DNS — Seiten wirken träge, weil Namensauflösung zu lange dauert.';

  @override
  String get sdAboutEstimateTitle => 'Zur Gewinn-Schätzung';

  @override
  String get sdAboutEstimateBody =>
      'Jeder Befund zeigt einen konservativ geschätzten Zugewinn — was nach dem Fix realistisch zu erwarten ist. Eine Untergrenze, keine Garantie; abhängig von den Testbedingungen.';

  @override
  String get diagnosisFailed => 'Diagnose fehlgeschlagen';

  @override
  String get settingsIncludeHiddenDesc =>
      'Sucht aktiv nach versteckten SSIDs. Standardmäßig aus — nur in eigenen Netzwerken aktivieren.';

  @override
  String get autoScanLabel => 'Auto-Scan';

  @override
  String autoScanDesc(int seconds) {
    return 'Scan automatisch alle $seconds s wiederholen';
  }

  @override
  String get deepScanLabel => 'Deep Scan';

  @override
  String get deepScanDesc =>
      'Banner-Grabbing + Exponierungsanalyse. Nur in Netzwerken aktivieren, die Sie testen dürfen.';

  @override
  String get restrictDeepScanPublicLabel =>
      'Deep Scan in öffentlichem Wi-Fi einschränken';

  @override
  String get restrictDeepScanPublicDesc =>
      'Aktives Probing in öffentlichen oder Gast-Netzwerken unterdrücken. Empfohlen — aktive Scans in fremden Netzen sind das größte rechtliche Risiko.';

  @override
  String get backgroundMonitoringLabel => 'Bei geschlossener App überwachen';

  @override
  String get backgroundMonitoringDesc =>
      'Prüft etwa alle 30 Minuten und meldet sich, wenn das Internet ausfällt. Android kann das zum Akkusparen verzögern.';

  @override
  String get portScanTimeoutLabel => 'Port-Scan-Timeout';

  @override
  String get privacyAndDataLabel => 'Deine Daten';

  @override
  String get dataRetentionLabel => 'Verlauf aufbewahren';

  @override
  String get replayOnboardingLabel => 'Einführung erneut zeigen';

  @override
  String get wipeAllDataLabel => 'Alle meine Daten löschen';

  @override
  String get legalDisclaimerBody =>
      'This application performs network observation and authorized LAN discovery. Active probing is strictly limited to service identification and security assessment. No brute-force authentication, frame injection, deauthentication packets, ARP poisoning, or credential harvesting are performed.\n\nUse of this application on networks you do not own or are not authorized to test may violate applicable laws (TCK 243/244, EU Directive 2013/40, CFAA). The user is solely responsible for ensuring lawful use.\n\nBu uygulama ağ gözlemi ve yetkili LAN keşfi gerçekleştirir. Aktif sorgulama yalnızca servis tanımlama ve güvenlik değerlendirmesi ile sınırlıdır. Yetkisiz ağlarda kullanım TCK 243/244 kapsamında suç teşkil edebilir.';

  @override
  String get enableDeepScanTitle => 'Deep Scan aktivieren?';

  @override
  String get enableDeepScanBody =>
      'Deep Scan führt Banner-Grabbing und Dienst-Exponierungsanalyse aus. Dieser Modus darf nur in Netzwerken verwendet werden, die Ihnen gehören oder für die Sie ausdrücklich autorisiert sind.\n\nDie Nutzung in fremden Netzwerken kann gegen geltendes Recht verstoßen.';

  @override
  String get wifiScanPermissionTitle => 'Wi-Fi-Scan-Berechtigung';

  @override
  String get wifiScanPermissionDesc =>
      'Um nahe Wi-Fi-Netzwerke zu entdecken und Signalstärke zu analysieren, benötigt Torcav Standortzugriff. Das ist eine Android-Systemvoraussetzung für Wi-Fi-Scans.';

  @override
  String get consentScanSsids => 'Nahe Wi-Fi-SSIDs scannen';

  @override
  String get consentAnalyzeSignal =>
      'Signalqualität und Interferenz analysieren';

  @override
  String get consentNoTracking =>
      'Torcav trackt oder teilt Ihren Standort niemals';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get clearWifiHistoryBody =>
      'Alle gespeicherten Wi-Fi-Scan-Sitzungen löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get cachedResultsWarning =>
      'Diese Liste ist etwas älter. Android begrenzt häufiges Scannen; in 30 Sekunden aktualisieren.';

  @override
  String get enableDeepScanBodyWifi =>
      'Deep Scan führt Banner-Grabbing und Exponierungsanalyse aus. Nur in Netzwerken nutzen, für die Sie autorisiert sind. Unbefugte Nutzung kann gegen Gesetze wie TCK 243/244 verstoßen.';

  @override
  String get iAmAuthorized => 'Ich bin autorisiert';

  @override
  String get iosWifiScanLimited =>
      'iOS: Wi-Fi-Scan-Ergebnisse sind durch Apple-APIs begrenzt. Aktives Scan-Auslösen und manche Netzwerkdetails sind nicht verfügbar.';

  @override
  String get allCategoriesLabel => 'Alle Kategorien (ein Paket)';

  @override
  String get autoLabel => 'Auto';

  @override
  String get dismissLabel => 'Schließen';

  @override
  String get applyLabel => 'Anwenden';

  @override
  String get openSettingsLabel => 'Einstellungen öffnen';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get encryptionAndConfigTitle => 'Verschlüsselung & Konfig';

  @override
  String get environmentScanTitle => 'Umgebungsscan';

  @override
  String get dnsTestFailedTitle => 'DNS-Test fehlgeschlagen';

  @override
  String get dnsTestFailedDesc =>
      'DNS-Testserver nicht erreichbar. Prüfen Sie Ihre Verbindung.';

  @override
  String get dnsHijackingDetectedTitle => 'DNS-Hijacking erkannt';

  @override
  String get dnsHijackingDetectedDesc =>
      'DNS-Antworten werden auf einen unerwarteten Server umgeleitet. Das kann auf einen Man-in-the-Middle-Angriff oder ISP-Eingriff hindeuten.';

  @override
  String get dnsConfigWarningTitle => 'DNS-Konfigurationswarnung';

  @override
  String get dnsConfigWarningDesc =>
      'Die DNS-Konfiguration hat potenzielle Probleme, die Privatsphäre oder Sicherheit beeinträchtigen können.';

  @override
  String get noIssuesDetected => 'Keine Probleme erkannt';

  @override
  String get retryInternetConnection =>
      'Erneut versuchen, sobald Internet verfügbar ist.';

  @override
  String get dnsHijackingRecommendation =>
      'Wechseln Sie sofort zu einem VPN. Ihre DNS-Anfragen werden manipuliert.';

  @override
  String get dnsConfigRecommendation =>
      'Prüfen Sie Ihre DNS-Einstellungen und erwägen Sie einen datenschutzfreundlichen DNS-Anbieter.';

  @override
  String openNetworksNearbyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offene Netze in der Nähe',
      one: '1 offenes Netz in der Nähe',
    );
    return '$_temp0';
  }

  @override
  String openNetworksNearbyDesc(int count) {
    return '$count unverschlüsselte(s) Netzwerk(e) in Reichweite erkannt. Offene Netzwerke sind trivial mitlesbar.';
  }

  @override
  String wpsEnabledNearbyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Netze mit aktivem WPS',
      one: '1 Netz mit aktivem WPS',
    );
    return '$_temp0';
  }

  @override
  String wpsEnabledNearbyDesc(int count) {
    return 'WPS ist bei $count Netzwerk(en) in der Nähe aktiv. Erlaubt der Router die PIN-Methode, lässt sich die PIN erraten und das Passwort umgehen.';
  }

  @override
  String get wpsRecommendation =>
      'Deaktivieren Sie WPS am Router. Sind es fremde Netzwerke, bedenken Sie, dass nahe APs unsicherer sein können.';

  @override
  String get renderingErrorTitle => 'Rendering-Fehler';

  @override
  String get renderingErrorBody =>
      'Beim Zeichnen dieses Bildschirms ist ein Fehler aufgetreten. Bitte starten Sie die App neu.';

  @override
  String get dbHealedNotice =>
      'Einige Ihrer Daten wurden zurückgesetzt, um ein Speicherproblem zu beheben. Bitte konfigurieren Sie ggf. Ihre vertrauenswürdigen Netzwerke neu.';

  @override
  String get pingStabilizerConsentTitle => 'Schnell-DNS einschalten';

  @override
  String get pingStabilizerConsentDesc =>
      'Auf deinem Telefon wird eine lokale VPN-Verbindung eingerichtet. Die DNS-Anfragen des Systems laufen darüber zum DNS-Server deiner Wahl, und Torcav misst die Latenz mit kleinen DNS-Anfragen. Spiel- oder Anrufverkehr wird dadurch weder beschleunigt noch bevorzugt.';

  @override
  String get pingStabilizerConsentRouting =>
      'Deine DNS-Anfragen gehen an den Server deiner Wahl (z. B. Cloudflare 1.1.1.1); er sieht die angefragten Namen und deine IP-Adresse. Torcav hat keinen eigenen Server und speichert nichts.';

  @override
  String get pingStabilizerConsentDns =>
      'Nur DNS-Anfragen laufen durch den Tunnel; Web-, Spiel- und Anrufverkehr bleibt draußen und nimmt seinen normalen Weg.';

  @override
  String get pingStabilizerConsentControl =>
      'Du kannst den Tunnel jederzeit über diesen Bildschirm oder die Benachrichtigung beenden.';

  @override
  String get pingStabilizerConsentAction => 'Starten';

  @override
  String get appTitleLong => 'Torcav Wi-Fi Analyzer';

  @override
  String get tosTitle => 'Nutzungsbedingungen';

  @override
  String get tosAcceptanceTitle => '1. Zustimmung';

  @override
  String get tosAcceptanceBody =>
      'Mit dem Zugriff auf oder der Nutzung von Torcav erklären Sie sich an diese Bedingungen gebunden. Wenn nicht, müssen Sie die Nutzung der App sofort einstellen.';

  @override
  String get tosAuthorizedTestingTitle => '2. nur autorisierte Tests';

  @override
  String get tosAuthorizedTestingBody =>
      'Sie sichern zu, die App nur für Netzwerke und Geräte zu nutzen, die Ihnen gehören oder für die Sie eine ausdrückliche, schriftliche Testerlaubnis haben. Unbefugter Zugriff auf Netzwerke ist strikt untersagt und kann in Ihrer Jurisdiktion strafbar sein.';

  @override
  String get tosDisclaimerTitle => '3. gewährleistungsausschluss';

  @override
  String get tosDisclaimerBody =>
      'Die App wird \"wie besehen\" und \"wie verfügbar\" bereitgestellt. Wir garantieren nicht, dass die App alle Sicherheitslücken findet oder ihre Ergebnisse zu 100 % korrekt sind. Nutzung auf eigene Gefahr.';

  @override
  String get tosLiabilityTitle => '4. haftungsbeschränkung';

  @override
  String get tosLiabilityBody =>
      'Die Entwickler haften in keinem Fall für Schäden (einschließlich, aber nicht beschränkt auf Daten- oder Gewinnverlust oder Betriebsunterbrechung), die aus der Nutzung oder Nichtnutzbarkeit der App entstehen.';

  @override
  String get tosModificationsTitle => '5. Änderungen';

  @override
  String get tosModificationsBody =>
      'Wir behalten uns vor, diese Bedingungen jederzeit zu ändern. Die weitere Nutzung der App nach Änderungen gilt als Zustimmung zu den neuen Bedingungen.';

  @override
  String get tosLastUpdated => 'Zuletzt aktualisiert: April 2026';

  @override
  String get legalNoticeTitle => 'Rechtlicher Hinweis';

  @override
  String get legalNoticeBody =>
      'Diese Anwendung ist ein Sicherheits-Audit-Werkzeug. Der Missbrauch dieser Software, um ohne Erlaubnis auf Netzwerke zuzugreifen oder sie zu überwachen, ist strikt untersagt.';

  @override
  String get privacyTitle => 'Datenschutzerklärung';

  @override
  String get privacyIntro =>
      'Torcav basiert auf dem Prinzip \"Privacy by Default\". Fast jedes Byte bleibt auf Ihrem Gerät — keine Konten, kein Cloud-Sync, keine Analytics, keine Werbung. Wenige Funktionen kontaktieren öffentliche technische Endpunkte (Cloudflare, Googles Captive-Portal-Probe, öffentliche DNS-Resolver, Googles STUN-Server) — diese sehen nur Ihre IP, nie eine Torcav-interne Kennung. Alle gespeicherten Daten lassen sich mit einem Tipp löschen.';

  @override
  String get privacyViewFullGithub => 'Vollständige Policy auf GitHub';

  @override
  String get privacyFullPolicyDesc =>
      'Die Kartenliste unten ist eine Zusammenfassung. Die kanonische, KVKK+DSGVO-formatierte Policy ist auf github.io gehostet.';

  @override
  String get privacyResponsibleTitle => 'Wer ist verantwortlich';

  @override
  String get privacyIndividualDev => 'Einzelentwickler';

  @override
  String privacyDevBody(String email) {
    return 'Torcav wird von einem Einzelentwickler (Halil İbrahim Avşar) betrieben, nicht von einer eingetragenen Firma. Sie erreichen den Verantwortlichen direkt unter $email.';
  }

  @override
  String get privacyDataCollectionTitle => 'Datenerhebung & Nutzung';

  @override
  String get privacyWifiAnalysisTitle => 'Wi-Fi- & Netzwerkanalyse';

  @override
  String get privacyWifiAnalysisBody =>
      'SSID/BSSID/RSSI-Metadaten und Sicherheits-Flags (WPA2/WPA3/WPS/PMF) naher Netze werden über die OS-Scan-API gelesen. Die Daten bleiben in einer lokalen, verschlüsselten SQLite-Datenbank. Sie werden nie hochgeladen.';

  @override
  String get privacyLanInventoryTitle => 'LAN-Geräteinventar';

  @override
  String get privacyLanInventoryBody =>
      'Bei einem LAN-Scan erfasst die App IP/MAC/Hostname/Hersteller/offene Ports der Geräte im selben Netzwerk. Das kann fremde Geräte einschließen — Anonymisierung ist für Exporte standardmäßig aktiv.';

  @override
  String get privacyLocationTitle => 'Standortberechtigung (nur Wi-Fi)';

  @override
  String get privacyLocationBody =>
      'Android verlangt die Standortberechtigung für Wi-Fi-Scans. Torcav nutzt sie ausschließlich dafür — wir lesen keine GPS-Koordinaten und tracken keine Bewegung. Bei geschlossener App wird der Standort nicht verwendet.';

  @override
  String get privacySensorsTitle => 'Sensoren & Heatmap';

  @override
  String get privacySensorsBody =>
      'Die Signalkarte nutzt Bewegungssensoren und Kompass, um deinem Weg durch die Wohnung zu folgen. Weder Kamera noch GPS werden verwendet.';

  @override
  String get privacyAiTitle => 'KI / Lokale Klassifizierung';

  @override
  String get privacyAiBody =>
      'Die Gerätetyp-Erkennung nutzt ein lokales ONNX-Modell. Keine Hersteller- oder Gerätedaten verlassen das Gerät.';

  @override
  String get privacyExternalEndpointsTitle => 'Externe Endpunkte';

  @override
  String get privacyCloudflareTitle => 'Cloudflare-Speedtest';

  @override
  String get privacyCloudflareBody =>
      '„Messen und verbessern“ und die Geschwindigkeitstest-Seite laden 10 Sekunden lang von speed.cloudflare.com herunter und 10 Sekunden lang hoch; das Datenvolumen skaliert mit Ihrer Leitungsgeschwindigkeit (etwa 250 MB bei 100 Mbit/s, ein Vielfaches davon bei einer Gigabit-Leitung). Cloudflare sieht Ihre IP — es wird keine Torcav-Kennung oder Telemetrie angehängt.';

  @override
  String get privacyDnsProbesTitle => 'Öffentliche DNS-Proben';

  @override
  String get privacyDnsProbesBody =>
      'Für den DNS-Vergleich wird google.com bei 1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS und AdGuard abgefragt (ohne Nutzerkennung). Der DNS-Test fragt deinen Resolver außerdem nach: google.com und cloudflare.com, whoami.akamai.net (wer antwortet), dem absichtlich falsch signierten dnssec-failed.org (DNSSEC-Test) und einem zufälligen, nicht existierenden Namen (Entführungstest). Die Hintergrundprüfung fragt 1.1.1.1 nur, wenn das DNS des Routers nicht antwortet. Mit Schnell-DNS gehen deine Anfragen an den gewählten Server; die Latenz wird mit cloudflare.com-Anfragen gemessen.';

  @override
  String get privacyCaptivePortalTitle => 'Captive-Portal-Probe';

  @override
  String get privacyCaptivePortalBody =>
      'connectivitycheck.gstatic.com erhält eine einfache Anfrage zur Captive-Portal-Erkennung – dieselbe Probe führt Android selbst aus. Mit eingeschalteter Hintergrundüberwachung wiederholt die App sie etwa alle 30 Minuten, um zu sehen, ob dein WLAN das Internet erreicht.';

  @override
  String get privacyBreachCheckTitle =>
      'Passwort-Leck-Prüfung (Have I Been Pwned)';

  @override
  String get privacyBreachCheckBody =>
      'Die Leck-Prüfung fragt api.pwnedpasswords.com per k-Anonymität ab: Das Passwort wird auf diesem Gerät SHA-1-gehasht und nur die ersten 5 Zeichen des Hashes werden gesendet. Das vollständige Passwort oder der volle Hash verlässt das Telefon nie; nichts wird protokolliert oder gespeichert.';

  @override
  String get privacyNoTrackersTitle =>
      'Keine Analytics, keine Tracker, keine Werbung';

  @override
  String get privacyNoTrackersBody =>
      'In v1.0 gibt es null Analytics-SDKs, null Werbe-IDs, null Crash-Reporting-Dienste. Beim App-Start wird nicht nach Hause telefoniert.';

  @override
  String get privacyRetentionTitle => 'Aufbewahrung & Löschung';

  @override
  String get privacyConfigRetentionTitle => 'Konfigurierbare Aufbewahrung';

  @override
  String get privacyConfigRetentionBody =>
      'Einstellungen → Datenschutz erlaubt Aufbewahrungsfenster (7-365 Tage) für Scanverlauf, Geschwindigkeitstests (einschließlich Diagnoseeinträgen) und Sicherheitsereignisse. Standard sind 30 Tage. Ältere Einträge werden automatisch gelöscht.';

  @override
  String get privacyWipeLocalDataTitle => 'Alle lokalen Daten löschen';

  @override
  String get privacyWipeLocalDataBody =>
      'Ein Tipp in Einstellungen → Datenschutz löscht jeden gespeicherten Eintrag: Scans, Geräte, Sicherheitsereignisse, Heatmap-Sitzungen, LAN-Verlauf, Exporte. Unumkehrbar.';

  @override
  String get privacyRightsTitle => 'Ihre Rechte';

  @override
  String get privacyKvkkGdprTitle => 'KVKK (Türkei) + DSGVO (EU/EWR)';

  @override
  String privacyRightsBody(String email) {
    return 'Sie können Auskunft, Berichtigung, Löschung oder Übertragbarkeit Ihrer Daten verlangen. Zum Löschen ist der In-App-Button \"Alles löschen\" der schnellste Weg. Für andere Anliegen: E-Mail an $email — Antwort innerhalb von 30 Tagen.';
  }

  @override
  String get privacyChildrenTitle => 'Privatsphäre von Kindern';

  @override
  String get privacyChildrenBody =>
      'Torcav richtet sich nicht an Nutzer unter 13 Jahren und setzt voraus, dass der Nutzer alt genug ist, Verantwortung für das gescannte Netzwerk zu übernehmen.';

  @override
  String get privacyAuthorisedUseTitle => 'Nur autorisierte Nutzung';

  @override
  String get privacyAuthorisedUseBody =>
      'Nutzen Sie Torcav in Netzwerken, die Ihnen gehören oder für die Sie ausdrücklich autorisiert sind. Aktive LAN-Erkennung und Port-Scans in fremden Netzwerken können gegen türkisches, EU- und US-Recht verstoßen.';

  @override
  String get privacyContactLabel => 'Kontakt';

  @override
  String get privacyEffectiveDate => 'Gültig ab 30.12.2026 • Version 1.0';

  @override
  String get hardeningTitle => 'Router-Härtung';

  @override
  String get hardeningMarkDone => 'Als erledigt markieren';

  @override
  String get hardeningOpenAdmin => 'Admin-Panel öffnen';

  @override
  String get hardeningStepsTitle => 'Schritte';

  @override
  String get hardeningMenuHintsTitle => 'Übliche Menünamen';

  @override
  String get hardeningCriticalBadge => 'Kritisch';

  @override
  String get hardeningChangeAdminPasswordTitle =>
      'Router-Admin-Passwort ändern';

  @override
  String get hardeningChangeAdminPasswordBody =>
      'Standard-Zugangsdaten (admin/admin, admin/password) sind öffentlich dokumentiert. Jeder in Ihrem Wi-Fi kann das Admin-Panel öffnen und Einstellungen umschreiben — DNS kapern, Verkehr umleiten, Sie aussperren.';

  @override
  String get hardeningChangeAdminPasswordStep1 =>
      'Tippen Sie oben auf ADMIN-PANEL ÖFFNEN. Ihr Browser öffnet die Router-Login-Seite.';

  @override
  String get hardeningChangeAdminPasswordStep2 =>
      'Melden Sie sich an. Probieren Sie \"admin\" als Benutzername und \"admin\" oder \"password\" als Passwort, falls nie geändert.';

  @override
  String get hardeningChangeAdminPasswordStep3 =>
      'Suchen Sie ein Menü namens \"Administration\", \"System\", \"Maintenance\" oder \"Konto\".';

  @override
  String get hardeningChangeAdminPasswordStep4 =>
      'Suchen Sie dort nach \"Login password\", \"Admin password\" oder \"Passwort ändern\".';

  @override
  String get hardeningChangeAdminPasswordStep5 =>
      'Wählen Sie ein NEUES Passwort — mindestens 12 Zeichen, mit Groß-/Kleinbuchstaben, Zahlen und Symbol.';

  @override
  String get hardeningChangeAdminPasswordStep6 =>
      'Speichern / Übernehmen. Der Router startet ggf. ~30 Sekunden neu.';

  @override
  String get hardeningChangeAdminPasswordStep7 =>
      'Notieren Sie das neue Passwort an einem sicheren Ort.';

  @override
  String get hardeningChangeAdminPasswordStep8 =>
      'Danach hier zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningUseWpa3OrWpa2AesTitle => 'WPA3 nutzen, Fallback WPA2-AES';

  @override
  String get hardeningUseWpa3OrWpa2AesBody =>
      'WPA3 ist der moderne Wi-Fi-Verschlüsselungsstandard. WPA/TKIP und WEP sind in Minuten knackbar.';

  @override
  String get hardeningDisableWpsTitle => 'WPS deaktivieren';

  @override
  String get hardeningDisableWpsBody =>
      'Ist die PIN-Methode von WPS aktiv, kann ein Angreifer die PIN durchprobieren und so an dein Passwort kommen. Ausschalten.';

  @override
  String get hardeningEnablePmfTitle => 'PMF / 802.11w aktivieren';

  @override
  String get hardeningEnablePmfBody =>
      'Protected Management Frames verhindern, dass Angreifer Ihre Geräte aus dem Netz werfen.';

  @override
  String get hardeningEnableGuestNetworkTitle => 'Gastnetzwerk aktivieren';

  @override
  String get hardeningEnableGuestNetworkBody =>
      'Eine zweite SSID für Besucher und IoT-Geräte hält Ihr privates Netzwerk sicher.';

  @override
  String get hardeningDisableRemoteAdminTitle =>
      'Fern-/WAN-Administration deaktivieren';

  @override
  String get hardeningDisableRemoteAdminBody =>
      'Ist das Admin-Panel aus dem Internet erreichbar, kann jeder Standard-Passwörter durchprobieren.';

  @override
  String get hardeningUpdateFirmwareTitle => 'Firmware aktualisieren';

  @override
  String get hardeningUpdateFirmwareBody =>
      'Die meisten Heimrouter haben bekannte Lücken, die Hersteller still patchen.';

  @override
  String get hardeningStrongPassphraseTitle => 'Starke Wi-Fi-Passphrase nutzen';

  @override
  String get hardeningStrongPassphraseBody =>
      '12+ Zeichen, gemischte Groß-/Kleinschreibung, nie von anderem Dienst wiederverwendet.';

  @override
  String gatewayCopyError(String ip) {
    return 'Browser konnte nicht automatisch geöffnet werden. Gateway-IP $ip wurde kopiert — fügen Sie sie in die Adresszeile Ihres Browsers ein.';
  }

  @override
  String gatewayCopied(String ip) {
    return 'Gateway-IP $ip in die Zwischenablage kopiert.';
  }

  @override
  String get hardeningConnectWifiHint =>
      'Verbinden Sie sich mit Ihrem Heim-Wi-Fi, um Fortschritt pro Router zu verfolgen. Die Checkliste funktioniert auch ohne Verbindung.';

  @override
  String get progressLabel => 'Fortschritt';

  @override
  String get tapToCopy => 'zum Kopieren tippen';

  @override
  String get hardeningOpenAdminDesc => 'Router-Login-Seite im Browser öffnen';

  @override
  String get hardeningConnectWifiRequired => 'Zuerst mit Wi-Fi verbinden';

  @override
  String get hardeningGatewayHintDisconnected =>
      'Sobald verbunden, erscheint oben die Gateway-IP und der Button öffnet Ihren Browser.';

  @override
  String get hardeningGatewayHintConnected =>
      'Öffnet sich nichts? Tippen Sie oben auf die Gateway-IP, um sie zu kopieren, und fügen Sie sie in die Adresszeile ein (Chrome, Firefox usw.).';

  @override
  String get whyThisMattersLabel => 'Warum das wichtig ist';

  @override
  String get markAsTodoLabel => 'Als offen markieren';

  @override
  String get vpnRecommendation =>
      'Nutzen Sie in unbekannten oder nicht vertrauenswürdigen Netzwerken ein vertrauenswürdiges VPN.';

  @override
  String get exportLocalDataTitle => 'Alles, was auf dem Handy liegt';

  @override
  String get exportLocalDataDesc =>
      'Ihre Daten auf diesem Gerät, in Ihrer Hand. Kategorie wählen und als JSON teilen oder speichern.';

  @override
  String get exportCategoryLabel => 'Kategorie';

  @override
  String get exportFormatLabel => 'Format';

  @override
  String get jsonExportLabel => 'JSON — vollständig, maschinenlesbar';

  @override
  String get csvExportLabel => 'CSV — öffnet in Excel/Sheets';

  @override
  String get csvSingleCategoryOnlyLabel => 'CSV — nur eine Kategorie';

  @override
  String get htmlExportLabel => 'HTML — im Browser ansehbar';

  @override
  String get anonymizeIdentifiersLabel => 'Kennungen anonymisieren';

  @override
  String get anonymizeIdentifiersDesc =>
      'Letzte 3 Oktette von BSSID/MAC maskieren, SSID und Hostname schwärzen.';

  @override
  String get noIdentifiersToMaskDesc =>
      'Diese Kategorie enthält keine maskierbaren Kennungen.';

  @override
  String get exportingLabel => 'Exportiere…';

  @override
  String exportAsLabel(String format) {
    return 'ALS $format EXPORTIEREN';
  }

  @override
  String get exportPrivacyNote =>
      'Bleibt auf Ihrem Gerät, bis Sie es teilen. Nichts wird an einen Server gesendet.';

  @override
  String get categoryWifiScanHistory => 'Wi-Fi-Scan-Verlauf';

  @override
  String get categorySpeedTestResults => 'Speedtest-Ergebnisse';

  @override
  String get categorySecurityEvents => 'Sicherheitsereignisse';

  @override
  String get categoryKnownAndTrustedNetworks =>
      'Bekannte + vertraute Netzwerke';

  @override
  String get categoryChannelRatingsHistory => 'Kanalbewertungs-Verlauf';

  @override
  String get categoryHeatmapSessions => 'Heatmap-Sitzungen';

  @override
  String get categoryLanScanLatest => 'LAN-Scan (aktuell)';

  @override
  String get categoryDeviceLabelOverrides => 'Geräte-Label-Überschreibungen';

  @override
  String get categoryPinnedNetworks => 'Angeheftete Netzwerke';

  @override
  String get categoryScoreHistory => 'Security-Score-Verlauf';

  @override
  String get categoryNetworkContextOverrides =>
      'Netzwerkkontext-Überschreibungen';

  @override
  String get categoryRouterHardeningProgress => 'Router-Härtungsfortschritt';

  @override
  String get macRandomizedLabel => 'MAC randomisiert';

  @override
  String get notificationsBlockedTitle => 'Benachrichtigungen sind blockiert';

  @override
  String get notificationsBlockedDesc =>
      'Das Live-Ping-HUD lebt in der Benachrichtigungsleiste. Ohne Benachrichtigungen sehen Sie beim Gaming keinen Ping. Auf MIUI/Xiaomi zusätzlich \"Auf Sperrbildschirm anzeigen\" und \"Schwebende Benachrichtigungen\" aktivieren.';

  @override
  String get liveLatencyLabel => 'Live-Latenz';

  @override
  String get latencyStatLabel => 'Latenz';

  @override
  String get jitterStatLabel => 'Jitter';

  @override
  String get lossStatLabel => 'Verlust';

  @override
  String baselineLatencyLabel(String ms) {
    return 'Basiswert (vor Tunnel): $ms ms';
  }

  @override
  String jitterThresholdLabel(String ms) {
    return 'Jitter-Alarmschwelle: $ms ms';
  }

  @override
  String get dnsLabel => 'DNS';

  @override
  String get notNowLabel => 'Nicht jetzt';

  @override
  String get newNetworkLabel => '+ Neu';

  @override
  String get goneNetworkLabel => 'Weg';

  @override
  String get hiddenNetworkLabel => '[Versteckt]';

  @override
  String get randomizedMacDetectedLabel => 'Randomisierte MAC erkannt';

  @override
  String get howPingStabilizerWorksTitle => 'So funktioniert Schnell-DNS';

  @override
  String get stabilizerExplainerSubtitle =>
      'Läuft auf deinem Gerät; ändert nur das DNS und beobachtet deine Verbindung.';

  @override
  String get whatItDoesTitle => 'Was er tut';

  @override
  String get whatItDoesBullet1 =>
      'Richtet auf deinem Telefon eine lokale VPN-Verbindung ein. Nur die DNS-Anfragen des Systems laufen hinein; anderer Verkehr nicht, und nichts läuft über einen Torcav-Server.';

  @override
  String get whatItDoesBullet2 =>
      'Schickt DNS-Anfragen an den Server deiner Wahl. Mit automatischer Auswahl (Standard) misst er die Server regelmäßig und wechselt, wenn einer deutlich schneller ist.';

  @override
  String get whatItDoesBullet3 =>
      'Beobachtet Latenz, Jitter und Paketverlust; hält ein Problem länger als ein paar Sekunden an, warnt er dich und sagt dir, was du tun kannst. Ist es vorbei, verschwindet die Warnung von selbst.';

  @override
  String get whatItDoesBullet4 =>
      'Jitter ist die geglättete durchschnittliche Latenzänderung zwischen aufeinanderfolgenden Messungen (die RFC-3550-Methode, die Anruf-Apps nutzen). Gemessen wird mit kleinen Anfragen an den gewählten DNS-Server; deine Latenz zu einem Spielserver kann abweichen.';

  @override
  String get whatItDoesNotTitle => 'Was er NICHT tut';

  @override
  String get whatItDoesNotBullet1 =>
      'Er kann die Route Ihres ISP zum Gameserver nicht physisch verkürzen — das kann keine On-Device-App.';

  @override
  String get whatItDoesNotBullet2 =>
      'Er ersetzt keinen bezahlten VPN-/Relay-Dienst wie ExitLag oder WTFast (die routen über eigene Server; hier ist alles lokal).';

  @override
  String get whatItDoesNotBullet3 =>
      'Er priorisiert oder markiert den Verkehr anderer Apps nicht (kein QoS): Spiel- und Anrufpakete laufen genau wie vorher.';

  @override
  String get risksAndThingsToKnowTitle => 'Risiken & Wissenswertes';

  @override
  String get risksBullet1 =>
      'Android zeigt ein Schlüsselsymbol, solange der Tunnel aktiv ist — normal und vom System vorgeschrieben.';

  @override
  String get risksBullet2 =>
      'Android betreibt immer nur ein VPN. Ist ein anderes VPN aktiv (Firmen-VPN, Werbeblocker …), warnt Torcav dich vorher; startest du trotzdem, wird jenes VPN getrennt. Wird später ein anderes VPN eingeschaltet, stoppt Schnell-DNS.';

  @override
  String get risksBullet3 =>
      'Eine dauerhafte Live-Benachrichtigung (aktueller Ping + Stopp-Button) bleibt in der Leiste, solange der Tunnel läuft — das ist Ihr In-Game-HUD; nicht wegwischen.';

  @override
  String get risksBullet4 =>
      'Auf Xiaomi/MIUI, OnePlus/OxygenOS und ähnlichen Skins müssen Sie Torcav ggf. unter Einstellungen → Benachrichtigungen und Einstellungen → Akku → Keine Einschränkungen erlauben, sonst versteckt das OS die Benachrichtigung.';

  @override
  String get risksBullet5 =>
      'Der automatische Wechsel ändert, welcher Server deine Anfragen beantwortet, solange der Tunnel läuft. Stoppt Schnell-DNS, nutzt das Telefon wieder seine eigene DNS-Einstellung.';

  @override
  String get risksBullet6 =>
      'Im Betrieb sendet er eine kleine DNS-Anfrage pro Sekunde (etwa 0,6 MB pro Stunde); bei ausgeschaltetem Bildschirm ohne Anruf eine alle 10 Sekunden. Im Mobilfunk kann er den Akku etwas schneller leeren; schalte ihn aus, wenn du fertig bist.';

  @override
  String bssidLabel(String bssid) {
    return 'BSSID: $bssid';
  }

  @override
  String gatewayWithIpLabel(String gateway) {
    return 'GATEWAY: $gateway';
  }

  @override
  String get trustedBadge => 'Vertraut';

  @override
  String get identifiedBadge => 'Identifiziert';

  @override
  String authEstablishedLabel(String date) {
    return 'AUTH: BESTÄTIGT $date';
  }

  @override
  String get revokeTrustTooltip => 'Vertrauen entziehen';

  @override
  String get apsLabel => 'APs';

  @override
  String get openLabel => 'Offen';

  @override
  String get wpsLabel => 'WPS';

  @override
  String get wepLabel => 'WEP';

  @override
  String get publicWifiLabel => 'Öffentliches Wi-Fi';

  @override
  String get guestNetworkLabel => 'Gastnetzwerk';

  @override
  String get publicWifiDesc =>
      'Offenes oder nicht vertrauenswürdiges Netzwerk — gehen Sie davon aus, dass Verkehr mitgelesen werden kann.';

  @override
  String get guestNetworkDesc =>
      'Sie sind in einem Gast-Segment. Standardmäßig als nicht vertrauenswürdig behandeln.';

  @override
  String get tipVpnTitle => 'VPN nutzen';

  @override
  String get tipVpnBody =>
      'Tunneln Sie Verkehr durch ein vertrauenswürdiges VPN, bevor Sie Sensibles senden. Das eingebaute OS-VPN reicht den meisten.';

  @override
  String get tipHttpsTitle => 'HTTPS prüfen';

  @override
  String get tipHttpsBody =>
      'Zugangsdaten nur auf Seiten mit geschlossenem Schloss eingeben. Zertifikatswarnungen ablehnen — so hebeln Angreifer TLS aus.';

  @override
  String get tipSensitiveTitle => 'Sensibles verschieben';

  @override
  String get tipSensitiveBody =>
      'Banking, Zahlungen, Passwort-Resets und Logins vermeiden, bis Sie wieder in einem vertrauten Netzwerk sind.';

  @override
  String get tipDnsTitle => 'DNS-Gesundheit prüfen';

  @override
  String get tipDnsBody =>
      'Öffentliche Hotspots können DNS kapern. Führen Sie hier einen DNS-Test aus, um sicherzugehen, dass Antworten nicht umgeschrieben werden.';

  @override
  String evilTwinPrefix(String confidence) {
    return 'EVIL TWIN · $confidence';
  }

  @override
  String get whatIsEvilTwinTitle => 'Was ist ein Evil Twin?';

  @override
  String get whyItMattersTitle => 'Warum ist das wichtig?';

  @override
  String get whatWeObservedTitle => 'Was wir beobachtet haben';

  @override
  String get whatLookedLegitimateTitle => 'Was legitim aussah';

  @override
  String get whatYouShouldDoTitle => 'Was Sie tun sollten';

  @override
  String get hardeningUseWpa3OrWpa2AesStep1 =>
      'Admin-Panel über den Button oben öffnen.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep2 =>
      'Wireless-Bereich suchen: \"Wireless\", \"Wi-Fi\" oder \"WLAN\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep3 =>
      'Sicherheits-/Verschlüsselungseinstellung suchen — meist \"Security mode\", \"Authentication\" oder \"Encryption\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep4 =>
      'Die stärkste Option in dieser Reihenfolge wählen: WPA3-Personal > WPA2/WPA3 gemischt > WPA2-Personal (AES). Alles mit \"WPA-PSK\", \"TKIP\", \"WEP\" oder \"Open\" meiden — unsicher.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep5 =>
      'Falls nach WPA3-Personal ein altes Gerät (Smart-Lampe, Drucker, älteres Handy) ausfällt, auf \"WPA2/WPA3 gemischt\" wechseln — alte Geräte verbinden sich, neue nutzen weiter WPA3.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep6 =>
      'Bei getrennten 2,4-GHz- und 5-GHz-Einstellungen BEIDE Bänder ändern.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep7 =>
      'Speichern / Übernehmen. Geräte trennen sich kurz — sie verbinden sich in Sekunden neu.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep8 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningDisableWpsStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningDisableWpsStep2 => 'Wireless-/Wi-Fi-Bereich suchen.';

  @override
  String get hardeningDisableWpsStep3 =>
      'Untermenü \"WPS\", \"Easy Setup\", \"Quick Connect\" oder einen WPS-Tab in den Wireless-Einstellungen suchen.';

  @override
  String get hardeningDisableWpsStep4 =>
      'WPS-Schalter auf AUS / Deaktiviert stellen.';

  @override
  String get hardeningDisableWpsStep5 =>
      'Manche Router haben zusätzlich eine physische WPS-Taste — auch die funktioniert dann nicht mehr, genau das ist das Ziel.';

  @override
  String get hardeningDisableWpsStep6 => 'Speichern / Übernehmen.';

  @override
  String get hardeningDisableWpsStep7 =>
      'Neue Geräte verbinden Sie künftig einfach per Wi-Fi-Passwort. Kostet 10 Sekunden extra, entfernt einen ernsten Angriffspfad.';

  @override
  String get hardeningDisableWpsStep8 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningEnablePmfStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningEnablePmfStep2 => 'Zum Wireless-/Wi-Fi-Bereich gehen.';

  @override
  String get hardeningEnablePmfStep3 =>
      'In \"Advanced\" oder \"Wireless Security\" nach \"PMF\", \"802.11w\" oder \"Management Frame Protection\" suchen.';

  @override
  String get hardeningEnablePmfStep4 =>
      'Auf \"Required\" stellen, wenn alle Geräte neu sind (letzte ~5 Jahre). Sehen ältere Geräte das Netz nicht mehr, auf \"Optional / Capable\" wechseln — hilft immer noch, nur weniger strikt.';

  @override
  String get hardeningEnablePmfStep5 =>
      'Finden Sie die Einstellung gar nicht, steckt sie evtl. im WPA3-Modus (Punkt 2 oben deckt es dann ab). In dem Fall auch hier ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningEnablePmfStep6 => 'Speichern / Übernehmen.';

  @override
  String get hardeningEnablePmfStep7 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningEnableGuestNetworkStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningEnableGuestNetworkStep2 =>
      'Menü \"Guest Network\", \"Gast-WLAN\" oder \"Multi-SSID\" suchen.';

  @override
  String get hardeningEnableGuestNetworkStep3 =>
      'Aktivieren. Anderen Namen als das Haupt-Wi-Fi vergeben — heißt das Hauptnetz \"Home\", nennen Sie das Gastnetz \"Home-Guest\".';

  @override
  String get hardeningEnableGuestNetworkStep4 =>
      'Passwort setzen. Es darf einfacher sein als das Hauptpasswort (Gäste tippen es), aber trotzdem 10+ Zeichen.';

  @override
  String get hardeningEnableGuestNetworkStep5 =>
      'Einstellung \"Client Isolation\", \"AP Isolation\" oder \"Gastnetz-Isolation\" suchen und EINSCHALTEN. Gastgeräte können dann weder untereinander noch mit Ihrem privaten Netz reden.';

  @override
  String get hardeningEnableGuestNetworkStep6 =>
      'IoT-Geräte (Smart-Stecker, Kameras, Saugroboter, Smart TV) ins Gastnetz umziehen — mit dem neuen Passwort verbinden.';

  @override
  String get hardeningEnableGuestNetworkStep7 => 'Speichern / Übernehmen.';

  @override
  String get hardeningEnableGuestNetworkStep8 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningDisableRemoteAdminStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningDisableRemoteAdminStep2 =>
      'Zu \"Administration\", \"System Tools\" oder \"Security\" gehen.';

  @override
  String get hardeningDisableRemoteAdminStep3 =>
      'Einstellung \"Remote Management\", \"Web Access from WAN\" oder \"Remote admin\" suchen.';

  @override
  String get hardeningDisableRemoteAdminStep4 =>
      'Auf AUS / Deaktiviert stellen.';

  @override
  String get hardeningDisableRemoteAdminStep5 =>
      'Bei der Gelegenheit auch \"Cloud / Remote App access\" prüfen (TP-Link Tether, Asus Router App, Mi Wi-Fi). Wenn Sie die App nicht aktiv nutzen, ebenfalls ausschalten.';

  @override
  String get hardeningDisableRemoteAdminStep6 => 'Speichern / Übernehmen.';

  @override
  String get hardeningDisableRemoteAdminStep7 =>
      'Sie können den Router weiterhin von zu Hause verwalten — nur der Fern-/Internet-Pfad ist geschlossen.';

  @override
  String get hardeningDisableRemoteAdminStep8 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningUpdateFirmwareStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningUpdateFirmwareStep2 =>
      'Menü \"Firmware Update\", \"System Update\", \"Online Upgrade\" oder \"Maintenance\" suchen.';

  @override
  String get hardeningUpdateFirmwareStep3 =>
      '\"Check for update\" oder \"Online check\" antippen. Der Router sucht beim Hersteller nach einer neueren Version.';

  @override
  String get hardeningUpdateFirmwareStep4 =>
      'Wird ein Update angeboten, installieren. Der Router startet 2–5 Minuten neu — währenddessen NICHT vom Strom trennen, sonst droht ein Totalschaden.';

  @override
  String get hardeningUpdateFirmwareStep5 =>
      'Danach im selben Menü nach \"Auto update\" / \"Automatic upgrade\" suchen und einschalten, falls vorhanden.';

  @override
  String get hardeningUpdateFirmwareStep6 =>
      'Ältere Router haben kein Online-Update. Dann Modell vom Geräteaufkleber notieren, Herstellerseite durchsuchen, neueste Firmware laden und die Option \"Manual upload\" im selben Menü nutzen.';

  @override
  String get hardeningUpdateFirmwareStep7 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get hardeningStrongPassphraseStep1 => 'Admin-Panel öffnen.';

  @override
  String get hardeningStrongPassphraseStep2 =>
      'Zu \"Wireless\", \"Wi-Fi\" oder \"WLAN\" gehen.';

  @override
  String get hardeningStrongPassphraseStep3 =>
      'Passwortfeld suchen — \"Wireless password\", \"Pre-Shared Key (PSK)\", \"Wireless Key\" oder schlicht \"Password\".';

  @override
  String get hardeningStrongPassphraseStep4 =>
      'Durch eine NEUE Passphrase ersetzen: mindestens 12 Zeichen, mit Groß-/Kleinbuchstaben, Zahlen und Symbol. Wörterbuchwörter und Persönliches (Geburtstage, Tiernamen) meiden.';

  @override
  String get hardeningStrongPassphraseStep5 =>
      'Guter Trick: drei zusammenhanglose Wörter plus Zahl, z. B. \"correct-horse-battery-9\". Lange Passphrasen sind schwerer zu knacken als kurze komplexe.';

  @override
  String get hardeningStrongPassphraseStep6 =>
      'Bei getrennten 2,4-GHz- und 5-GHz-Netzen BEIDE ändern.';

  @override
  String get hardeningStrongPassphraseStep7 =>
      'Speichern / Übernehmen. Alle Geräte trennen sich — neues Passwort überall neu eingeben.';

  @override
  String get hardeningStrongPassphraseStep8 =>
      'Passwort notieren (Passwortmanager, Zettel am Kühlschrank für Gäste — was für Sie funktioniert).';

  @override
  String get hardeningStrongPassphraseStep9 =>
      'Hierher zurückkehren und ALS ERLEDIGT MARKIEREN antippen.';

  @override
  String get severity_critical => 'Kritisch';

  @override
  String get severity_high => 'Hoch';

  @override
  String get severity_medium => 'Mittel';

  @override
  String get severity_low => 'Niedrig';

  @override
  String get severity_info => 'Info';

  @override
  String get rule_scan_deep_scan_active_title => 'Aktives Probing aktiv';

  @override
  String get rule_scan_deep_scan_active_desc =>
      'Deep Scan ist aktiviert und führt eingriffstiefere Netzwerktests aus.';

  @override
  String get rule_scan_deep_scan_active_rec =>
      'Nur in eigenen oder ausdrücklich freigegebenen Netzwerken verwenden.';

  @override
  String get rule_wifi_open_network_title => 'Offenes Netzwerk';

  @override
  String get rule_wifi_open_network_desc =>
      'Keine Verschlüsselung. Personen in der Nähe sehen, welche Seiten du aufrufst, und können alles ohne HTTPS mitlesen.';

  @override
  String get rule_wifi_open_network_rec =>
      'Sensible Aktivitäten vermeiden. Vertrauenswürdiges VPN oder anderes Netzwerk bevorzugen.';

  @override
  String get rule_wifi_wep_title => 'WEP-Verschlüsselung';

  @override
  String get rule_wifi_wep_desc => 'WEP ist veraltet und schnell knackbar.';

  @override
  String get rule_wifi_wep_rec => 'AP sofort auf WPA2 oder WPA3 umstellen.';

  @override
  String get rule_wifi_legacy_wpa_title => 'Veraltetes WPA';

  @override
  String get rule_wifi_legacy_wpa_desc =>
      'WPA/TKIP ist älter und gegen moderne Angriffstechniken schwächer.';

  @override
  String get rule_wifi_legacy_wpa_rec =>
      'AP und Clients auf WPA2/WPA3 aufrüsten.';

  @override
  String get rule_wifi_hidden_ssid_title => 'Versteckte SSID';

  @override
  String get rule_wifi_hidden_ssid_desc =>
      'Versteckte SSIDs sind trotzdem auffindbar und können Kompatibilität verschlechtern.';

  @override
  String get rule_wifi_hidden_ssid_rec =>
      'Eine versteckte SSID allein ist kein Schutz. Auf starke Verschlüsselung setzen.';

  @override
  String get rule_wifi_very_weak_signal_title => 'Sehr schwaches Signal';

  @override
  String get rule_wifi_very_weak_signal_desc =>
      'Schwaches Signal kann auf instabile Links und Spoofing-Anfälligkeit hindeuten.';

  @override
  String get rule_wifi_very_weak_signal_rec =>
      'Näher an den AP gehen oder BSSID-Konsistenz prüfen.';

  @override
  String get rule_wifi_wps_enabled_title => 'WPS aktiviert';

  @override
  String get rule_wifi_wps_enabled_desc =>
      'WPS ist an. Erlaubt der Router die WPS-PIN, lässt sie sich erraten und das Passwort umgehen; WPS per Taste ist deutlich weniger angreifbar. Der Scan sieht nicht, welche Methode aktiv ist.';

  @override
  String get rule_wifi_wps_enabled_rec =>
      'Schalte WPS in den Router-Einstellungen aus; zum Verbinden neuer Geräte reicht das Passwort.';

  @override
  String get rule_wifi_pmf_not_enforced_title =>
      'Management-Frames ungeschützt';

  @override
  String get rule_wifi_pmf_not_enforced_desc =>
      'Dieser Access Point erzwingt keine Protected Management Frames (PMF / 802.11w) und erlaubt so Deauthentication-Angriffe.';

  @override
  String get rule_wifi_pmf_not_enforced_rec =>
      'PMF in den Router-Einstellungen aktivieren (oft \"802.11w\" oder \"Management Frame Protection\").';

  @override
  String get rule_wifi_suspicious_sibling_ap_title => 'Möglicher Evil Twin';

  @override
  String get rule_wifi_suspicious_sibling_ap_desc =>
      'Ein Zugangspunkt in der Nähe nutzt den Namen dieses Netzes mit viel schwächerer oder ohne Verschlüsselung. So sieht eine Nachahmung aus.';

  @override
  String get rule_wifi_suspicious_sibling_ap_rec =>
      'Prüfe, mit welchem du verbunden bist, bevor du Passwörter eingibst.';

  @override
  String get rule_wifi_suspicious_ssid_title => 'Verdächtiger Netzwerkname';

  @override
  String get rule_wifi_suspicious_ssid_desc =>
      'Diese SSID entspricht üblichen Honeypot-/Köder-Mustern (z. B. \"Free WiFi\"), mit denen Angreifer Nutzer täuschen.';

  @override
  String get rule_wifi_suspicious_ssid_rec =>
      'Netzwerk vor dem Verbinden beim Betreiber verifizieren. Falls nötig, nur mit VPN verbinden.';

  @override
  String get rule_wifi_high_channel_congestion_title => 'Hohe Kanalüberlastung';

  @override
  String get rule_wifi_high_channel_congestion_desc =>
      'Starke Überlastung auf diesem Kanal verschlechtert Performance und Verbindungsstabilität.';

  @override
  String get rule_wifi_high_channel_congestion_rec =>
      'Den Netzwerk-Admin bitten, auf einen freieren Kanal zu wechseln.';

  @override
  String get rule_wifi_only_24ghz_title => 'Nur 2,4 GHz';

  @override
  String get rule_wifi_only_24ghz_desc =>
      'Dieses Netzwerk sendet nur im überfüllten 2,4-GHz-Band. 5 GHz bietet bessere Performance.';

  @override
  String get rule_wifi_only_24ghz_rec => '5-GHz-Band am Router aktivieren.';

  @override
  String get rule_trusted_baseline_drift_title =>
      'Abweichung von vertrauter Baseline';

  @override
  String get rule_trusted_baseline_drift_desc =>
      'Die Sicherheitseinstellungen dieses Zugangspunkts sind schwächer als beim Vertrauen.';

  @override
  String get rule_trusted_baseline_drift_rec =>
      'Prüfe die Router-Einstellungen; wenn du nichts geändert hast, vertraue dem Netz nicht erneut.';

  @override
  String get rule_hardware_vulnerability_title => 'Verwundbare Hardware';

  @override
  String get rule_hardware_vulnerability_desc =>
      'Das BSSID-Präfix entspricht einem bekannten verwundbaren Hardware-Profil.';

  @override
  String get rule_hardware_vulnerability_rec =>
      'Nach Firmware-Updates des Herstellers zu bekannten CVEs dieses Modells suchen.';

  @override
  String get noLiveScanAvailable => 'Kein Live-Scan verfügbar';

  @override
  String noLiveScanDesc(String ssid) {
    return 'Es gibt gerade keinen frischen Wi-Fi-Scan mit \"$ssid\", daher ist die Live-Signalauswertung nicht verfügbar. Führen Sie im Entdecken-Tab einen neuen Scan aus und öffnen Sie diese Warnung erneut, um alle Belege zu sehen.';
  }

  @override
  String get networkLabel => 'Netzwerk';

  @override
  String get noActivityYet => 'Noch keine Aktivität';

  @override
  String get runFirstScanDesc =>
      'Führen Sie den ersten Scan aus, um die Timeline zu füllen.';

  @override
  String get networkContextTitle => 'Was für ein Netz ist das?';

  @override
  String get networkContextHomeDesc =>
      'Dein eigener Router oder einer, den du kennst. Nur hier vergleiche ich deinen Tarif.';

  @override
  String get networkContextPublicDesc =>
      'Café, Hotel, Flughafen. Sicherheitshinweise sind hier strenger.';

  @override
  String get networkContextGuestDesc =>
      'Ein Netz, das jemand für Gäste eingerichtet hat.';

  @override
  String get networkContextUnknownDesc => 'Überlass mir die Entscheidung.';

  @override
  String scanVia(String backend) {
    return 'Scan über $backend';
  }

  @override
  String get justNow => 'gerade eben';

  @override
  String minutesAgo(int count) {
    return 'vor ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'vor ${count}h';
  }

  @override
  String daysAgo(int count) {
    return 'vor ${count}T';
  }

  @override
  String get rogueApSuspected => 'Rogue AP vermutet';

  @override
  String get deauthActivity => 'Deauth-Aktivität';

  @override
  String get captivePortal => 'Captive Portal';

  @override
  String get evilTwinDetected => 'Evil Twin erkannt';

  @override
  String get encryptionDowngrade => 'Verschlüsselungs-Downgrade';

  @override
  String get unsupportedOp => 'Nicht unterstützter Vorgang';

  @override
  String get arpSpoofing => 'ARP-Spoofing';

  @override
  String get dnsHijacking => 'DNS-Hijacking';

  @override
  String signalStability(String stability) {
    return 'Signalschwankung ±$stability dB';
  }

  @override
  String get metricSignal => 'Signal';

  @override
  String get metricScoreTrend => 'Score-Trend';

  @override
  String get metricChannels => 'Kanäle';

  @override
  String get metricThreats => 'Bedrohungen';

  @override
  String get metricSpeed => 'Geschwindigkeit';

  @override
  String get severityCrit => 'Krit.';

  @override
  String get severityHighShort => 'Hoch';

  @override
  String get severityMedShort => 'Mit.';

  @override
  String get severityInfoShort => 'Info';

  @override
  String get hardenRouterTitle => 'Router härten';

  @override
  String get hardenRouterSubtitle => 'Sicherheits-Checkliste';

  @override
  String get loadedLatencyLabel => 'Latenz unter Last';

  @override
  String get clearHistoryTooltip => 'Gesamten Verlauf löschen';

  @override
  String get whatIsThisSection => 'Was ist das?';

  @override
  String get whyItMattersSection => 'Warum das wichtig ist';

  @override
  String get rssiLabel => 'RSSI';

  @override
  String get capturedLabel => 'Erfasst';

  @override
  String get heatmapPermissionsTitle => 'Standortberechtigung für die Karte';

  @override
  String get exportCsvLabel => 'Als Tabelle senden (CSV)';

  @override
  String get setDeviceType => 'Gerätetyp festlegen';

  @override
  String get resetToAiLabel => 'Auf KI-Label zurücksetzen';

  @override
  String get gatewayCaps => 'Gateway';

  @override
  String get identifiedCaps => 'Identifiziert';

  @override
  String get unknownMacRestricted => 'Unbekannte MAC (eingeschränkt)';

  @override
  String get scanPortsCaps => 'Offene Ports prüfen';

  @override
  String get noOpenPortsFound => 'Keine offenen Ports gefunden';

  @override
  String get criticalCaps => 'Kritisch';

  @override
  String get wpsActiveCaps => 'WPS aktiv';

  @override
  String get protectPdfTitle => 'PDF mit Passwort schützen';

  @override
  String get pdfLockedHint =>
      'Optional. Gesperrte Datei: .torcav-pdf — erneut aus Berichten öffnen.';

  @override
  String get pdfLockedLabel =>
      'Gesperrte Datei: .torcav-pdf — erneut aus Berichten öffnen.';

  @override
  String get pdfPasswordHint => 'Passwort (für einfaches PDF leer lassen)';

  @override
  String get pdfPasswordWarning =>
      'Achtung: Das ist eine leichte Verschleierung, keine bankentaugliche Verschlüsselung. Sie schützt die Datei vor zufälligen Lecks (Cloud-Vorschaubilder, Postfach-Cache), aber ein entschlossener Angreifer mit der Datei könnte trotzdem ein schwaches Passwort per Brute-Force knacken. Nutzen Sie eine lange, einzigartige Passphrase.';

  @override
  String get openLockedReport => 'Gesperrten Bericht öffnen';

  @override
  String get unlockDialogBody =>
      'Geben Sie das Passwort ein, mit dem Sie diese Datei gesperrt haben.';

  @override
  String get unlockPasswordHint => 'Passwort';

  @override
  String get unlockFailed =>
      'Falsches Passwort, oder diese Datei wurde nicht von Torcav gesperrt.';

  @override
  String unlockedToast(String path) {
    return 'Bericht entsperrt: $path';
  }

  @override
  String get understandEnable => 'Verstanden — aktivieren';

  @override
  String get categorySignal => 'Signal';

  @override
  String get categoryChannel => 'Kanal';

  @override
  String get categoryBufferbloat => 'Bufferbloat';

  @override
  String get categoryIsp => 'ISP-Durchsatz';

  @override
  String get categoryDns => 'DNS';

  @override
  String get categoryHealthy => 'Gesund';

  @override
  String get speedDoctorActionMoveCloser => 'Näher an den Router';

  @override
  String get speedDoctorActionAddMesh => 'Mesh-Knoten hinzufügen';

  @override
  String get speedDoctorActionSwitchTo5Ghz => 'Zu 5 GHz wechseln';

  @override
  String get speedDoctorActionChangeChannel => 'Wi-Fi-Kanal ändern';

  @override
  String get speedDoctorActionMoveTo5Ghz => 'Zu 5/6-GHz-Band wechseln';

  @override
  String get speedDoctorActionEnableQos => 'Router-QoS aktivieren';

  @override
  String get speedDoctorActionUpdateFirmware => 'Router-Firmware aktualisieren';

  @override
  String get speedDoctorActionCallIsp => 'ISP kontaktieren';

  @override
  String get speedDoctorActionRunWiredTest => 'Mit Kabel erneut testen';

  @override
  String get speedDoctorActionChangeDns => 'DNS-Anbieter wechseln';

  @override
  String get speedDoctorActionEnableDoh => 'DoH / DoT aktivieren';

  @override
  String get waitingForHistory => 'Warte auf Verlauf';

  @override
  String get noScanData => 'Keine Scan-Daten';

  @override
  String get mbps => 'Mbps';

  @override
  String get primaryCauseWeakSignalTitle => 'Schwaches Signal';

  @override
  String get primaryCauseWeakSignalDesc =>
      'Ihr Gerät ist weit vom Router entfernt oder es sind zu viele Wände im Weg. Näher heran gehen oder einen Mesh-Knoten in diesem Bereich hinzufügen.';

  @override
  String get primaryCauseCrowdedChannelTitle => 'Überfüllter Kanal';

  @override
  String get primaryCauseCrowdedChannelDesc =>
      'Mehrere benachbarte Access Points teilen sich Ihren Kanal. Ein Wechsel zu einem weniger überfüllten Kanal — oder zu 5/6 GHz — sollte helfen.';

  @override
  String get primaryCauseBufferbloatTitle => 'Bufferbloat';

  @override
  String get primaryCauseBufferbloatDesc =>
      'Latenz steigt sprunghaft, wenn die Verbindung ausgelastet ist. QoS / SQM auf Ihrem Router aktivieren, um Lastspitzen zu managen.';

  @override
  String get primaryCauseIspSlowTitle => 'Dein Anschluss wirkt langsam';

  @override
  String get primaryCauseIspSlowDesc =>
      'Deine WLAN-Verbindung wirkt gesund, aber der Download ist niedrig. Der Engpass liegt wahrscheinlich an der Leitung oder beim Anbieter.';

  @override
  String get primaryCauseSlowDnsTitle => 'Langsames DNS';

  @override
  String get primaryCauseSlowDnsDesc =>
      'Namen brauchen zu lange zur Auflösung. Ein Wechsel des DNS-Anbieters oder Aktivieren von DoH/DoT beseitigt die Verzögerung meist.';

  @override
  String get primaryCauseHealthyTitle => 'Netzwerk gesund';

  @override
  String get primaryCauseHealthyDesc =>
      'Es wurde nichts gefunden, das deine Verbindung bremst.';

  @override
  String get diagStepReadingSignal => 'Signal wird gelesen';

  @override
  String get diagStepAnalysingChannels => 'Kanäle werden analysiert';

  @override
  String get diagStepMeasuringSpeed => 'Geschwindigkeit wird gemessen';

  @override
  String get diagStepBenchmarkingDns => 'DNS wird verglichen';

  @override
  String get hideDetails => 'Details ausblenden';

  @override
  String get whatIsThisHowToFix => 'Was ist das? · Wie beheben';

  @override
  String get reviewing => 'Prüfung';

  @override
  String get idle => 'Leerlauf';

  @override
  String get coverage => 'Abdeckung';

  @override
  String get diagStepFinalizing => 'Diagnose wird abgeschlossen';

  @override
  String get diagStopLabel => 'Anhalten';

  @override
  String get diagLastRunTitle => 'Letzte Diagnose';

  @override
  String get diagReportTitle => 'Torcav — Diagnosebericht';

  @override
  String get diagReportNetwork => 'Netzwerk';

  @override
  String get diagReportPrimaryCause => 'Hauptursache';

  @override
  String get diagReportActions => 'Empfohlene Schritte';

  @override
  String get diagReportDns => 'DNS';

  @override
  String get diagReportDisclaimer =>
      'Hinweis: auf dem Gerät über WLAN mit der Torcav-App gemessen. Messwerte schwanken je nach Tageszeit und Bedingungen im Haus; bei einem dauerhaften Problem zählt der Befund, der sich über mehrere Diagnosen wiederholt.';

  @override
  String get diagShareLabel => 'Diagnose teilen';

  @override
  String timeAgoMinutes(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String timeAgoHours(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String timeAgoDays(int days) {
    return 'vor $days Tg.';
  }

  @override
  String diagRemainingSeconds(int seconds) {
    return 'noch ~$seconds s';
  }

  @override
  String get diagStepSkippedNoScan => 'übersprungen — keine Scandaten';

  @override
  String diagFindingSignal(int rssi) {
    return '$rssi dBm';
  }

  @override
  String diagFindingChannel(int channel, int count) {
    return 'CH$channel · $count Nachbarn';
  }

  @override
  String diagFindingChannelAged(int channel, int count, int minutes) {
    return 'CH$channel · $count Nachbarn · vor $minutes Min.';
  }

  @override
  String diagFindingDns(String name, int ms) {
    return '$name · $ms ms';
  }

  @override
  String diagFindingLoadedLatency(int ms) {
    return '$ms ms unter Last';
  }

  @override
  String get heatmapPageTitle => 'Signalkarte';

  @override
  String get heatmapHistoryTooltip => 'Frühere Rundgänge';

  @override
  String get heatmapRestartSurvey => 'Noch einmal gehen';

  @override
  String get heatmapRenameSurvey => 'Umbenennen';

  @override
  String get heatmapShareHeatmap => 'Heatmap teilen';

  @override
  String get heatmapRenameDialogTitle => 'Umbenennen';

  @override
  String get heatmapSave => 'Speichern';

  @override
  String get heatmapShareSubject => 'Meine Torcav-Signalkarte';

  @override
  String get heatmapShareText =>
      'Ich habe gerade mein Heim-WLAN mit Torcav kartiert! Schau dir die toten Winkel an. Finde heraus, warum dein Internet langsam ist und lade Torcav herunter: torcav.com';

  @override
  String get heatmapNoSurveyYetTitle =>
      'Geh durch die Wohnung, ich zeige dir die Funklöcher';

  @override
  String get heatmapNoSurveyYetBody =>
      'Halt das Handy in der Hand und geh durch die Räume. Danach siehst du die schwachen Stellen auf einer Karte und liest, was du tun kannst.';

  @override
  String get heatmapStartSurvey => 'Rundgang starten';

  @override
  String get heatmapSessionNameField => 'Name';

  @override
  String get heatmapSavedSurveysTitle => 'Frühere Rundgänge';

  @override
  String get heatmapNoSavedSurveys => 'Noch keine gespeicherten Rundgänge.';

  @override
  String get heatmapDeleteSurveyTooltip => 'Diesen Rundgang löschen';

  @override
  String get howToFixSection => 'So beheben Sie es';

  @override
  String get endSurveyDialogTitle => 'Rundgang verlassen?';

  @override
  String get endSurveyDialogBody =>
      'Wenn du gehst, wird dieser Rundgang gelöscht. Tippe auf „Beenden“, um ihn zu behalten.';

  @override
  String get continueAction => 'Weiter';

  @override
  String get autoSamplingDistance => 'Auto-Messabstand';

  @override
  String get clearHistoryAction => 'Verlauf löschen';

  @override
  String get dataUsageWarningTitle => 'Das verbraucht mobile Daten';

  @override
  String latencyExcellentTitle(String ms) {
    return 'Latenz: $ms ms — Ausgezeichnet';
  }

  @override
  String latencyGoodTitle(String ms) {
    return 'Latenz: $ms ms — Gut';
  }

  @override
  String latencyAcceptableTitle(String ms) {
    return 'Latenz: $ms ms — Akzeptabel';
  }

  @override
  String latencyHighTitle(String ms) {
    return 'Latenz: $ms ms — Hoch';
  }

  @override
  String get latencyExcellentBody =>
      'Nahezu sofortige Reaktion. Ideal für Gaming, Videoanrufe und Echtzeit-Apps.';

  @override
  String get latencyGoodBody =>
      'Gut für Videoanrufe und Streaming. Die meisten Apps fühlen sich reaktionsschnell an.';

  @override
  String get latencyAcceptableBody =>
      'Okay zum Surfen und Streamen, aber Videoanrufe können leichte Verzögerungen haben.';

  @override
  String get latencyHighBody =>
      'Spürbare Verzögerung. Anrufe und Spiele können träge wirken. Versuche es näher am Router.';

  @override
  String jitterStableTitle(String ms) {
    return 'Jitter: $ms ms — Stabil';
  }

  @override
  String jitterGoodTitle(String ms) {
    return 'Jitter: $ms ms — Gut';
  }

  @override
  String jitterModerateTitle(String ms) {
    return 'Jitter: $ms ms — Mäßig';
  }

  @override
  String jitterUnstableTitle(String ms) {
    return 'Jitter: $ms ms — Instabil';
  }

  @override
  String get jitterStableBody =>
      'Sehr gleichmäßige Verbindung. Ihre Pakete kommen mit minimaler zeitlicher Schwankung an.';

  @override
  String get jitterGoodBody =>
      'Stabil genug für Anrufe und Streaming. Kleine Schwankungen sind normal.';

  @override
  String get jitterModerateBody =>
      'Einige Unregelmäßigkeiten erkannt. Sprachanrufe können bei Spitzen stockend klingen.';

  @override
  String get jitterUnstableBody =>
      'Hohe Schwankung — Audio- und Videoanrufe werden wahrscheinlich abbrechen. Ursache können Interferenzen oder ein überlasteter Kanal sein.';

  @override
  String downloadFastTitle(String mbps) {
    return 'Download: $mbps Mbps — Schnell';
  }

  @override
  String downloadGoodTitle(String mbps) {
    return 'Download: $mbps Mbps — Gut';
  }

  @override
  String downloadModerateTitle(String mbps) {
    return 'Download: $mbps Mbps — Mäßig';
  }

  @override
  String downloadSlowTitle(String mbps) {
    return 'Download: $mbps Mbps — Langsam';
  }

  @override
  String downloadFastBody(int streams) {
    return 'Bewältigt mühelos $streams+ gleichzeitige HD-Streams. Ideal für große Haushalte.';
  }

  @override
  String downloadGoodBody(int streams) {
    return 'Unterstützt $streams gleichzeitige HD-Streams. Gut für die meisten Haushalte.';
  }

  @override
  String get downloadModerateBody =>
      'Reicht für Surfen und ein bis zwei SD-Streams. Große Downloads werden langsam sein.';

  @override
  String get downloadSlowBody =>
      'Sehr eingeschränkt. Miss näher am Router erneut; bleibt es so, suchen wir die Ursache.';

  @override
  String uploadFastTitle(String mbps) {
    return 'Upload: $mbps Mbps — Schnell';
  }

  @override
  String uploadGoodTitle(String mbps) {
    return 'Upload: $mbps Mbps — Gut';
  }

  @override
  String uploadLimitedTitle(String mbps) {
    return 'Upload: $mbps Mbps — Eingeschränkt';
  }

  @override
  String uploadSlowTitle(String mbps) {
    return 'Upload: $mbps Mbps — Langsam';
  }

  @override
  String get uploadFastBody =>
      'Ausgezeichnet für Videokonferenzen, Cloud-Backups und Live-Streaming.';

  @override
  String get uploadGoodBody =>
      'Gut für Videoanrufe und Dateifreigabe. Cloud-Uploads sind angemessen schnell.';

  @override
  String get uploadLimitedBody =>
      'Reicht für einfache Videoanrufe. Große Datei-Uploads dauern eine Weile.';

  @override
  String get uploadSlowBody =>
      'Sehr langsamer Upload. Live-Video und Cloud-Sync werden hakeln.';

  @override
  String get packetLossPerfectTitle => 'Keine unbeantworteten Pings';

  @override
  String packetLossMinimalTitle(String pct) {
    return 'Unbeantwortete Pings: $pct% — wenige';
  }

  @override
  String packetLossHighTitle(String pct) {
    return 'Unbeantwortete Pings: $pct% — viele';
  }

  @override
  String get packetLossPerfectBody =>
      'Alle kurzen Anfragen während der Messung wurden beantwortet.';

  @override
  String get packetLossMinimalBody =>
      'Sehr geringer Verlust. Für die meisten Aktivitäten wahrscheinlich unbemerkt.';

  @override
  String get packetLossHighBody =>
      'Einige Anfragen blieben unbeantwortet. Anrufe und Spiele können stocken.';

  @override
  String loadedLatencyExcellentTitle(String ms) {
    return 'Latenz unter Last: $ms ms — Ausgezeichnet';
  }

  @override
  String loadedLatencyGoodTitle(String ms) {
    return 'Latenz unter Last: $ms ms — Gut';
  }

  @override
  String loadedLatencyFairTitle(String ms) {
    return 'Latenz unter Last: $ms ms — Mittelmäßig';
  }

  @override
  String loadedLatencyPoorTitle(String ms) {
    return 'Latenz unter Last: $ms ms — Schlecht';
  }

  @override
  String get loadedLatencyExcellentBody =>
      'Ihr Netzwerk bleibt auch beim Herunterladen reaktionsschnell. Ausgezeichnete Router-Qualität.';

  @override
  String get loadedLatencyGoodBody =>
      'Die Reaktionszeit steigt unter Last leicht an, bleibt aber gut nutzbar.';

  @override
  String get loadedLatencyFairBody =>
      'Spürbare Verzögerung, wenn andere das Netzwerk nutzen. Gaming beim Herunterladen kann leiden.';

  @override
  String get loadedLatencyPoorBody =>
      'Hoher Bufferbloat. Die Verbindung wird bei großen Downloads träge. QoS auf Ihrem Router aktivieren.';

  @override
  String get bufferbloatGradeLabel => 'Bufferbloat-Note';

  @override
  String get bufferbloatGradeA =>
      'Ausgezeichnete Bufferbloat-Kontrolle. Ihr Router hält die Latenz auch unter starker Last niedrig.';

  @override
  String get bufferbloatGradeB =>
      'Guter Bufferbloat-Wert. Leichter Latenzanstieg unter Last — die meisten Nutzer merken nichts.';

  @override
  String get bufferbloatGradeC =>
      'Mäßiger Bufferbloat. Gaming und Videoanrufe können ruckeln, wenn andere herunterladen.';

  @override
  String get bufferbloatGradeD =>
      'Schlechter Bufferbloat. Die Verbindung wird unter Last träge. QoS auf Ihrem Router aktivieren.';

  @override
  String get bufferbloatGradeE =>
      'Starker Bufferbloat. Echtzeit-Apps versagen bei gleichzeitigen Downloads.';

  @override
  String get bufferbloatGradeF =>
      'Kritischer Bufferbloat. Ihr Router kontrolliert die Warteschlangentiefe nicht. Firmware oder Hardware aktualisieren.';

  @override
  String get speedTestDisclaimer =>
      'Ergebnisse spiegeln die Geschwindigkeit zum nächsten Cloudflare-Server wider und werden von Wi-Fi, Gerätehardware und PoP-Entfernung beeinflusst. Sie sind kein direktes Maß für die vertraglich vereinbarte ISP-Geschwindigkeit.';

  @override
  String get clearAllHistoryAction => 'Gesamten Verlauf löschen';

  @override
  String get deleteAllHistoryConfirm =>
      'Alle Speedtest-Datensätze löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAllAction => 'Alle löschen';

  @override
  String whyIsThisLabel(String level) {
    return 'WARUM IST DAS $level?';
  }

  @override
  String get noSpecificConcerns =>
      'Für dieses Gerät sind keine spezifischen Probleme protokolliert. Das Abzeichen spiegelt einen Gesamtwert wider.';

  @override
  String get whatToDoLabel => 'Was zu tun ist';

  @override
  String get trustLevelSafe => 'Sicher';

  @override
  String get trustLevelCaution => 'Vorsicht';

  @override
  String get trustLevelRisky => 'Riskant';

  @override
  String get wipeAllDialogTitle => 'Alles löschen?';

  @override
  String get wipeAllDialogBody =>
      'Scans, Messungen und Warnungen werden dauerhaft von diesem Handy gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String get wipeAllAction => 'Löschen';

  @override
  String get allDataWiped => 'Alle lokalen Daten gelöscht.';

  @override
  String get systemDefault => 'Wie das Handy';

  @override
  String portScanTimeoutMs(int ms) {
    return '$ms ms';
  }

  @override
  String get uploadLabel => 'Upload';

  @override
  String get downloadLabel => 'Download';

  @override
  String get speedTestSemanticsIdle => 'Geschwindigkeitstest starten';

  @override
  String speedTestSemanticsRunning(String mbps) {
    return 'Geschwindigkeitstest läuft, gerade $mbps Mbps';
  }

  @override
  String speedTestSemanticsComplete(String dl, String ul) {
    return 'Speedtest abgeschlossen — $dl Mbps Download, $ul Mbps Upload.';
  }

  @override
  String get measurementLockNoWifi =>
      'Verbinde dich mit dem WLAN und erlaube den Standortzugriff.';

  @override
  String get wifiSecurityOpen => 'Offen';

  @override
  String get newSessionPermLocation =>
      'Standort: Android nennt den verbundenen WLAN-Zugangspunkt nur mit dieser Berechtigung.';

  @override
  String get reportsMacMaskDesc =>
      'Blendet vor dem Teilen den letzten Teil der Access-Point-Adressen (XX:XX:XX) aus.';

  @override
  String get reportsShareSubject => 'Torcav-Scanbericht';

  @override
  String exportNoDataYet(String label) {
    return 'Noch keine Daten in \"$label\".';
  }

  @override
  String get exportSubject => 'Torcav lokaler Datenexport';

  @override
  String exportFailedError(String error) {
    return 'Export fehlgeschlagen: $error';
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
      'Die Signalstärke (RSSI) misst, wie laut Ihr Gerät den Router hört. Unter etwa −70 dBm muss Wi-Fi auf langsamere, redundantere Kodierungen ausweichen, um zuverlässig zu bleiben.';

  @override
  String get sdWeakSignalWhyItMatters =>
      'Ein schwaches Signal zwingt das Funkmodul in Modi mit niedriger Datenrate. Selbst bei einem schnellen Internettarif wird die Wi-Fi-Verbindung selbst zur Obergrenze — Downloads stocken, Videoanrufe brechen ab, Seiten laden langsamer.';

  @override
  String get sdWeakSignalHowToFix1 =>
      'Geh näher an den Router oder an einen Platz mit weniger Wänden dazwischen.';

  @override
  String get sdWeakSignalHowToFix2 =>
      'Liegt ein oft genutzter Raum weit weg, stelle dort ein Mesh-Gerät oder einen Repeater auf.';

  @override
  String get sdWeakSignalHowToFix3 =>
      'Nutze in Routernähe das 5-GHz-Netz; weiter weg kommt 2,4 GHz besser durch Wände.';

  @override
  String get sdWeakSignalHowToFix4 =>
      'Hol den Router aus dem Schrank, hinter dem Fernseher hervor, weg von der Mikrowelle.';

  @override
  String sdWeakSignalEstimate(String gain) {
    return 'Geschätzter Gewinn: bis zu +$gain Mbps Download, wenn Sie das Gerät näher an den Router bringen können.';
  }

  @override
  String get sdCrowdedChannelWhatIs =>
      'Wi-Fi-Kanäle sind geteiltes Spektrum. Wenn mehrere nahe Access Points auf demselben Kanal senden, müssen sie sich abwechseln — die Sendezeit wird unter allen aufgeteilt, auch Ihrer.';

  @override
  String get sdCrowdedChannelWhyItMatters =>
      'Auf einem überfüllten Kanal sinkt Ihr Durchsatz, selbst wenn niemand bei Ihnen zu Hause das Netzwerk nutzt. Das Funkmodul ist gesund, muss aber auf seine Sendezeit warten.';

  @override
  String get sdCrowdedChannelHowToFix1 =>
      'Öffne auf der Router-Seite die WLAN-Einstellungen und ändere den Kanal.';

  @override
  String get sdCrowdedChannelHowToFix2 =>
      'Wähle bei 2,4 GHz nur 1, 6 oder 11; diese überlappen sich nicht.';

  @override
  String get sdCrowdedChannelHowToFix3 =>
      'Hat dein Router 5 GHz, verbinde dein Handy damit; dort gibt es viel mehr freie Kanäle.';

  @override
  String get sdCrowdedChannelHowToFix4 =>
      'Gib 2,4 und 5 GHz verschiedene Namen, damit Geräte nicht ins überfüllte Netz zurückwechseln.';

  @override
  String sdCrowdedChannelEstimate(String gain) {
    return 'Geschätzter Gewinn: bis zu +$gain Mbps Download nach dem Wechsel zu einem ruhigeren Kanal.';
  }

  @override
  String get sdBufferbloatWhatIs =>
      'Bufferbloat ist die Latenz, die sich in den Sendepuffern Ihres Routers aufbaut, wenn die Verbindung voll ausgelastet ist — typische Pakete müssen sich hinter einem Rückstau an Massenverkehr einreihen.';

  @override
  String get sdBufferbloatWhyItMatters =>
      'Ihre Download-Geschwindigkeit kann großartig aussehen, während eine Datei unterwegs ist, aber Sprachanrufe jittern, Videokonferenzen frieren ein und Spiele lagen — alles Zeitkritische wird hinter der Warteschlange festgehalten.';

  @override
  String get sdBufferbloatHowToFix1 =>
      'Schalte auf der Router-Seite QoS, SQM oder „Smart Queue“ ein.';

  @override
  String get sdBufferbloatHowToFix2 =>
      'Aktualisiere die Router-Software; neuere Versionen kommen mit Andrang oft besser zurecht.';

  @override
  String get sdBufferbloatHowToFix3 =>
      'Ist der Router alt und ohne diese Einstellung, hilft dauerhaft meist nur ein neuerer.';

  @override
  String get sdBufferbloatHowToFix4 =>
      'Begrenze den Upload im Router auf etwa 90 % deines Tarifs, damit große Uploads die Leitung nicht verstopfen.';

  @override
  String sdBufferbloatEstimate(String reduction) {
    return 'Geschätzter Gewinn: etwa −$reduction ms Latenz unter Last. Anrufe und Gaming fühlen sich auch bei großen Downloads reaktionsschnell an.';
  }

  @override
  String get sdIspSlowWhatIs =>
      'Dein WLAN wirkt gesund und könnte weit mehr übertragen, als ankommt. Der Engpass liegt sehr wahrscheinlich vor dem Router, beim Anbieter.';

  @override
  String get sdIspSlowWhyItMatters =>
      'Keine WLAN- oder Router-Einstellung schließt diese Lücke. Ist es auch per Kabel langsam, melde es dem Anbieter oder prüfe deinen Tarif.';

  @override
  String get sdIspSlowHowToFix1 =>
      'Miss noch einmal direkt neben dem Router — oder per Kabel, falls vorhanden —, um das WLAN auszuschließen.';

  @override
  String get sdIspSlowHowToFix2 =>
      'Miss zu verschiedenen Zeiten, auch abends. Nur abends langsam heißt meist: überlastete Leitung.';

  @override
  String get sdIspSlowHowToFix3 =>
      'Sammle Ergebnisse an mehreren Tagen: Einen einzelnen Test kann ein Anbieter leicht abtun.';

  @override
  String get sdIspSlowHowToFix4 =>
      'Bleibt es deutlich unter deinem Tarif, schick deinem Anbieter den Tempo-Bericht.';

  @override
  String sdIspSlowEstimate(String phy, String download) {
    return 'Dein WLAN schafft etwa $phy Mbit/s; bei dir kommen $download Mbit/s an. Die Lücke liegt sehr wahrscheinlich vor dem Router.';
  }

  @override
  String get sdSlowDnsWhatIs =>
      'DNS wandelt Namen wie example.com in die IP-Adressen um, mit denen sich Ihr Gerät tatsächlich verbindet. Jeder Seitenaufruf löst eine Handvoll dieser Abfragen aus, bevor Daten fließen.';

  @override
  String get sdSlowDnsWhyItMatters =>
      'Langsames DNS senkt nicht Ihre Download-Geschwindigkeit — es fügt eine Verzögerung am Anfang jeder Verbindung hinzu. Das Web fühlt sich \"träge\" an, selbst wenn Speedtests gut aussehen.';

  @override
  String get sdSlowDnsHowToFix1 =>
      'Stelle dieses Handy auf ein schnelleres DNS um.';

  @override
  String get sdSlowDnsHowToFix3 =>
      'Damit das ganze Zuhause schneller wird, ändere es auch im Router: 1.1.1.1, 8.8.8.8 oder 9.9.9.9.';

  @override
  String sdSlowDnsEstimate(int reduction) {
    return 'Geschätzter Gewinn: etwa −$reduction ms pro Namensauflösung. Seiten fühlen sich meist 5–20 % flotter an, da jede Seite ein Dutzend Abfragen auslöst.';
  }

  @override
  String get sdHealthyWhatIs =>
      'Geprüft werden fünf Dinge: Signalstärke, Kanalüberlastung, Geschwindigkeit unter Last (Bufferbloat), Download-Durchsatz im Vergleich zur Wi-Fi-Kapazität und DNS-Auflösungszeit.';

  @override
  String get sdHealthyWhyItMatters =>
      'Keiner dieser Werte hat diesmal einen Warnschwellenwert überschritten. Ihre Verbindung ist gerade in gutem Zustand — führen Sie den Test erneut aus, falls Sie ein Problem bemerken, um zu sehen, ob sich etwas verändert hat.';

  @override
  String sdMetricRssi(int rssi) {
    return 'RSSI: $rssi dBm';
  }

  @override
  String sdThresholdRssi(int healthy, int severe) {
    return 'Gesund ≥ $healthy dBm · Kritisch ≤ $severe dBm';
  }

  @override
  String sdMetricChannel(int channel, String score) {
    return 'Kanal $channel · Wert $score/10';
  }

  @override
  String sdThresholdChannel(String healthy, String severe) {
    return 'Gesund ≥ $healthy · Kritisch ≤ $severe';
  }

  @override
  String sdMetricBufferbloat(String induced, String latency, String loaded) {
    return 'Latenz unter Last Δ: $induced ms ($latency → $loaded)';
  }

  @override
  String sdThresholdBufferbloat(String healthy, String severe) {
    return 'Gesund ≤ $healthy ms · Kritisch ≥ $severe ms';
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
    return 'Gesund ≥ $healthy Mbps bei unbelastetem Funkmodul';
  }

  @override
  String sdMetricDns(String name, int latency) {
    return 'Bester Resolver: $name · $latency ms';
  }

  @override
  String sdThresholdDns(int healthy, int severe) {
    return 'Gesund ≤ $healthy ms · Kritisch ≥ $severe ms';
  }

  @override
  String get networkContextHomeLabel => 'Zuhause';

  @override
  String get networkContextPublicLabel => 'Öffentlich';

  @override
  String get networkContextGuestLabel => 'Gast';

  @override
  String get networkContextUnknownLabel => 'Unbekannt';

  @override
  String get noChangeLabel => 'keine Änderung';

  @override
  String get sinceLastScanLabel => 'seit letztem Scan';

  @override
  String get allClearLabel => 'alles klar';

  @override
  String get tapToTestLabel => 'zum Testen tippen';

  @override
  String get notificationChannelSecurityCritical => 'Kritische Warnungen';

  @override
  String get notificationChannelSecurityHigh => 'Hohe Priorität';

  @override
  String get notificationChannelSecurityMedium => 'Mittlere Priorität';

  @override
  String get notificationChannelSecurityWarning => 'Warnungen';

  @override
  String get notificationChannelSecurityLow => 'Niedrige Priorität';

  @override
  String get notificationChannelSecurityInfo => 'Information';

  @override
  String get notificationChannelSecurityDescription =>
      'Benachrichtigungen zu Sicherheitswarnungen';

  @override
  String wifiChannelQualityDroppedBody(
    int channel,
    String rating,
    int recommendedChannel,
    String recommendedRating,
  ) {
    return 'Kanal $channel liegt jetzt bei $rating/10. Kanal $recommendedChannel liegt bei $recommendedRating/10 — einen Wechsel erwägen.';
  }

  @override
  String get stabilizerJitterSpikeTitle => 'Jitter-Spitze erkannt';

  @override
  String get stabilizerFasterDnsTitle => 'Schnelleres DNS verfügbar';

  @override
  String get stabilizerPacketLossTitle => 'Wiederholter Paketverlust';

  @override
  String stabilizerFasterDnsBody(String label) {
    return 'Ein schnelleres DNS ($label) ist verfügbar.';
  }

  @override
  String stabilizerPacketLossBody(String loss) {
    return 'In der letzten Minute blieben $loss % der Messungen unbeantwortet, und das wiederholt sich. Ist das WLAN-Signal schwach, hilft es meist, näher an den Router zu gehen oder auf Mobilfunk zu wechseln.';
  }

  @override
  String get connCompareTitle => 'WLAN oder mobile Daten?';

  @override
  String get connCompareCellular => 'Mobil';

  @override
  String get connCompareNoWifi => 'WLAN nicht verbunden';

  @override
  String get connCompareNoCell => 'Keine Mobilfunk-Signaldaten';

  @override
  String get connCompareCellPermission =>
      'Standortberechtigung erforderlich, um das Mobilfunksignal zu lesen';

  @override
  String get connCompareWifiStronger => 'WLAN wirkt gerade stärker';

  @override
  String get connCompareCellStronger => 'Mobile Daten wirken gerade stärker';

  @override
  String get connCompareBothWeak => 'Beide Verbindungen wirken schwach';

  @override
  String get connCompareEven => 'Verbindungen wirken vergleichbar';

  @override
  String stabilizerNativeJitterBody(String jitter, String threshold) {
    return 'Jitter liegt bei $jitter ms (Schwelle $threshold ms). Geh näher an den Router oder pausiere große Downloads.';
  }

  @override
  String get stabilizerDnsSwitchedTitle => 'DNS gewechselt';

  @override
  String stabilizerDnsSwitchedBody(String dns, String delta) {
    return 'Jetzt wird $dns verwendet — $delta ms schnellere Antwort.';
  }

  @override
  String get stabilizerAlertChannelName => 'Schnell-DNS- und Ping-Warnungen';

  @override
  String get stabilizerAlertChannelDesc =>
      'Latenz-, Jitter-, Paketverlust- und DNS-Hinweise von Schnell-DNS.';

  @override
  String get stabilizerHudChannelDesc =>
      'Dauerhafte Benachrichtigung, solange Schnell-DNS läuft.';

  @override
  String get stabilizerHudMeasuring => 'Messung läuft…';

  @override
  String stabilizerHudBody(String dns) {
    return 'DNS $dns';
  }

  @override
  String get stabilizerActionStop => 'Stopp';

  @override
  String get callHealthTitle => 'Vorab-Anrufprüfung';

  @override
  String get callHealthSubtitle =>
      'Bewertet ITU-T G.107 MOS-Wert, Latenz, Jitter und NAT-Typ für Anrufe.';

  @override
  String get callHealthRunTest => 'Anrufqualität testen';

  @override
  String get callHealthTesting => 'STUN- und Medienpfad wird geprüft...';

  @override
  String get callHealthRatingExcellent => 'Ausgezeichnete HD-Qualität';

  @override
  String get callHealthRatingGood => 'Gute Anrufqualität';

  @override
  String get callHealthRatingFair => 'Akzeptable Qualität';

  @override
  String get callHealthRatingPoor => 'Schlechte Qualität (Jitter)';

  @override
  String get callHealthRatingBad => 'Ungenügend (Verbindungsabbrüche)';

  @override
  String get callHealthNatType => 'NAT-Typ';

  @override
  String get callHealthNatOpen => 'Offenes Internet (Kein NAT)';

  @override
  String get callHealthNatCone => 'Cone-NAT (P2P-freundlich)';

  @override
  String get callHealthNatSymmetric => 'Symmetrisches NAT (Relay erforderlich)';

  @override
  String get callHealthNatBlocked => 'UDP blockiert (Firewall)';

  @override
  String get bgBatteryHint =>
      'Wenn Hinweise spät kommen: Öffne auf der nächsten Seite „Akku“ und hebe die Einschränkung auf.';

  @override
  String get bgBatteryOpen => 'Öffnen';

  @override
  String get backgroundMonitoringNotifWarning =>
      'Benachrichtigungen sind deaktiviert — die Hintergrundüberwachung läuft, aber Warnungen bleiben unsichtbar. Aktivieren Sie Benachrichtigungen in den Systemeinstellungen.';

  @override
  String get monitorChannelName => 'Netzwerkwächter-Warnungen';

  @override
  String get monitorChannelDesc =>
      'Warnungen der periodischen Wi-Fi-Hintergrundprüfung.';

  @override
  String get monitorBssidChangedTitle => 'Unbekannter Zugangspunkt';

  @override
  String get monitorBssidChangedBody =>
      'Ihr Gerät hat sich mit einem Zugangspunkt verbunden, den es in diesem Netzwerk noch nie gesehen hat. Wenn Sie keinen Router oder Mesh-Knoten hinzugefügt haben, prüfen Sie ihn in Torcav.';

  @override
  String get monitorEnvironmentChangedTitle => 'WLAN-Umgebung verändert';

  @override
  String monitorEnvironmentChangedBody(String from, String to) {
    return 'Anzahl der Netzwerke in der Nähe: $from → $to. Zum Prüfen Torcav öffnen.';
  }

  @override
  String get lanDiscoveryTitle => 'LAN-Geräte entdeckt';

  @override
  String get lanDiscoveryRecommendation =>
      'Stellen Sie sicher, dass Sie alle Geräte in Ihrem lokalen Netzwerk erkennen.';

  @override
  String get gatewayPortsExposedTitle => 'Gateway-Ports exponiert';

  @override
  String get gatewayPortsExposedRecommendation =>
      'Unnötige Dienste am Gateway-Router deaktivieren und starke Passwörter sicherstellen.';

  @override
  String get openServiceDetectedTitle => 'Offener Dienst erkannt';

  @override
  String get openServiceDetectedRecommendation =>
      'Sicherstellen, dass dieser Dienst absichtlich erreichbar sein soll.';

  @override
  String lanDeviceDiscoveredTitle(String name) {
    return 'LAN-Gerät: $name';
  }

  @override
  String get lanDeviceDiscoveredRecommendation =>
      'Prüfen Sie, ob dieses Gerät Ihnen gehört. Bösartige Geräte verstecken sich oft im LAN.';

  @override
  String get rule_arp_spoofing_title => 'ARP-Spoofing erkannt';

  @override
  String get rule_arp_spoofing_desc =>
      'Mehrere MAC-Adressen beanspruchen dieselbe IP-Adresse. Ein Angreifer könnte Ihren Datenverkehr abfangen.';

  @override
  String get rule_arp_spoofing_rec =>
      'Zu einem anderen Netzwerk wechseln oder sofort ein VPN nutzen.';

  @override
  String get rule_dns_hijacking_title => 'DNS-Hijacking erkannt';

  @override
  String get rule_dns_hijacking_desc =>
      'Ihre DNS-Anfragen werden auf einen unerwarteten Server umgeleitet. So kann ein Angreifer kontrollieren, welche Websites Sie besuchen.';

  @override
  String get rule_dns_hijacking_rec =>
      'Sofort zu einem VPN wechseln. Ihre DNS-Anfragen werden manipuliert.';

  @override
  String get rule_dns_check_unavailable_title => 'DNS-Prüfung nicht möglich';

  @override
  String get rule_dns_check_unavailable_desc =>
      'Die DNS-Integritätsprüfung konnte nicht abgeschlossen werden, dieses Netzwerk wurde also nicht auf DNS-Hijacking geprüft. Das ist kein Befund über Ihr Netzwerk — wir konnten schlicht nicht nachsehen.';

  @override
  String get rule_dns_check_unavailable_rec =>
      'Führen Sie den Scan erneut aus, sobald die Verbindung stabil ist.';

  @override
  String channelWithRating(int channel, String rating) {
    return 'Kanal $channel ($rating/10)';
  }

  @override
  String lanDiscoveryEvidence(String devices) {
    return 'Entdeckt: $devices';
  }

  @override
  String gatewayPortsExposedEvidence(String ports) {
    return 'Offene Ports: $ports';
  }

  @override
  String openServiceDetectedEvidence(String ip, int port, String service) {
    return 'Ziel: $ip, Port: $port, Dienst: $service';
  }

  @override
  String lanDeviceDiscoveredEvidence(String ip, String mac, String vendor) {
    return 'IP: $ip, MAC: $mac, Hersteller: $vendor';
  }

  @override
  String evidenceNoEncryption(String network) {
    return 'Der Access Point meldet keine Verschlüsselung für $network.';
  }

  @override
  String lanDiscoveryDesc(int count) {
    return 'Aktives Scannen identifizierte $count Geräte in diesem Netzwerk.';
  }

  @override
  String gatewayPortsExposedDesc(String ip) {
    return 'Host $ip hat offene Ports, die verwundbar sein könnten.';
  }

  @override
  String openServiceDetectedDesc(String ip, String service, int port) {
    return 'Host $ip betreibt $service auf Port $port.';
  }

  @override
  String get genericErrorMessage => 'Ein Fehler ist aufgetreten.';

  @override
  String get networkErrorMessage => 'Netzwerkfehler — bitte Verbindung prüfen.';

  @override
  String get permissionDeniedMessage => 'Berechtigung verweigert.';

  @override
  String get storageErrorMessage => 'Speicherfehler.';

  @override
  String get securityErrorMessage => 'Sicherheitsprüfung fehlgeschlagen.';

  @override
  String get hardenRouterTaskTitle => 'Router härten';

  @override
  String get hardenRouterTaskDesc =>
      'Sichern Sie Ihren Router gegen häufige Schwachstellen.';

  @override
  String get enableWpa3TaskTitle => 'WPA3 aktivieren';

  @override
  String get enableWpa3TaskDesc =>
      'Wechseln Sie zu WPA3 für stärkere Verschlüsselung.';

  @override
  String get disableWpsTaskTitle => 'WPS deaktivieren';

  @override
  String get disableWpsTaskDesc =>
      'Deaktivieren Sie WPS, um Brute-Force-Angriffe zu verhindern.';

  @override
  String get changeDefaultPasswordsTaskTitle => 'Standardpasswörter ändern';

  @override
  String get changeDefaultPasswordsTaskDesc =>
      'Ändern Sie die standardmäßigen Admin-Zugangsdaten.';

  @override
  String get runSpeedTestTaskTitle => 'Geschwindigkeitstest durchführen';

  @override
  String get runSpeedTestTaskDesc =>
      'Überprüfen Sie, ob Sie die bezahlte Geschwindigkeit erhalten.';

  @override
  String get optimizeChannelTaskTitle => 'WLAN-Kanal optimieren';

  @override
  String get optimizeChannelTaskDesc =>
      'Wechseln Sie zu einem weniger überlasteten WLAN-Kanal.';

  @override
  String get lanViewListLabel => 'Liste';

  @override
  String get lanViewMapLabel => 'Karte';

  @override
  String get speedHubTitle => 'Geschwindigkeit';

  @override
  String get breachMonitorTitle => 'Leck-Monitor';

  @override
  String get breachMonitorSubtitle => 'Prüfen, ob ein Passwort geleakt wurde';

  @override
  String get breachInputLabel => 'Zu prüfendes Passwort';

  @override
  String get breachCheckButton => 'Passwort prüfen';

  @override
  String get breachCheckingButton => 'Wird geprüft...';

  @override
  String get breachResultSafeTitle => 'Nicht gefunden';

  @override
  String get breachResultCompromisedTitle => 'Kompromittiert';

  @override
  String get breachResultSafe =>
      'Dieses Passwort wurde in keinem bekannten Datenleck gefunden. Das garantiert keine Stärke — wählen Sie lange, einzigartige Passwörter.';

  @override
  String breachResultCompromised(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dieses Passwort erscheint in $countString bekannten Leck-Datensätzen. Verwenden Sie es nicht mehr und ändern Sie es sofort.';
  }

  @override
  String get breachAdvice =>
      'Ersetzen Sie es durch ein einzigartiges Passwort und aktivieren Sie die Zwei-Faktor-Authentifizierung für betroffene Konten.';

  @override
  String get breachError =>
      'Leck-Prüfung fehlgeschlagen. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get breachPrivacyNote =>
      'Es wird nur ein 5-Zeichen-Hash-Präfix gesendet. Ihr Passwort verlässt dieses Gerät nie.';

  @override
  String get breachWhatTitle => 'Was ist das?';

  @override
  String get breachWhatBody =>
      'Im Laufe der Jahre wurden unzählige Websites gehackt, und Milliarden von Passwörtern wurden gestohlen und online geleakt. Angreifer nutzen diese fertigen Listen, um in Konten einzubrechen. Dieses Werkzeug zeigt Ihnen, ob ein von Ihnen verwendetes Passwort in diesen Leak-Listen vorkommt. Falls ja, ist dieses Passwort nicht mehr sicher und sollte geändert werden.';

  @override
  String get breachHowTitle => 'Wie funktioniert es?';

  @override
  String get breachStep1 =>
      'Das eingegebene Passwort wird auf diesem Gerät in einen unumkehrbaren Fingerabdruck (einen SHA-1-Hash) umgewandelt.';

  @override
  String get breachStep2 =>
      'Nur die ersten 5 Zeichen dieses Fingerabdrucks werden an den Dienst Have I Been Pwned gesendet. Er liefert Tausende möglicher Fingerabdrücke zurück, die mit diesen 5 Zeichen beginnen.';

  @override
  String get breachStep3 =>
      'Welcher Fingerabdruck zu Ihrem Passwort gehört, wird vollständig auf diesem Gerät abgeglichen. Der Dienst kann nie erfahren, nach welchem Passwort Sie gefragt haben.';

  @override
  String get breachSafetyTitle =>
      'Warum die Eingabe Ihres Passworts sicher ist';

  @override
  String get breachSafety1 =>
      'Das Passwort selbst verlässt Ihr Gerät nie — nur ein 5-Zeichen-Fingerabdruck-Präfix wird über das Internet gesendet.';

  @override
  String get breachSafety2 =>
      'Dieses 5-Zeichen-Präfix wird von Tausenden verschiedener Passwörter geteilt und verrät weder Ihre Identität noch Ihr Passwort (k-Anonymität).';

  @override
  String get breachSafety3 =>
      'Das Passwort wird nie gespeichert oder protokolliert und wird vom Bildschirm gelöscht, sobald die Prüfung abgeschlossen ist.';

  @override
  String get breachTransparencyLabel => 'Das Einzige, was online gesendet wird';

  @override
  String get breachTransparencyEmpty =>
      'Geben Sie ein Passwort ein; die 5 zu sendenden Zeichen erscheinen hier live.';

  @override
  String get breachTransparencyHint =>
      'Diese 5 Zeichen sind nur der Anfang des Fingerabdrucks Ihres Passworts — das Passwort lässt sich daraus nicht rekonstruieren.';

  @override
  String get dnsInfoDohTitle => 'DNS over HTTPS (DoH)';

  @override
  String get dnsInfoDohDesc =>
      'DoH verschlüsselt DNS-Anfragen in normalem HTTPS-Verkehr. „Erreichbar“ heißt nur, dass das Netz DoH durchlässt, nicht dass dein Handy es nutzt. Zum Verschlüsseln aktiviere Privates DNS in den Android-Einstellungen.';

  @override
  String get dnsInfoDotTitle => 'DNS over TLS (DoT)';

  @override
  String get dnsInfoDotDesc =>
      'DoT verschlüsselt Ihre DNS-Anfragen ebenfalls, jedoch über einen separaten verschlüsselten Kanal auf Port 853. Das Ziel ist dasselbe: DNS-Abfragen privat zu halten. Manche Netzwerke blockieren Port 853 — dann sehen Sie \'Blockiert\' und Ihr Gerät greift möglicherweise auf unverschlüsseltes DNS zurück.';

  @override
  String get dashSsidHidden => 'Netzwerkname verborgen';

  @override
  String get dashConnDetailCopyHint => 'Zum Kopieren auf einen Wert tippen';

  @override
  String dashValueCopied(String label) {
    return '$label kopiert';
  }

  @override
  String get planSpeedEnterCta => 'Tarifgeschwindigkeit eingeben';

  @override
  String get planSpeedSheetHint =>
      'Die Download-Geschwindigkeit deines Tarifs. Steht auf der Rechnung oder in der App des Anbieters.';

  @override
  String get planSpeedPlanLabel => 'Tarif';

  @override
  String get planSpeedMeasuredLabel => 'Durchschnitt';

  @override
  String planSpeedPercentOfPlan(int percent) {
    return '$percent% Ihres Tarifs';
  }

  @override
  String get ispEvidenceTitle =>
      'Torcav — Nachweis der Internetgeschwindigkeit';

  @override
  String get ispEvidenceGeneratedAt => 'Erstellt';

  @override
  String get ispEvidenceBest => 'Beste Messung';

  @override
  String get ispEvidenceSamples => 'Messungen';

  @override
  String get ispEvidenceDisclaimer =>
      'Hinweis: Gemessen auf diesem Handy mit Torcav über das Heim-WLAN. Einzelwerte schwanken je nach Uhrzeit und WLAN-Bedingungen. Der Bericht dokumentiert das gemessene Tempo; ein rechtliches Ergebnis garantiert er nicht.';

  @override
  String get scheduledSpeedTestLabel =>
      'Zweimal täglich Geschwindigkeit messen';

  @override
  String get scheduledSpeedTestDesc =>
      'Nur im WLAN, höchstens 100 MB pro Messung. Nie über Mobilfunk.';

  @override
  String get reviewLanDevicesTaskTitle => 'Geräte im Netzwerk prüfen';

  @override
  String get reviewLanDevicesTaskDesc =>
      'Öffnen Sie die LAN-Liste und bestätigen Sie, dass Sie jedes Gerät und jeden offenen Dienst kennen.';

  @override
  String get reviewTrustedNetworkTaskTitle =>
      'Dieses vertraute Netzwerk erneut prüfen';

  @override
  String get reviewTrustedNetworkTaskDesc =>
      'Sein Fingerabdruck hat sich seit der Vertrauensfreigabe geändert. Prüfen Sie, ob es noch dasselbe Netzwerk ist.';

  @override
  String get leaveNetworkTaskTitle => 'Dieses Netzwerk verlassen';

  @override
  String get leaveNetworkTaskDesc =>
      'Der Verkehr hier kann abgefangen werden. Keine Router-Einstellung behebt das — trennen Sie die Verbindung und nutzen Sie mobile Daten oder ein vertrautes Netzwerk.';

  @override
  String get showPasswordTooltip => 'Passwort anzeigen';

  @override
  String get hidePasswordTooltip => 'Passwort verbergen';

  @override
  String get placementNoSurvey => 'Auf diesem Rundgang wurde nichts gemessen';

  @override
  String get placementGoodCoverage =>
      'Überall, wo du warst, ist der Empfang gut';

  @override
  String get placementGoodCoverageDetail =>
      'Du musst den Router nicht umstellen.';

  @override
  String get placementRelocate =>
      'Stell den Router näher an die schwache Stelle';

  @override
  String get placementRelocateDetail =>
      'Die schwachen Stellen liegen beieinander. Stell den Router etwa auf halben Weg dorthin, weg von Fernseher, Mikrowelle und Kühlschrank.';

  @override
  String get placementAddMesh => 'Den Router umzustellen reicht nicht';

  @override
  String get placementAddMeshDetail =>
      'Die schwachen Stellen sind verteilt. Stell ein Mesh-Gerät zwischen Router und schwachen Bereich.';

  @override
  String placementDeadZoneCount(int dead, int total) {
    return '$dead von $total gemessenen Punkten waren schwach';
  }

  @override
  String get healthReportTitle => 'Zustand des Heimnetzes';

  @override
  String get healthDialWifi => 'WLAN';

  @override
  String get healthDialSecurity => 'Sicherheit';

  @override
  String get healthDialInternet => 'Internet';

  @override
  String get healthDialLan => 'Geräte im Netz';

  @override
  String get healthHeadlineGreat => 'Ihr Heimnetz ist in gutem Zustand.';

  @override
  String healthHeadlineFocus(String dial) {
    return '$dial ist der Bereich, auf den Sie sich konzentrieren sollten.';
  }

  @override
  String healthHeadlineAttention(String dial) {
    return 'Sieh dir zuerst das an: $dial.';
  }

  @override
  String get healthActionMonthlyRecheck =>
      'Wiederholen Sie diesen Bericht monatlich, damit Ihnen Veränderungen auffallen.';

  @override
  String get healthActionWifi =>
      'Stellen Sie den Router höher und weg von großen Metallobjekten, oder ergänzen Sie einen Mesh-Knoten dort, wo das Signal abfällt.';

  @override
  String get healthActionSecurity =>
      'Tippe auf der Statusseite auf Sicherheit; ich führe dich Schritt für Schritt durch.';

  @override
  String get healthActionInternet =>
      'Tippe auf der Statusseite auf Aktualisieren; ich finde die Ursache.';

  @override
  String healthActionLanRisky(String ip, String vendor) {
    return 'Das Gerät unter $ip ($vendor) wirkt riskant. Tippe es im Tab Geräte an, dort steht warum.';
  }

  @override
  String get healthActionLanCaution =>
      'Einige Geräte haben einen offenen Port. Im Tab Geräte siehst du welche.';

  @override
  String get healthActionShare =>
      'Betreut jemand anderes das Netz, schick dieser Person die Zusammenfassung.';

  @override
  String get healthReportShare => 'Zusammenfassung senden';

  @override
  String get healthReportEmpty =>
      'Führen Sie zuerst einen WLAN-Scan durch — der Bericht entsteht aus dem, was die anderen Werkzeuge gemessen haben.';

  @override
  String a11ySignalTrend(int quality, int count, int rssi) {
    return '$quality Prozent Qualität, $count letzte Messungen, zuletzt $rssi dBm';
  }

  @override
  String get a11ySignalTrendUnknown => 'noch keine Signalmessung';

  @override
  String a11yScoreTrend(int score, int count) {
    return 'zuletzt $score von 100, $count Punkte erfasst';
  }

  @override
  String get a11yScoreTrendEmpty => 'noch kein Verlauf';

  @override
  String a11yChannelBars(int count, int channel, String rating) {
    return '$count Kanäle bewertet, bester ist Kanal $channel mit $rating von 10';
  }

  @override
  String get a11yChannelBarsEmpty => 'noch keine Kanalbewertung';

  @override
  String a11yThreatEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sicherheitsereignisse',
      one: '1 Sicherheitsereignis',
      zero: 'keine aktuellen Sicherheitsereignisse',
    );
    return '$_temp0';
  }

  @override
  String a11ySpeedSnapshot(String down, String up) {
    return 'Download $down Megabit, Upload $up Megabit';
  }

  @override
  String get a11ySpeedSnapshotEmpty => 'noch kein Speedtest';

  @override
  String a11ySpectrumChart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Netzwerke in diesem Band',
      one: '1 Netzwerk in diesem Band',
      zero: 'keine Netzwerke in diesem Band sichtbar',
    );
    return '$_temp0, nach Kanal und Breite dargestellt';
  }

  @override
  String a11yHourlyChart(int count, int channels) {
    return 'Kanalqualität nach Stunde: $count Messungen über $channels Kanäle';
  }

  @override
  String get a11yHourlyChartEmpty => 'noch kein Stundenverlauf';

  @override
  String a11yChannelHistoryChart(int count, int channels) {
    return 'Verlauf der Kanalqualität: $count Messungen über $channels Kanäle';
  }

  @override
  String a11yCoverageMap(int count, int weak) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen',
      one: '1 Messung',
      zero: 'noch keine Messungen',
    );
    return 'Abdeckungskarte: $_temp0, davon $weak schwach';
  }

  @override
  String get failureGeneric =>
      'Etwas ist schiefgelaufen. Versuchen Sie es erneut.';

  @override
  String get failureHostnameNotFound =>
      'Dieses Gerät veröffentlicht keinen Hostnamen.';

  @override
  String get failureOsUnknown =>
      'Das Betriebssystem ließ sich aus den offenen Ports nicht bestimmen.';

  @override
  String get failureNetworkNotFound =>
      'Dieses Netzwerk ist nicht mehr in Reichweite.';

  @override
  String get failureLocationPermission =>
      'WLAN-Scans brauchen unter Android die Standortberechtigung. Erteilen Sie sie in den Systemeinstellungen.';

  @override
  String get failureScanUnavailable =>
      'Scan-Ergebnisse konnten nicht gelesen werden. Prüfen Sie, ob Standort in den Systemeinstellungen aktiviert ist.';

  @override
  String get failureNoNetworksFound =>
      'Keine WLAN-Netzwerke gefunden. Prüfen Sie, ob WLAN und Standort beide aktiv sind.';

  @override
  String get failureScanConsentRequired =>
      'Der Scan Ihres Netzwerks braucht zuerst Ihre Bestätigung.';

  @override
  String get failureScanTargetTooLarge =>
      'Dieser Bereich ist zu groß zum Scannen. Bleiben Sie bei einem /24-Subnetz oder kleiner.';

  @override
  String get failureDeepScanBlocked =>
      'Tiefenscans sind deaktiviert, solange der strenge Sicherheitsmodus aktiv ist.';

  @override
  String get failureScanTargetNotLocal =>
      'Dieses Gerät liegt außerhalb Ihres lokalen Netzwerks, daher scannt Torcav es nicht.';

  @override
  String get dataCatWifiScanHistory => 'WLAN-Scanverlauf';

  @override
  String get dataCatSpeedTests => 'Speedtest-Ergebnisse';

  @override
  String get dataCatDiagnoses => 'Diagnoseverlauf';

  @override
  String get categoryDiagnosisHistory => 'Diagnoseverlauf';

  @override
  String get dataCatSecurityEvents => 'Sicherheitsereignisse';

  @override
  String get dataCatKnownNetworks => 'Bekannte und vertraute Netzwerke';

  @override
  String get dataCatChannelRatings => 'Verlauf der Kanalbewertungen';

  @override
  String get dataCatHeatmapSessions => 'Heatmap-Sitzungen';

  @override
  String get dataCatLanScan => 'LAN-Scan (zuletzt)';

  @override
  String get dataCatDeviceLabels => 'Geänderte Gerätenamen';

  @override
  String get dataCatPinnedNetworks => 'Angeheftete Netzwerke';

  @override
  String get dataCatScoreHistory => 'Verlauf des Sicherheitswerts';

  @override
  String get dataCatNetworkContexts => 'Geänderte Netzwerkkontexte';

  @override
  String get dataCatRouterHardening => 'Fortschritt der Router-Härtung';

  @override
  String get risksBullet7 =>
      'Ist privates DNS (strikter Modus) aktiv, startet Schnell-DNS nicht: Android kann beides nicht zusammen betreiben, und keine App könnte Adressen auflösen. Wird privates DNS während des Betriebs eingeschaltet, beendet sich Schnell-DNS selbst.';

  @override
  String get callHealthAdviceSymmetricNat =>
      'Dein Netz (Router oder Anbieter) nutzt symmetrisches NAT, Anrufe laufen ggf. über Relays. Bei Problemen versuche es über Mobilfunk.';

  @override
  String get callHealthAdviceJitter =>
      'Schwankungen oder unbeantwortete Anfragen begrenzen die Anrufqualität. Im WLAN näher an den Router und möglichst 5 GHz; große Downloads während des Anrufs pausieren.';

  @override
  String get storageEphemeralNotice =>
      'Der sichere Speicher konnte nicht geöffnet werden, daher werden jetzt geänderte Einstellungen nicht gespeichert. Ihre bisherigen Daten sind unverändert; ein Neustart des Telefons behebt das meist.';

  @override
  String get deviceNicknameAdd => 'Gerät benennen';

  @override
  String get deviceNicknameEdit => 'Umbenennen';

  @override
  String get deviceNicknameDialogTitle => 'Gerätename';

  @override
  String get deviceNicknameHint => 'z. B. Aylas Tablet';

  @override
  String get deviceNicknameClear => 'Namen entfernen';

  @override
  String get wifiShareTitle => 'WLAN teilen';

  @override
  String get wifiShareIntro =>
      'Erstellen Sie einen QR-Code für Ihr Netzwerk. Gäste richten die Handykamera darauf und verbinden sich mit einem Tipp.';

  @override
  String get wifiShareSsidLabel => 'Netzwerkname (SSID)';

  @override
  String get wifiShareSecurityLabel => 'Sicherheit';

  @override
  String get wifiShareSecurityWpa => 'WPA / WPA2 / WPA3';

  @override
  String get wifiShareSecurityWep => 'WEP (veraltet)';

  @override
  String get wifiShareSecurityOpen => 'Offen (ohne Passwort)';

  @override
  String get wifiSharePasswordLabel => 'WLAN-Passwort';

  @override
  String get wifiShareTogglePassword => 'Passwort ein-/ausblenden';

  @override
  String get wifiShareHiddenLabel => 'Verstecktes Netzwerk';

  @override
  String get wifiShareMissingSsid =>
      'Geben Sie den Netzwerknamen ein, um den Code zu erstellen.';

  @override
  String get wifiSharePasswordShort =>
      'WLAN-Passwörter haben mindestens 8 Zeichen.';

  @override
  String get wifiSharePasswordLong =>
      'WLAN-Passwörter haben höchstens 64 Zeichen.';

  @override
  String get wifiShareScanHint =>
      'Kamera auf dem Handy des Gastes öffnen und auf den Code richten.';

  @override
  String get wifiShareButton => 'Code teilen';

  @override
  String wifiShareMessage(String ssid) {
    return 'Scannen, um \"$ssid\" beizutreten';
  }

  @override
  String get wifiSharePrivacyNote =>
      'Das Passwort wird von Torcav weder gespeichert noch irgendwohin gesendet. Beachten Sie: Wer den Code oder sein Bild hat, kann sich mit Ihrem Netzwerk verbinden.';

  @override
  String get statusLevelGood => 'Gut';

  @override
  String get statusLevelAttention => 'Achtung';

  @override
  String get statusLevelProblem => 'Problem';

  @override
  String get statusLevelUnknown => 'Unbekannt';

  @override
  String get statusTitleHealthy => 'Deine Verbindung ist gut';

  @override
  String get statusTitleDisconnected =>
      'Du bist nicht mit einem WLAN verbunden';

  @override
  String get statusBodyDisconnected =>
      'Verbinde dich mit einem WLAN, dann siehst du hier seinen Zustand.';

  @override
  String get statusTitleWeakSignal => 'Dein WLAN-Signal ist schwach';

  @override
  String get statusTitleCrowdedChannel =>
      'Der Kanal deines Routers ist überfüllt';

  @override
  String get statusTitleBufferbloat => 'Unter Last stockt deine Verbindung';

  @override
  String get statusTitleIspSlow => 'Deine Leitung ist langsam';

  @override
  String get statusTitleSlowDns => 'Seiten brauchen lange zum Laden';

  @override
  String get statusCauseHealthy =>
      'Signal und Verbindung sehen gerade gut aus.';

  @override
  String get statusCauseWeakSignal =>
      'Dein Handy ist weit vom Router entfernt oder es sind zu viele Wände dazwischen.';

  @override
  String get statusCauseCrowdedChannel =>
      'Netze in der Nähe teilen sich deinen Kanal – das bremst dich.';

  @override
  String get statusCauseBufferbloat =>
      'Während etwas lädt, ruckeln Anrufe und Spiele.';

  @override
  String get statusCauseIspSlow =>
      'Dein WLAN ist in Ordnung; die Bremse scheint beim Anbieter zu liegen.';

  @override
  String get statusCauseSlowDns =>
      'Das Nachschlagen von Webadressen (DNS) dauert zu lange.';

  @override
  String get statusSpeedTestCta => 'Tempo messen';

  @override
  String statusOtherIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere kleine Probleme',
      one: '+1 weiteres kleines Problem',
    );
    return '$_temp0';
  }

  @override
  String get statusHideOtherIssues => 'Kleine Probleme ausblenden';

  @override
  String get statusRevealSsid => 'Erlauben, um den Netznamen zu sehen';

  @override
  String get tileSpeed => 'Tempo';

  @override
  String get tileSecurity => 'Sicherheit';

  @override
  String get signalStrong => 'Stark';

  @override
  String get signalFair => 'Mittel';

  @override
  String get signalWeak => 'Schwach';

  @override
  String get signalCaptionFair => 'Kann zeitweise langsam sein';

  @override
  String get signalCaptionWeak => 'Tempo kann sinken';

  @override
  String get speedNotMeasured => 'Nicht gemessen';

  @override
  String securityCaptionAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Warnungen',
      one: '1 Warnung',
    );
    return '$_temp0';
  }

  @override
  String get securityCaptionModerate => 'Ausbaufähig';

  @override
  String get securityCaptionAtRisk => 'Schwacher Schutz';

  @override
  String get connCompareBasis =>
      'Verglichen wird die Signalstärke, nicht das Tempo.';

  @override
  String get fixGuideTitleWeakSignal => 'Signal verbessern';

  @override
  String get fixGuideTitleCrowdedChannel => 'Kanal wechseln';

  @override
  String get fixGuideTitleBufferbloat => 'Verzögerung unter Last senken';

  @override
  String get fixGuideTitleIspSlow => 'Beim Anbieter melden';

  @override
  String get fixGuideTitleSlowDns => 'DNS beschleunigen';

  @override
  String get fixOpenRouterPage => 'Router-Seite öffnen';

  @override
  String fixRecommendedChannel(int channel) {
    return 'Empfohlener Kanal: $channel';
  }

  @override
  String get fixOpenDnsOptimizer => 'DNS auf diesem Handy ändern';

  @override
  String get fixOpenPlanReport => 'Bericht ansehen';

  @override
  String get fixOpenHeatmap => 'Schwache Räume auf der Karte finden';

  @override
  String get fixOpenHardening => 'Router-Einstellungsassistent';

  @override
  String get fixOpenExpertTool => 'Experte: Detailwerkzeug öffnen';

  @override
  String get fixHandsOffNote =>
      'Torcav greift nie in deinen Router ein; die Änderung machst du. Dein Router-Passwort gelangt nie in die App – die Seite öffnet sich in deinem eigenen Browser.';

  @override
  String get fixRecheckCta => 'Erledigt – neu messen';

  @override
  String get fixRecheckRunning => 'Wird neu gemessen…';

  @override
  String get fixRecheckRunningBody =>
      'Dieselben Messungen zeigen, ob die Änderung geholfen hat.';

  @override
  String get fixRecheckFailed =>
      'Die Messung konnte nicht abgeschlossen werden.';

  @override
  String get fixResultFixed => 'Behoben';

  @override
  String get fixResultFixedBody =>
      'Das Problem taucht in den Messungen nicht mehr auf.';

  @override
  String get fixResultImproved => 'Etwas besser';

  @override
  String get fixResultImprovedBody =>
      'Es ist kleiner, aber nicht weg. Probier auch die übrigen Schritte.';

  @override
  String get fixResultUnchanged => 'Noch unverändert';

  @override
  String get fixResultUnchangedBody =>
      'Die Messwerte sind gleich. Prüfe, ob die Einstellung gespeichert wurde, oder probier den nächsten Schritt.';

  @override
  String fixNextCause(String cause) {
    return 'Als Nächstes prüfen: $cause';
  }

  @override
  String get fixBefore => 'Vorher';

  @override
  String get fixAfter => 'Jetzt';

  @override
  String get fixBackToStatus => 'Zurück zum Status';

  @override
  String get fixTryAgain => 'Neu messen';

  @override
  String get toolsNearbyNetworks => 'Netze in der Nähe';

  @override
  String get settingsPlanSpeed => 'Geschwindigkeit meines Tarifs';

  @override
  String get settingsPlanSpeedNotSet => 'Nicht festgelegt';

  @override
  String get settingsAdvanced => 'Erweitert';

  @override
  String get onboardingIntroTitle =>
      'Wir sagen dir, warum dein Internet langsam ist.';

  @override
  String get onboardingIntroBody =>
      'Kein Fachwissen nötig. Torcav prüft, findet die Ursache und zeigt dir, was zu tun ist.';

  @override
  String get onboardingPromisePlain => 'Sagt in klaren Worten, was los ist';

  @override
  String get onboardingPromiseSteps =>
      'Zeigt Schritt für Schritt, wie du es behebst';

  @override
  String get onboardingPromisePrivate =>
      'Deine Daten bleiben auf diesem Handy; kein Konto nötig';

  @override
  String get onboardingLocationWhyTitle =>
      'Für den Namen deines Netzes braucht es eine Berechtigung';

  @override
  String get onboardingLocationWhyBody =>
      'Android zeigt Apps WLAN-Namen nur mit der Standortberechtigung.';

  @override
  String get onboardingLocationPromise =>
      'Torcav liest und speichert deinen Standort nicht; die Berechtigung dient nur den Netznamen.';

  @override
  String get onboardingPlanTitle => 'Wie schnell ist dein Internettarif?';

  @override
  String get onboardingPlanBody =>
      'Steht auf deiner Rechnung oder in der App deines Anbieters. Damit sagen wir dir, ob du bekommst, wofür du zahlst.';

  @override
  String get onboardingPlanField => 'Tarif-Tempo';

  @override
  String get onboardingPlanSkip => 'Weiß ich nicht – später';

  @override
  String get onboardingAgreeTitle => 'Ein letzter Schritt';

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get statusTitleMobile => 'Du nutzt mobile Daten';

  @override
  String statusBodyMobile(String network) {
    return 'Dein Internet läuft über $network. Verbinde dich mit einem WLAN, um hier dein Heimnetz zu sehen.';
  }

  @override
  String get statusMobileNetworkFallback => 'das Mobilfunknetz';

  @override
  String statusUpdatedAgo(String ago) {
    return 'Aktualisiert: $ago';
  }

  @override
  String get bgWatchTitle => 'Während die App geschlossen war';

  @override
  String bgWatchOutages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Internetausfälle',
      one: '1 Internetausfall',
    );
    return '$_temp0';
  }

  @override
  String bgWatchDnsFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DNS-Störungen',
      one: '1 DNS-Störung',
    );
    return '$_temp0';
  }

  @override
  String bgWatchWeakSignal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal schwaches Signal',
      one: 'einmal schwaches Signal',
    );
    return '$_temp0';
  }

  @override
  String bgWatchAccessPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unbekannte Zugangspunkte',
      one: '1 unbekannter Zugangspunkt',
    );
    return '$_temp0';
  }

  @override
  String get bgWatchSheetTitle => 'Hintergrundprüfung – letzte 24 Stunden';

  @override
  String get bgWatchCheckNote =>
      'Geprüft wird, wann Android es zulässt (etwa alle 30 Min.); die Zeiten sind Prüfzeitpunkte, nicht der genaue Beginn.';

  @override
  String get bgFindingInternetDown => 'WLAN verbunden, aber kein Internet';

  @override
  String bgFindingInternetRestored(String since) {
    return 'Internet wieder da (Problem zuerst bei der Prüfung um $since gesehen)';
  }

  @override
  String get bgFindingDnsFailure => 'Der DNS des Routers antwortete nicht';

  @override
  String bgFindingDnsRestored(String since) {
    return 'DNS antwortet wieder (Problem zuerst bei der Prüfung um $since gesehen)';
  }

  @override
  String bgFindingWeakSignal(int rssi) {
    return 'WLAN-Signal wurde schwach ($rssi dBm)';
  }

  @override
  String get bgFindingUnfamiliarAp =>
      'Das Telefon hat sich mit einem bisher unbekannten Zugangspunkt dieses Netzes verbunden';

  @override
  String bgFindingEnvShift(int from, int to) {
    return 'Netze in der Nähe: von $from auf $to';
  }

  @override
  String get monitorNoInternetTitle => 'WLAN ohne Internet';

  @override
  String get monitorNoInternetBody =>
      'Dein Telefon ist im WLAN, erreicht aber das Internet nicht. Ein Neustart des Routers hilft meist; Details in Torcav.';

  @override
  String get monitorDnsFailureTitle => 'Der DNS deines Routers antwortet nicht';

  @override
  String get monitorDnsFailureBody =>
      'Das Internet ist erreichbar, aber Namen werden nicht aufgelöst. Öffne Torcav für die Lösungsschritte.';

  @override
  String bgLastCheck(String ago) {
    return 'Letzte Prüfung: $ago';
  }

  @override
  String get bgNeverRan => 'Noch keine Prüfung gelaufen';

  @override
  String get bgStartFailed =>
      'Hintergrundüberwachung konnte nicht gestartet werden.';

  @override
  String get apWatchTitle => 'Zugangspunkt-Überwachung';

  @override
  String get apWatchOn =>
      'An – meldet, wenn ein unbekannter Zugangspunkt deinem Netz beitritt.';

  @override
  String get apWatchOff =>
      'Benötigt Standort „Immer zulassen“; sonst verbirgt Android Zugangspunkte vor Hintergrundprüfungen.';

  @override
  String get apWatchGrant => 'Zulassen';

  @override
  String get apWatchDisclosureTitle => 'Standort im Hintergrund';

  @override
  String get apWatchDisclosureDesc =>
      'Android zeigt im Hintergrund nur dann, mit welchem WLAN-Zugangspunkt du verbunden bist, wenn der Standort immer erlaubt ist. Torcav nutzt das nur, um unbekannte Zugangspunkte zu bemerken; dein Standort wird nicht gespeichert und verlässt das Gerät nie.';

  @override
  String get apWatchSettingsHint =>
      'Wähle auf dem nächsten Bildschirm „Immer zulassen“.';

  @override
  String get signalGraphScanNote =>
      'Andere Netze lassen sich nur per WLAN-Scan lesen – Android erlaubt das viermal in 2 Minuten, so schnell bewegt sich die Kurve.';

  @override
  String sdMetricIspPlan(String download, String pct, String plan) {
    return '$download Mbit/s — $pct % deines $plan-Mbit/s-Tarifs';
  }

  @override
  String sdThresholdIspPlan(String healthy) {
    return 'Gesund ≥ $healthy % des Tarifs';
  }

  @override
  String sdMetricWifiLink(String link, String plan) {
    return 'WLAN-Verbindungsrate: $link Mbit/s · Tarif: $plan Mbit/s';
  }

  @override
  String sdThresholdWifiLink(String needed) {
    return 'Dieser Tarif braucht ≥ $needed Mbit/s Verbindungsrate';
  }

  @override
  String get primaryCauseWifiLinkLimitedTitle => 'Die WLAN-Verbindung bremst';

  @override
  String get primaryCauseWifiLinkLimitedDesc =>
      'Die WLAN-Verbindung deines Handys zum Router ist zu langsam für deinen Tarif. Die Leitung kann in Ordnung sein — der Engpass ist die WLAN-Verbindung.';

  @override
  String get statusTitleWifiLinkLimited =>
      'Dein WLAN ist langsamer als dein Tarif';

  @override
  String get statusCauseWifiLinkLimited =>
      'Die Leitung wirkt in Ordnung; die WLAN-Verbindung deines Handys schafft das volle Tempo nicht.';

  @override
  String get fixGuideTitleWifiLinkLimited => 'WLAN-Verbindung beschleunigen';

  @override
  String get categoryWifiLink => 'WLAN-Verbindung';

  @override
  String get sdWifiLinkLimitedWhatIs =>
      'Die Verbindungsrate ist das Tempo, auf das sich Handy und Router per Funk geeinigt haben. Echte Downloads erreichen nur etwa 60 % davon — eine 72-Mbit/s-Verbindung schafft rund 45 Mbit/s.';

  @override
  String get sdWifiLinkLimitedWhyItMatters =>
      'Liegt die Verbindungsrate unter dem, was dein Tarif braucht, ist nicht der Anbieter der Engpass — eine Beschwerde würde zu Recht mit „Ihre Leitung ist in Ordnung“ beantwortet.';

  @override
  String get sdWifiLinkLimitedHowToFix1 =>
      'Hat dein Router ein 5-GHz-Netz (oft gleicher Name mit „5G“), verbinde dich damit — es ist meist um ein Vielfaches schneller.';

  @override
  String get sdWifiLinkLimitedHowToFix2 =>
      'Miss noch einmal direkt neben dem Router; springt das Tempo hoch, begrenzen Entfernung oder Wände.';

  @override
  String get sdWifiLinkLimitedHowToFix3 =>
      'Ältere Handys und reine 2,4-GHz-Geräte erreichen per WLAN keine hohen Tarifgeschwindigkeiten; ein Kabel oder ein neueres Gerät kann nötig sein.';

  @override
  String get sdWifiLinkLimitedHowToFix4 =>
      'Erst wenn es neben dem Router im 5-GHz-Netz langsam bleibt, wende dich an den Anbieter.';

  @override
  String sdWifiLinkLimitedEstimate(String max, String plan) {
    return 'Mit dieser Verbindung sind höchstens ~$max Mbit/s drin; dein Tarif hat $plan Mbit/s.';
  }

  @override
  String speedTestMobileDataBody(int megabytes) {
    return 'Du bist im Mobilfunk. Ein Test verbraucht etwa $megabytes MB von deinem Datenvolumen. Im WLAN kostet er nichts.';
  }

  @override
  String downloadVsPlanTitle(String mbps, int pct) {
    return 'Download: $mbps Mbit/s — $pct % deines Tarifs';
  }

  @override
  String speedResultVsPlan(int pct, String plan) {
    return '$pct % deines $plan-Mbit/s-Tarifs';
  }

  @override
  String get statusCauseHealthyWithNote =>
      'Deine Verbindung ist in Ordnung; unten gibt es einen Punkt zum Ansehen.';

  @override
  String get statusTitleOpenNetwork => 'Dein WLAN hat kein Passwort';

  @override
  String get statusCauseOpenNetwork =>
      'Deine Verbindung ist in Ordnung, aber jeder in der Nähe kann sich verbinden und sehen, welche Seiten du aufrufst, und alles ohne HTTPS mitlesen.';

  @override
  String get statusTitleOutdatedSecurity => 'Dein WLAN ist veraltet geschützt';

  @override
  String get statusCauseOutdatedSecurity =>
      'Deine Verbindung ist in Ordnung, aber das Netz nutzt alte, leicht knackbare Verschlüsselung (WEP/WPA).';

  @override
  String get statusTitlePublicNetwork => 'Du bist in einem öffentlichen Netz';

  @override
  String get statusCausePublicNetwork =>
      'Andere in diesem Netz können sehen, welche Seiten du aufrufst, und alles ohne HTTPS mitlesen; Banking besser über Mobilfunk.';

  @override
  String get statusTitleRouterRisk =>
      'Eine Router-Sicherheitseinstellung muss korrigiert werden';

  @override
  String get statusCauseRouterRisk =>
      'Deine Verbindung ist in Ordnung; die Sicherheitsprüfung hat ein Problem in den Router-Einstellungen gefunden.';

  @override
  String get secGuideOpenTitle => 'Gib deinem WLAN ein Passwort';

  @override
  String get secGuideOutdatedTitle => 'Verschlüsselung aktualisieren';

  @override
  String get secGuidePublicTitle => 'Sicher bleiben im öffentlichen Netz';

  @override
  String get secGuideRouterTitle => 'Router-Einstellung korrigieren';

  @override
  String get secGuideRouterLogin =>
      'Öffne die Admin-Seite deines Routers (Knopf unten). Die Zugangsdaten stehen meist auf dem Etikett unter dem Router.';

  @override
  String get secGuideOpen2 =>
      'Wähle in der WLAN-Sicherheitseinstellung WPA2-Personal oder WPA3 und setze ein Passwort mit mindestens 12 Zeichen.';

  @override
  String get secGuideReconnect =>
      'Speichern. Deine Geräte verbinden sich mit dem neuen Passwort neu; prüfe dann hier noch einmal.';

  @override
  String get secGuideOutdated2 =>
      'Stelle den Sicherheitstyp von WEP oder WPA auf WPA2-Personal (AES) oder WPA3 um.';

  @override
  String get secGuideOutdated3 =>
      'Gibt es die Option nicht, ist der Router vielleicht zu alt; frag deinen Anbieter nach einem neueren.';

  @override
  String get secGuidePublic1 =>
      'Banking, Zahlungen und Passwortänderungen besser über Mobilfunk oder ein vertrauenswürdiges Netz.';

  @override
  String get secGuidePublic2 =>
      'Gib keine Passwörter auf Seiten ohne Schloss-Symbol in der Adressleiste ein.';

  @override
  String get secGuidePublic3 =>
      'Verhindere, dass sich dein Handy selbst verbindet: Schalte in den WLAN-Einstellungen „Automatisch verbinden“ für dieses Netz aus.';

  @override
  String get secGuideRouter2 =>
      'Ändere die Einstellung, die die Prüfung markiert hat (z. B. WPS ausschalten). Welche, steht im Sicherheitszentrum.';

  @override
  String get secGuideDoneRecheck => 'Erledigt — erneut prüfen';

  @override
  String get secGuideOpenSecurity => 'Alle Sicherheitsprüfungen ansehen';

  @override
  String get statusWhatToDoCta => 'Was kann ich tun?';

  @override
  String get secGuideGotIt => 'Verstanden';

  @override
  String get secGuideThisIsHome => 'Das ist mein Heimnetz';

  @override
  String get ispEvidenceSpread => 'Niedrigster / Median / höchster Wert';

  @override
  String get ispEvidenceEvening => 'Abends (19–24 Uhr)';

  @override
  String get ispEvidenceDaytime => 'Übriger Tag';

  @override
  String ispEvidenceTestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tests',
      one: '1 Test',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceServer =>
      'Messserver: Cloudflare (speed.cloudflare.com), über die Torcav-App. Dies ist keine offizielle Messung.';

  @override
  String get ispEvidenceNextStepsHeader => 'Was du tun kannst';

  @override
  String get ispEvidenceStepIsp =>
      'Wende dich mit diesem Bericht an den Support deines Anbieters und lass dir eine Ticketnummer geben.';

  @override
  String get ispEvidenceStepBtkTest =>
      'Miss zusätzlich von derselben Adresse mit der offiziellen BTK-Speedtest-App und bewahre das Ergebnis auf — wenn möglich per Kabel am Router.';

  @override
  String get ispEvidenceStepEscalate =>
      'Wird es nicht gelöst, kannst du dich bei der BTK (über e-Devlet) beschweren und Abrechnungsstreitigkeiten vor die Verbraucherschiedsstelle (Tüketici Hakem Heyeti) bringen.';

  @override
  String get ispEvidenceStepOfficialTest =>
      'Hat die Telekom-Behörde deines Landes einen offiziellen Speedtest, miss auch damit von derselben Adresse und bewahre das Ergebnis auf, wenn möglich per Kabel am Router.';

  @override
  String get ispEvidenceStepRegulator =>
      'Wird es nicht gelöst, kannst du dich an die Telekom-Behörde deines Landes oder an den Verbraucherschutz wenden.';

  @override
  String get devicesIntroTitle => 'Sieh, wer in deinem WLAN ist';

  @override
  String get devicesIntroBody =>
      'Torcav listet die Geräte, die in deinem Netz antworten. An ihnen wird nichts verändert.';

  @override
  String get devicesIntroCta => 'Geräte finden';

  @override
  String devicesOnNetworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte verbunden',
      one: '1 Gerät verbunden',
      zero: 'Keine Geräte gefunden',
    );
    return '$_temp0';
  }

  @override
  String get deviceThisPhone => 'Dieses Handy';

  @override
  String get deviceRouter => 'Router';

  @override
  String get securityCalmChecking => 'Wird geprüft…';

  @override
  String get securityCalmSecure => 'Dein Netz wirkt geschützt';

  @override
  String get securityCalmAttention => 'Ein paar Punkte sind einen Blick wert';

  @override
  String get securityCalmCritical =>
      'Ein Sicherheitsproblem muss behoben werden';

  @override
  String securityCalmSummary(int score, int alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      alerts,
      locale: localeName,
      other: '$alerts Warnungen',
      one: '1 Warnung',
      zero: 'keine Warnungen',
    );
    return 'Sicherheitswert $score/100 · $_temp0';
  }

  @override
  String get reportsMaskIdentifiersTitle => 'Gerätekennungen ausblenden';

  @override
  String get offerProbeTitle => 'Belege automatisch sammeln?';

  @override
  String get offerProbeBody =>
      'Misst zweimal täglich, nur im WLAN, nie über Mobilfunk. Nach ein paar Tagen hast du einen Bericht für deinen Anbieter.';

  @override
  String get offerWatchTitle => 'Auch bei geschlossener App aufpassen?';

  @override
  String get offerWatchBody =>
      'Etwa alle 30 Minuten prüft Torcav, ob Internet und DNS antworten, und meldet sich, wenn nicht. Android kann Prüfungen zum Akkusparen verzögern.';

  @override
  String get offerTurnOn => 'Einschalten';

  @override
  String get measuredOnWifi => 'WLAN';

  @override
  String measuredOnWifiNamed(String ssid) {
    return 'WLAN · $ssid';
  }

  @override
  String get measuredOnMobile => 'Mobilfunk';

  @override
  String measuredOnMobileNamed(String operator) {
    return 'Mobilfunk · $operator';
  }

  @override
  String get measuredOnEthernet => 'Kabel';

  @override
  String get measuredOnUnknown => 'Verbindung nicht erfasst';

  @override
  String speedMeasuredOnMobileNote(String where) {
    return 'Gemessen über $where — nicht mit deinem Heimtarif verglichen.';
  }

  @override
  String speedMeasuredOnOtherNote(String where) {
    return 'Gemessen über $where — nicht dein Heimnetz, daher nicht mit deinem Tarif verglichen.';
  }

  @override
  String ispEvidenceMeasuredOn(String networks) {
    return 'Gemessen im: $networks (Heim-WLAN). Mobilfunk-Ergebnisse sind nicht enthalten.';
  }

  @override
  String ispEvidenceWifiLink(int dbm, int linkMbps) {
    return 'WLAN während der Tests: Median-Signal $dbm dBm, Verbindungsrate $linkMbps Mbit/s.';
  }

  @override
  String get whatItDoesNotBullet4 =>
      'Gesperrte Seiten werden nicht entsperrt: DNS wird nicht verschlüsselt, Sperren des Anbieters gelten weiter. Bei einem gesperrten Namen zeigt der Browser nach ein paar Sekunden „nicht gefunden“ statt der Sperrseite.';

  @override
  String get risksBullet8 =>
      'Cloudflare und Quad9 geben deinen ungefähren Standort nicht weiter, daher schicken dich manche Dienste (Videoanrufe, Streaming) zu einem etwas weiter entfernten Server; das kann einige zehn ms ausmachen. Google und OpenDNS geben ihn weiter.';

  @override
  String get stabilizerLatencyRiseTitle => 'Latenz gestiegen';

  @override
  String stabilizerLatencyRiseBody(String latency, String baseline) {
    return 'Die Latenz liegt bei $latency ms; in diesem Netz sind es normalerweise $baseline ms. Meist ist die Leitung ausgelastet: ein großer Download, ein Backup oder andere Geräte im Netz. Wenn du sie pausierst, sinkt die Latenz.';
  }

  @override
  String get stabilizerHudOffline => 'keine Verbindung';

  @override
  String get stabilizerHudNoResponse => 'keine Antwort';

  @override
  String get stabilizerNoNetwork => 'Keine Verbindung';

  @override
  String get stabilizerNoResponse => 'Keine Antwort';

  @override
  String get stabilizerStoppedTitle => 'Schnell-DNS beendet';

  @override
  String get stabilizerStoppedPrivateDnsBody =>
      'Privates DNS wurde eingeschaltet. Android kann beides nicht gleichzeitig betreiben; privates DNS nutzt bereits einen verschlüsselten Resolver.';

  @override
  String get stabilizerStoppedRevokedBody =>
      'Ein anderes VPN wurde eingeschaltet oder das VPN wurde in den Einstellungen getrennt.';

  @override
  String get stabilizerUnexpectedStopBody =>
      'Schnell-DNS wurde beendet, ohne dass du es ausgeschaltet hast. Vielleicht wurde das Telefon neu gestartet oder Android hat die App geschlossen. Schalte es bei Bedarf wieder ein.';

  @override
  String get stabilizerPrivateDnsTitle => 'Privates DNS ist aktiv';

  @override
  String stabilizerPrivateDnsBody(String name) {
    return 'Privates DNS ($name) ist aktiv. Android kann Schnell-DNS damit nicht betreiben: Keine App könnte mehr Adressen auflösen. Privates DNS nutzt bereits einen verschlüsselten Resolver, Schnell-DNS ist also nicht nötig. Wenn du es trotzdem nutzen willst, stelle privates DNS in den Telefoneinstellungen zuerst auf „Automatisch“.';
  }

  @override
  String get stabilizerOtherVpnTitle => 'Ein anderes VPN ist aktiv';

  @override
  String get stabilizerOtherVpnBody =>
      'Android betreibt immer nur ein VPN. Schaltest du Schnell-DNS ein, wird das aktuelle VPN (Firmen-VPN, Werbeblocker …) getrennt – und damit auch der Schutz oder Zugang, den es bietet.';

  @override
  String get stabilizerStartAnywayAction => 'Trotzdem einschalten';

  @override
  String get stabilizerDnsUnreachableTitle => 'DNS-Server nicht erreichbar';

  @override
  String get stabilizerDnsUnreachableBody =>
      'Kein DNS-Server hat geantwortet. Entweder bist du offline oder dieses Netz sperrt externe DNS-Server (manche Hotel-, Schul- und Firmennetze tun das). Mit eingeschaltetem Schnell-DNS könnten Apps keine Adressen auflösen, deshalb wurde es nicht gestartet.';

  @override
  String get stabilizerDnsAllSlowTitle => 'Kein DNS-Server liegt unter 50 ms';

  @override
  String stabilizerDnsAllSlowBody(String label, String ms) {
    return 'Am schnellsten ist $label mit $ms ms. Die Verzögerung kommt also von der Verbindung selbst, nicht vom DNS: schwaches WLAN-Signal, eine ausgelastete Leitung oder die Auslandsanbindung deines Anbieters. Das kann Schnell-DNS nicht beheben. Näher an den Router gehen, auf 5 GHz oder Kabel wechseln oder Downloads pausieren, die die Leitung füllen, hilft mehr.';
  }

  @override
  String stabilizerDnsAllSlowSystemFasterBody(String system, String best) {
    return 'Der schnellste öffentliche DNS-Server braucht $best ms, das eigene DNS deines Netzes aber nur $system ms. Mit Schnell-DNS würde die Namensauflösung langsamer; lass es aus.';
  }

  @override
  String get stabilizerDnsSystemFasterTitle =>
      'Das DNS deines Netzes ist schon schnell';

  @override
  String stabilizerDnsSystemFasterBody(String system, String best) {
    return 'Das eigene DNS deines Netzes antwortet in $system ms, das schnellste öffentliche in $best ms. Hier beschleunigt Schnell-DNS die Namensauflösung nicht; für DNS musst du es nicht einschalten. Zum Live-Beobachten des Pings kannst du es trotzdem nutzen.';
  }

  @override
  String get stabilizerRemeasureDns => 'Erneut messen';

  @override
  String get stabilizerMeasuringDns => 'DNS-Server werden gemessen …';

  @override
  String get stabilizerSystemDnsLabel => 'DNS deines Netzes';

  @override
  String get stabilizerSystemDnsHint =>
      'Zum Vergleich; wird genutzt, solange Schnell-DNS aus ist';

  @override
  String get stabilizerAutoDnsHint =>
      'Automatisch: wählt den schnellsten Server und wechselt, wenn ein deutlich schnellerer auftaucht.';

  @override
  String get privacyStunTitle => 'Anrufqualitätstest (STUN)';

  @override
  String get privacyStunBody =>
      'Wenn du den Anrufqualitätstest startest, sendet die App ein paar kleine STUN-Pakete an stun.l.google.com und stun1.l.google.com. Diese Server sehen nur deine öffentliche IP-Adresse und deinen Port – dieselbe Prüfung, die Anruf-Apps machen. Der Test läuft nur, wenn du ihn startest.';

  @override
  String get failureVpnPermissionDenied =>
      'Die VPN-Berechtigung wurde nicht erteilt. Schnell-DNS funktioniert nur damit; schalte es erneut ein und tippe auf „OK“, wenn Android fragt.';

  @override
  String get failureStabilizerStart =>
      'Schnell-DNS konnte nicht starten. Versuche es erneut; klappt es weiterhin nicht, starte das Telefon neu.';

  @override
  String get failureCallHealth =>
      'Der Anrufqualitätstest konnte nicht abgeschlossen werden. Prüfe deine Internetverbindung und versuche es erneut; manche Netze sperren die STUN-Server, die dieser Test nutzt.';

  @override
  String get speedStart => 'Start';

  @override
  String get speedIdleHint =>
      'Latenz, Download und Upload werden in etwa 20 Sekunden gemessen.';

  @override
  String get speedAllFigures => 'Alle Messwerte und ihre Bedeutung';

  @override
  String get speedFindCauseCta => 'Ursache finden und verbessern';

  @override
  String get speedTestAgain => 'Erneut messen';

  @override
  String get speedRibbonTitle => 'Tempo während des Tests';

  @override
  String speedRibbonPeak(String mbps) {
    return 'Spitze $mbps Mbps';
  }

  @override
  String speedRibbonSemantics(String mbps) {
    return 'Geschwindigkeitskurve des Tests, Spitze $mbps Mbps';
  }

  @override
  String get speedFailOfflineTitle => 'Internet nicht erreichbar';

  @override
  String get speedFailOfflineBody =>
      'Der Messserver hat nicht geantwortet. Prüfe deine Verbindung und versuche es erneut. Es wurde nichts gespeichert.';

  @override
  String get speedFailBusyTitle => 'Der Messserver ist gerade ausgelastet';

  @override
  String get speedFailBusyBody =>
      'Dein Internet funktioniert, aber der Server hat den Test nicht angenommen. Versuche es in ein paar Minuten erneut.';

  @override
  String get deleteEntryTooltip => 'Dieses Ergebnis löschen';

  @override
  String get activityFitTitle => 'Wofür reicht das?';

  @override
  String get activityFitNote =>
      'Gilt für ein Gerät zur gleichen Zeit; andere im Haushalt teilen sich die Leitung.';

  @override
  String get activityFitGood => 'Reicht';

  @override
  String get activityFitLimited => 'Grenzwertig';

  @override
  String get activityFitPoor => 'Zu wenig';

  @override
  String get activityVideo4k => 'Filme und Serien in 4K';

  @override
  String get activityVideoCall => 'Videoanrufe';

  @override
  String get activityGaming => 'Onlinespiele';

  @override
  String get activityLargeFiles => 'Große Downloads';

  @override
  String get fitLimitDownload => 'Download ist zu langsam';

  @override
  String get fitLimitUpload => 'Upload ist zu langsam';

  @override
  String get fitLimitLatency =>
      'Antworten verzögern sich, wenn die Leitung ausgelastet ist';

  @override
  String get fitLimitStability => 'Die Verbindung schwankt';

  @override
  String get categoryInternet => 'Internet';

  @override
  String get primaryCauseNoInternetTitle => 'Kein Internet';

  @override
  String get primaryCauseNoInternetDesc =>
      'Das Telefon ist mit dem Router verbunden, aber dahinter antwortet nichts. Das Problem liegt am Router oder an der Leitung des Anbieters.';

  @override
  String get statusTitleNoInternet => 'Es kommt kein Internet an';

  @override
  String get statusCauseNoInternet =>
      'Du bist mit dem Router verbunden, aber er erreicht das Internet nicht.';

  @override
  String get fixGuideTitleNoInternet => 'Internet wiederherstellen';

  @override
  String get sdNoInternetWhatIs =>
      'Das Telefon ist im WLAN, aber keine Adresse hinter dem Router hat geantwortet.';

  @override
  String get sdNoInternetWhyItMatters =>
      'Solange das fehlt, bringt keine andere Einstellung etwas.';

  @override
  String get sdNoInternetHowToFix1 =>
      'Router vom Strom trennen, 30 Sekunden warten, wieder einstecken. Es dauert 2–3 Minuten, bis er bereit ist.';

  @override
  String get sdNoInternetHowToFix2 =>
      'Im Hotel, Café oder Wohnheim den Browser öffnen: Eventuell erscheint zuerst eine Anmeldeseite.';

  @override
  String get sdNoInternetHowToFix3 =>
      'Mit einem anderen Gerät testen. Klappt es dort, WLAN an diesem Telefon aus- und einschalten.';

  @override
  String get sdNoInternetHowToFix4 =>
      'Bleibt die Internet-Leuchte (oder DSL/PON) am Router aus, ist die Leitung gestört: Anbieter anrufen.';

  @override
  String sdMetricDnsCurrent(int latency, String name, int best) {
    return 'Genutztes DNS $latency ms · schnellstes $name $best ms';
  }

  @override
  String get oneTapTitle => 'Messen und verbessern';

  @override
  String get oneTapStepMeasure =>
      'Misst Signal, Tempo und DNS (etwa 30 Sekunden)';

  @override
  String get oneTapStepCause => 'Nennt die Ursache, mit Beleg';

  @override
  String get oneTapStepFix =>
      'Sagt dir, was am Telefon möglich ist, und erledigt es mit einem Tipp';

  @override
  String get oneTapPreparing => 'Es wird geprüft, was möglich ist…';

  @override
  String get oneTapPlanTitle => 'Das macht Torcav';

  @override
  String get oneTapDoneTitle => 'Erledigt';

  @override
  String get oneTapApply => 'Anwenden';

  @override
  String get oneTapApplying => 'Wird angewendet…';

  @override
  String get oneTapUndo => 'Rückgängig';

  @override
  String get oneTapScopeNote =>
      'Nur dieses Telefon wird geändert, dein Router nicht. Android fragt eventuell nach Berechtigungen. Alles lässt sich rückgängig machen.';

  @override
  String get oneTapItemFailed =>
      'Konnte nicht eingeschaltet werden. Falls du die Berechtigung abgelehnt hast, versuche es erneut.';

  @override
  String get oneTapNothingToDo =>
      'Deine Verbindung ist in Ordnung, am Telefon bleibt nichts zu tun.';

  @override
  String get oneTapDnsTitle => 'Zu einem schnelleren DNS wechseln';

  @override
  String oneTapDnsBody(int after, int before) {
    return 'Webadressen werden in $after ms statt $before ms gefunden, Seiten laden früher an. Dafür läuft ein lokales VPN auf dem Telefon; nur DNS-Anfragen gehen hindurch.';
  }

  @override
  String get oneTapProbeTitle => 'Zweimal täglich das Tempo messen';

  @override
  String get oneTapWatchTitle =>
      'Die Verbindung bei geschlossener App überwachen';

  @override
  String get oneTapYourStep => 'Dein Schritt';

  @override
  String get oneTapShowSteps => 'Schritte anzeigen';

  @override
  String get playTitle => 'Spiele und Anrufe';

  @override
  String get playIntro =>
      'Wähle deine App und starte. Torcav prüft deine Verbindung, hält das WLAN wach und pausiert auf Wunsch andere Apps.';

  @override
  String get playPickApp => 'App wählen';

  @override
  String get playGames => 'Spiele';

  @override
  String get playTalk => 'Anrufe und Nachrichten';

  @override
  String get playOther => 'Andere Apps';

  @override
  String get playPauseTitle => 'Andere Apps pausieren';

  @override
  String get playPauseBody =>
      'Sie bleiben offline, bis du beendest. Telefon, SMS und gängige Messenger (WhatsApp, Telegram, Signal und Ähnliche) bleiben online.';

  @override
  String get playOtherVpn =>
      'Ein anderes VPN ist aktiv. Damit es weiterläuft, werden andere Apps nicht pausiert.';

  @override
  String get playKeepOpen => 'Auswählen, was online bleibt';

  @override
  String get playKeepOpenHint =>
      'Telefon, SMS, gängige Messenger und die gestartete App bleiben online. Anrufe in Apps wie Instagram oder Snapchat und manche Notfall-Apps werden pausiert; füge sie hier hinzu, wenn du sie brauchst.';

  @override
  String get playStart => 'Starten';

  @override
  String get playChecking => 'Verbindung wird geprüft, etwa 10 Sekunden';

  @override
  String playRunningFor(String app) {
    return 'Aktiv für $app';
  }

  @override
  String playPausedCount(String n) {
    return '$n Apps pausiert';
  }

  @override
  String get playNothingPaused => 'Keine App ist pausiert';

  @override
  String get playRadioAwake => 'WLAN wird wach gehalten';

  @override
  String get playRadioNeedsWindow =>
      'Das kleine Ping-Fenster muss sichtbar bleiben, damit das WLAN wach bleibt';

  @override
  String get playNoWindow =>
      'Dieses Telefon kann kein schwebendes Fenster zeigen. Das WLAN kann beim Spielen Strom sparen.';

  @override
  String get playFinish => 'Beenden';

  @override
  String get playWifiUnsteadyTitle => 'Dein WLAN schwankt gerade';

  @override
  String get playWifiUnsteadyBody =>
      'Schon dein Router antwortet spät. Am meisten hilft es, näher heranzugehen.';

  @override
  String get playMoveTo5Ghz =>
      'Du bist im 2,4-GHz-Netz. Wechsle zu 5 GHz, falls dein Router es anbietet.';

  @override
  String get playLineUnsteadyTitle => 'Deine Leitung schwankt gerade';

  @override
  String get playLineUnsteadyBody =>
      'Dein Router antwortet schnell, die Verzögerung beginnt danach. Stoppe große Downloads oder Uploads im Haushalt.';

  @override
  String get playMobileUnsteadyTitle => 'Deine Mobilverbindung schwankt gerade';

  @override
  String get playMobileUnsteadyBody =>
      'Geh dorthin, wo das Signal stärker ist, oder nutze WLAN.';

  @override
  String get playOfflineTitle => 'Das Internet ist nicht erreichbar';

  @override
  String get playOfflineBody =>
      'Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get playMobileBetter =>
      'Deine mobilen Daten wurden gleichzeitig gemessen und waren stabiler. Ohne WLAN nutzt deine App mobile Daten.';

  @override
  String get playOpenPanel => 'Verbindungseinstellungen';

  @override
  String get playStartAnyway => 'Trotzdem starten';

  @override
  String playRadioGain(String before, String after) {
    return 'Mit wachem WLAN sanken späte Antworten des Routers von $before ms auf $after ms.';
  }

  @override
  String get playRadioNoGain =>
      'Bei der letzten Messung machte das Wachhalten des WLANs keinen klaren Unterschied.';

  @override
  String get playStartFailed =>
      'Die Sitzung konnte nicht starten. Versuche es erneut.';

  @override
  String get playConsentDesc =>
      'Dafür wird ein lokales VPN auf deinem Telefon geöffnet; Android fragt dich um Erlaubnis. Nur die pausierten Apps gelangen hinein, ihre Verbindungen werden dort abgelehnt.';

  @override
  String get playConsentPrivate =>
      'Dein Spiel, die offen gelassenen Apps, Telefonate und SMS gelangen nicht ins VPN. Kein Datenverkehr wird gelesen oder an einen Server gesendet.';

  @override
  String get playConsentEffect =>
      'Downloads und Backups pausierter Apps stoppen, Benachrichtigungen können später kommen.';

  @override
  String get playConsentEnd =>
      'Beim Beenden verbinden sie sich wieder. Vergisst du es, endet die Sitzung von selbst, wenn der Bildschirm 10 Minuten aus war.';

  @override
  String get playConsentAction => 'Weiter';

  @override
  String get playLastTitle => 'Letzte Sitzung';

  @override
  String playLastLength(String app, String minutes) {
    return '$app · $minutes Min.';
  }

  @override
  String playLastPing(String ms) {
    return 'Meist $ms ms';
  }

  @override
  String playLastSpikes(String n) {
    return '$n Ausschläge';
  }

  @override
  String get playReviewCalm => 'Deine Verbindung war ruhig.';

  @override
  String get playReviewWifi =>
      'Die meisten Ausschläge kamen vom WLAN. Geh näher zum Router oder wechsle zu 5 GHz.';

  @override
  String get playReviewLine =>
      'Dein WLAN war gut, die Ausschläge begannen hinter dem Router. Meist laden andere Geräte im Haushalt. Hält es an, frag deinen Anbieter.';

  @override
  String get playReviewMobile =>
      'Die Ausschläge kamen von der Mobilverbindung. Versuche es bei besserem Signal oder im WLAN.';

  @override
  String get playReviewMixed =>
      'Die Ausschläge hatten keine einzelne Ursache. Versuche es nächstes Mal nah am Router.';

  @override
  String get playLimitsTitle => 'Was es kann und was nicht';

  @override
  String get playCanRadio =>
      'Verhindert, dass das WLAN zwischen Paketen Strom spart.';

  @override
  String get playCanPause =>
      'Verhindert, dass Backups und Updates auf diesem Telefon die Leitung füllen.';

  @override
  String get playCanTell =>
      'Sagt dir, ob ein Ausschlag vom WLAN oder von der Leitung kam.';

  @override
  String get playCannotDistance =>
      'Es kann die Entfernung zum Spielserver nicht verkürzen; dein niedrigster Ping bleibt gleich.';

  @override
  String get playCannotOthers =>
      'Es kann andere Geräte im Haushalt nicht daran hindern, die Leitung zu nutzen.';

  @override
  String get playDnsSection => 'Schneller DNS und Live-Ansicht';

  @override
  String get playHudSteady => 'Stabil';

  @override
  String get playHudWifi => 'WLAN-Verzögerung';

  @override
  String get playHudLine => 'Leitungsverzögerung';

  @override
  String get playHudMobile => 'Mobilverzögerung';

  @override
  String get playHudUnknown => 'Verzögerung';

  @override
  String playHudBack(String app) {
    return 'Zurück zu $app';
  }

  @override
  String playNotifPaused(String n) {
    return '$n Apps sind offline, bis du beendest';
  }

  @override
  String get playEndedTitle => 'Sitzung beendet';

  @override
  String get playEndedBody =>
      'Sie war noch aktiv, Torcav hat sie beendet. Alle Apps sind wieder online.';

  @override
  String get playChannelName => 'Spiel- und Anrufsitzung';

  @override
  String get playChannelDesc => 'Wird während einer Sitzung angezeigt.';

  @override
  String get privacyPlayTitle => 'Spiel- und Anrufsitzung';

  @override
  String get privacyPlayBody =>
      'Die Liste installierter Apps wird nur auf deinem Telefon gelesen, damit du eine App wählen kannst und um festzulegen, welche pausiert werden. Sie wird nirgendwohin gesendet. Das Pausieren ist ein lokales VPN, in das nur die pausierten Apps gelangen; ihr Datenverkehr wird weder gelesen noch gespeichert, nur abgelehnt. Während einer Sitzung wird dein Router einmal pro Sekunde angepingt und eine kleine cloudflare.com-Anfrage an einen öffentlichen DNS-Server gesendet. Vor dem Start wird dieselbe Anfrage auch etwa 20 Mal über mobile Daten gestellt.';

  @override
  String get playPhoneBusyTitle => 'Dieses Telefon nutzt gerade viel Internet';

  @override
  String get playPhoneBusyBody =>
      'Eine App lädt im Hintergrund herunter oder hoch. Andere Apps zu pausieren macht die Leitung frei.';

  @override
  String get statusTitleNotMeasured => 'Noch nicht gemessen';

  @override
  String get statusCauseNotMeasured =>
      'Du bist verbunden, aber ich habe dein Tempo noch nicht gemessen. Danach kann ich sagen, ob es gut ist.';

  @override
  String get statusCauseHealthyNoSignal =>
      'Deine Verbindung sieht gerade gut aus.';

  @override
  String get ruleSameNameTitle => 'Gleicher Name, anderes Gerät';

  @override
  String get ruleSameNameDesc =>
      'Ein weiterer Zugangspunkt nutzt den Netznamen auf anderer Hardware. So sieht ein Repeater oder zweiter Router aus; auch eine Nachahmung.';

  @override
  String get ruleSameNameRec =>
      'Wenn du keinen Repeater oder zweiten Router hast, prüfe vor der Passworteingabe, mit welchem du verbunden bist.';

  @override
  String get rule_wifi_wpa3_transition_title => 'WPA2/WPA3-Mischbetrieb';

  @override
  String get rule_wifi_wpa3_transition_desc =>
      'Das Netz bietet WPA3 und akzeptiert weiter WPA2; ein Gerät lässt sich auf die ältere Methode lenken.';

  @override
  String get rule_wifi_wpa3_transition_rec =>
      'Wenn alle Geräte WPA3 können, stelle den Router auf reines WPA3.';

  @override
  String get securityNotCheckedTitle => 'Noch nicht geprüft';

  @override
  String get securityNotCheckedBody =>
      'Ich habe dein Netz in keinem Scan gefunden. Mit WLAN-Verbindung, Standortberechtigung und Standortdienst kann ich es prüfen.';

  @override
  String get auditConnectedNotTested =>
      'Dein verbundenes Netz wurde nicht getestet: in keinem Scan gefunden. WLAN, Standortberechtigung und Standortdienst müssen an sein.';

  @override
  String get auditPartialClear =>
      'Die anderen Tests fanden nichts, dein Netz selbst wurde aber nicht getestet.';

  @override
  String get dnsUndetermined => 'Nicht feststellbar';

  @override
  String get dnsProtocolPrivate => 'Verschlüsselt (Android Privates DNS)';

  @override
  String get dnsProtocolPlain => 'Unverschlüsselt';

  @override
  String get dnssecValidating => 'Prüft';

  @override
  String get dnssecNotValidating => 'Prüft nicht';

  @override
  String get dnsOwnerNetwork => 'Von Netz oder Anbieter';

  @override
  String dnsOwnerPublic(String name) {
    return 'Öffentliches DNS ($name)';
  }

  @override
  String get dnsInfoResolverTitle => 'DNS-Resolver';

  @override
  String get dnsInfoResolverDesc =>
      'Der Server, der deine Anfragen beantwortet, erkannt an seiner von außen sichtbaren Adresse. Dies ist kein VPN-Leak-Test.';

  @override
  String get primaryCauseMobileSlowTitle => 'Langsame Mobilverbindung';

  @override
  String get primaryCauseMobileSlowDesc =>
      'Gemessen über Mobilfunk; das sagt nichts über Router oder Heimanschluss.';

  @override
  String get statusTitleMobileSlow => 'Deine Mobilverbindung ist langsam';

  @override
  String get statusCauseMobileSlow =>
      'Über Mobilfunk gemessen, und das Tempo ist niedrig.';

  @override
  String get fixGuideTitleMobileSlow => 'Was du mobil versuchen kannst';

  @override
  String get categoryMobile => 'Mobilfunk';

  @override
  String get sdMobileSlowWhatIs =>
      'Das Tempo deines Handys über Mobilfunk ist gerade niedrig.';

  @override
  String get sdMobileSlowWhyItMatters =>
      'Mobiles Tempo schwankt stark je nach Ort, Uhrzeit und Auslastung der Zelle.';

  @override
  String get sdMobileSlowHowToFix1 =>
      'Miss noch einmal am Fenster oder draußen.';

  @override
  String get sdMobileSlowHowToFix2 =>
      'Flugmodus ein- und ausschalten, damit sich das Handy neu verbindet.';

  @override
  String get sdMobileSlowHowToFix3 =>
      'Prüfe in den Mobilfunkeinstellungen, ob 4G/5G erlaubt ist.';

  @override
  String get sdMobileSlowHowToFix4 =>
      'Bleibt es zu verschiedenen Zeiten langsam, wende dich an den Anbieter.';

  @override
  String get fixResultNotMeasured => 'Nicht erneut messbar';

  @override
  String get fixResultNotMeasuredBody =>
      'Diesmal ließ sich das Problem nicht messen, daher kann ich nicht sagen, ob es behoben ist. Versuche es im selben Netz erneut.';

  @override
  String get currentChannelBannerNoGain =>
      'Ein Kanalwechsel bringt keinen deutlichen Unterschied';

  @override
  String get metricNewNetworks => 'Neue Netze';

  @override
  String a11yNewNetworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue WLANs in der Nähe',
      one: '1 neues WLAN in der Nähe',
      zero: 'kein neues WLAN in der Nähe',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceTitleFew => 'Torcav — Internet-Tempomessungen';

  @override
  String get ispEvidenceDisclaimerFew =>
      'Hinweis: Gemessen auf diesem Handy mit Torcav über das Heim-WLAN. So wenige Messungen belegen kein Problem; nötig sind weitere an verschiedenen Tagen und zu verschiedenen Zeiten.';

  @override
  String get uploadNotMeasuredTitle => 'Upload nicht messbar';

  @override
  String get uploadNotMeasuredBody =>
      'Der Upload-Schritt ergab nichts; das heißt nicht, dass dein Upload null ist. Miss noch einmal.';

  @override
  String get latencyHighBodyMobile =>
      'Spürbare Verzögerung. Anrufe und Spiele können träge wirken. Versuche es an einem Ort mit besserem Empfang.';

  @override
  String get jitterUnstableBodyMobile =>
      'Starke Schwankung; Anrufe können abbrechen. Mobil kann schwacher Empfang oder eine volle Zelle schuld sein.';

  @override
  String get downloadSlowBodyMobile =>
      'Sehr eingeschränkt. Mobiles Tempo hängt von Ort und Zeit ab; miss woanders erneut.';

  @override
  String get loadedLatencyPoorBodyMobile =>
      'Bei ausgelasteter Verbindung steigt die Verzögerung stark; Anrufe können bei großen Downloads stocken.';

  @override
  String get failureCallHealthNoReply =>
      'Der Testserver hat nicht geantwortet, daher ließ sich die Anrufqualität nicht messen. Prüfe deine Verbindung; manche Netze blockieren den UDP-Verkehr dieses Tests.';

  @override
  String get callHealthNatUndetermined => 'Nicht bestimmbar';

  @override
  String get trustLevelUnchecked => 'Ungeprüft';

  @override
  String get trustHeadlineRouterClean =>
      'Dein Router. Kein riskanter Dienst auf den geprüften Ports.';

  @override
  String get trustHeadlineRouterUnchecked =>
      'Dein Router. Seine Ports wurden noch nicht geprüft.';

  @override
  String get trustHeadlineNoRiskyPorts =>
      'Kein riskanter Dienst auf den geprüften Ports.';

  @override
  String get trustHeadlinePortsUnchecked =>
      'Die Ports dieses Geräts wurden noch nicht geprüft. Öffne die Karte für einen Portscan.';

  @override
  String get trustHeadlineUnfamiliar =>
      'Dieses Gerät wirkt unbekannt; prüfe, ob es deins ist.';

  @override
  String get trustHeadlineMultipleIssues =>
      'Auf diesem Gerät zeigen sich mehrere Probleme.';

  @override
  String get trustHeadlineSomeWeakSignals =>
      'Ein paar Punkte zum Ansehen; nicht dringend.';

  @override
  String trustReasonExposure(String score) {
    return 'Expositionswert $score/100: mehrere Schwachstellen auf diesem Gerät.';
  }

  @override
  String get trustReasonUnfamiliar =>
      'Hersteller oder Name passt nicht zu deinen anderen Geräten.';

  @override
  String get trustReasonUnfamiliarFix =>
      'Kennst du es nicht, ändere das WLAN-Passwort und prüfe die Router-Verwaltung.';

  @override
  String get healthHeadlinePartial =>
      'Das Gemessene sieht gut aus; einiges wurde noch nicht gemessen.';

  @override
  String get healthActionMeasureRest =>
      'Führe Tempotest und Gerätescan aus, dann ist der Bericht vollständig.';

  @override
  String get healthDialNotMeasured => 'nicht gemessen';

  @override
  String healthOverallIncomplete(int count) {
    return '$count/4 Bereiche gemessen';
  }

  @override
  String get failureScanNeedsLocalNetwork =>
      'Die Gerätesuche funktioniert nur im WLAN oder Kabelnetz. Über mobile Daten wird das Netz des Anbieters nicht durchsucht.';

  @override
  String a11yTopologyGraph(int devices, int networks) {
    String _temp0 = intl.Intl.pluralLogic(
      devices,
      locale: localeName,
      other: '$devices Geräte',
      one: '1 Gerät',
      zero: 'keine Geräte',
    );
    String _temp1 = intl.Intl.pluralLogic(
      networks,
      locale: localeName,
      other: '$networks WLANs in der Nähe',
      one: '1 WLAN in der Nähe',
      zero: 'keine WLANs in der Nähe',
    );
    return 'Netzwerkkarte: $_temp0, $_temp1. Die Geräteliste enthält dieselben Angaben als Text.';
  }

  @override
  String get reportShared => 'Bericht geteilt';

  @override
  String get reportDisclaimerTitle => 'Rechtlicher Hinweis';

  @override
  String get reportDisclaimerBody =>
      'Dieser Bericht enthält Beobachtungen aus Netzen, für die der Nutzer berechtigt ist. Zeigt er Angaben zu Geräten anderer Personen, prüfen Sie vor dem Weitergeben Ihre Einwilligungspflichten (DSGVO/KVKK).';

  @override
  String get onboardingLocationBlocked =>
      'Android zeigt den Berechtigungsdialog nicht mehr an. Du kannst den Standort in den Einstellungen von Torcav erlauben.';

  @override
  String eventsRetentionInfo(int days) {
    return 'Ereignisse werden $days Tage aufbewahrt. Zum Verwerfen nach links wischen.';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get scanSourceAndroid => 'Android-WLAN-Scan';

  @override
  String get scanProfileFast => 'Schnell';

  @override
  String get scanProfileBalanced => 'Ausgewogen';

  @override
  String get scanProfileThorough => 'Gründlich';

  @override
  String get evidenceDeepScan =>
      'Ein von dir gestarteter Tiefenscan (aktive Abfrage) ist aktiv.';

  @override
  String evidenceWep(String bssid) {
    return 'Der Zugangspunkt $bssid meldet WEP-Verschlüsselung.';
  }

  @override
  String get evidenceLegacyWpa =>
      'Der Zugangspunkt meldet altes WPA statt WPA2/WPA3.';

  @override
  String get evidenceSaePsk =>
      'Der Zugangspunkt meldet sowohl SAE (WPA3) als auch PSK (WPA2).';

  @override
  String get evidenceHiddenSsid =>
      'Das Netzwerk sendet, ohne seinen Namen zu zeigen.';

  @override
  String evidenceWeakRssi(String dbm) {
    return 'Gemessenes Signal: $dbm dBm, deutlich unter dem empfohlenen Bereich.';
  }

  @override
  String evidenceWps(String bssid) {
    return 'Der Zugangspunkt $bssid meldet WPS-Unterstützung.';
  }

  @override
  String get evidenceNoPmf =>
      'Der Scan hat für dieses WPA2/WPA3-Netz keinen Schutz der Verwaltungsframes (PMF) gemeldet.';

  @override
  String evidenceLureName(String ssid) {
    return 'Der Name „$ssid“ ähnelt einem Muster, das oft zum Nachahmen öffentlicher Hotspots dient.';
  }

  @override
  String evidenceCrowdedChannel(int count, int channel) {
    return '$count Netzwerke in der Nähe auf Kanal $channel gesehen.';
  }

  @override
  String get evidenceNo5ghz =>
      'In diesem Scan wurde kein 5-GHz-Zugangspunkt mit demselben Namen gesehen.';

  @override
  String evidenceBaselineChanged(String items, String bssid) {
    return 'Seit deiner Freigabe geändert: $items. Zugangspunkt: $bssid.';
  }

  @override
  String get evidenceDriftSecurity => 'Verschlüsselung';

  @override
  String evidenceVulnerableHardware(String prefix) {
    return 'Hardware mit Präfix $prefix passt zu einer Modellgruppe mit bekannten Schwachstellen.';
  }

  @override
  String evidenceNxdomain(String ips) {
    return 'Eine nicht existierende Domain wurde zu $ips aufgelöst. Das kann Werbeumleitung des Anbieters oder eine Anmeldeseite sein.';
  }

  @override
  String evidenceDnsNoAnswer(String domain) {
    return 'Für $domain kam keine Adresse zurück. Das Netz blockiert es, oder DNS ist gestört.';
  }

  @override
  String evidenceCaptivePortal(String code) {
    return 'Die Verbindungsprüfung lieferte HTTP $code statt 204: Eine Anmeldeseite leitet den Verkehr um.';
  }

  @override
  String evidenceGatewayChanged(String before, String now) {
    return 'Das Gateway hat sich geändert: beim Vertrauen $before, jetzt $now. Router getauscht, anderes Netz oder ein fremder DHCP-Server.';
  }

  @override
  String get evidenceDnsUnreachable =>
      'DNS hat während des Scans nicht geantwortet.';

  @override
  String evidenceArp(String ip, String count) {
    return 'Das Gateway $ip teilt seine Hersteller-Kennung mit $count Adressen. Möglicherweise ARP-Poisoning.';
  }

  @override
  String evidenceService(String service, String port) {
    return 'Der Dienst $service lauscht auf Port $port.';
  }

  @override
  String evidenceTwin(String confidence, String peer) {
    return 'Sicherheit $confidence %. Verglichen mit Zugangspunkt $peer.';
  }

  @override
  String evidenceTwinSignals(String list) {
    return 'Hinweise: $list';
  }

  @override
  String evidenceTwinMitigations(String list) {
    return 'Entlastend: $list';
  }

  @override
  String get signalTierExcellent => 'Ausgezeichnet';

  @override
  String get signalTierGood => 'Gut';

  @override
  String get signalTierFair => 'Mittel';

  @override
  String get signalTierWeak => 'Schwach';

  @override
  String get signalTierPoor => 'Sehr schwach';

  @override
  String get statusTitleSpeedLow => 'Dein Tempo ist niedrig';

  @override
  String get statusCauseSpeedLow =>
      'Die letzte Messung war langsam, aber den Grund konnte ich nicht erkennen. Eine neue Messung hilft vielleicht.';

  @override
  String statusCauseIspSlowPlan(int pct) {
    return 'Dein WLAN zu Hause ist in Ordnung. Vom Anbieter kommen nur $pct % deines Tarifs an.';
  }

  @override
  String get statusCauseNotMeasuredStrong =>
      'Das WLAN ist hier stark. Ohne die Leitung zu prüfen, kann ich nicht sagen, ob alles gut ist.';

  @override
  String get statusMeasureCta => 'Messen, 20 Sekunden';

  @override
  String statusCauseHealthyPlan(int pct) {
    return '$pct % deines Tarifs kommen an. Du musst nichts tun.';
  }

  @override
  String get statusCauseHealthyPlanFull =>
      'Dein voller Tarif kommt an. Du musst nichts tun.';

  @override
  String statusCauseHealthyMeasured(String mbps) {
    return 'Bei der letzten Messung kamen $mbps Mbps an. Du musst nichts tun.';
  }

  @override
  String get statusLoading => 'Ich sehe mir deine Verbindung an';

  @override
  String get statusStopCta => 'Abbrechen';

  @override
  String get statusRunWifi => 'Ich frage deinen Router';

  @override
  String get statusRunWifiBody => 'Zuerst das WLAN.';

  @override
  String get statusRunLine => 'Ich prüfe deine Leitung';

  @override
  String get statusRunLineBody => 'Jetzt messe ich deinen Weg ins Internet.';

  @override
  String get statusRunDownloadBody =>
      'Jetzt messe ich, wie schnell deine Leitung ist.';

  @override
  String get statusRunUploadBody => 'Ich messe, wie schnell du senden kannst.';

  @override
  String get statusRunLast => 'Ein letzter Blick';

  @override
  String get statusRunLastBody =>
      'Ich teste die Adressabfragen, dann sage ich dir das Ergebnis.';

  @override
  String get legSolid => 'In Ordnung';

  @override
  String get legSlow => 'Langsam';

  @override
  String get legCut => 'Unterbrochen';

  @override
  String get legNotChecked => 'Nicht geprüft';

  @override
  String get legHidden => 'Nicht erkennbar';

  @override
  String get legCrowded => 'Überfüllt';

  @override
  String get legNotConnected => 'Nicht verbunden';

  @override
  String get legHomeWifi => 'WLAN zu Hause';

  @override
  String get legMobileSignal => 'Mobilfunksignal';

  @override
  String get legProviderLine => 'Anbieterleitung';

  @override
  String get legLooking => 'Ich prüfe';

  @override
  String get legNext => 'Als Nächstes';

  @override
  String get legMeasuring => 'Ich messe';

  @override
  String get pathPhone => 'Handy';

  @override
  String get pathTower => 'Funkmast';

  @override
  String get pathInternet => 'Internet';

  @override
  String pathSemantics(String wifi, String line) {
    return 'Handy zum Netz: $wifi. Leitung ins Internet: $line.';
  }

  @override
  String get rawRouterAnswer => 'Router-Antwort';

  @override
  String get rawSignal => 'Signal';

  @override
  String get rawLinkSpeed => 'Verbindungsrate';

  @override
  String get rawPing => 'Ping';

  @override
  String get rawDnsAnswer => 'DNS-Antwort';

  @override
  String get rawMobileNetwork => 'Netz';

  @override
  String get statusRowWifiSignal => 'WLAN-Signal';

  @override
  String get statusRowNoIssue => 'Keine Probleme';

  @override
  String get statusRowSecure => 'Dein Netz ist verschlüsselt.';

  @override
  String get statusRowSpeedNotMeasured =>
      'Diese Verbindung habe ich noch nicht gemessen.';

  @override
  String get statusRowPreviousResult => 'Vorherige Messung';

  @override
  String statusRowSpeedVsPlan(String plan, String when) {
    return 'Dein Tarif: $plan Mbps · $when';
  }

  @override
  String get solveTitle => 'Was ist los?';

  @override
  String get solveSlowTitle => 'Das Internet ist langsam';

  @override
  String get solveSlowBody =>
      'Ich messe und sage dir, ob es am WLAN oder an der Leitung liegt. 20 Sekunden.';

  @override
  String get solveRoomTitle => 'Ein Zimmer hat keinen Empfang';

  @override
  String get solveRoomBody => 'Geh herum, ich zeichne das Signal als Karte';

  @override
  String get solveLagTitle => 'Spiele oder Anrufe ruckeln';

  @override
  String get solveLagBody =>
      'Ich kann die anderen Apps auf diesem Handy anhalten';

  @override
  String get solveStrangerTitle => 'Ist ein Fremder in meinem WLAN?';

  @override
  String get solveStrangerBody =>
      'Ich liste die Geräte auf und trenne die unbekannten ab';

  @override
  String get solveProviderTitle => 'Ich rufe meinen Anbieter an';

  @override
  String get solveProviderBody =>
      'Ich mache aus deinen Messungen einen Bericht zum Senden';

  @override
  String get solveGuestTitle => 'Einem Gast WLAN geben';

  @override
  String get solveGuestBody => 'Ich erstelle einen Code zum Scannen';

  @override
  String get solveToolsTitle => 'Messwerkzeuge';

  @override
  String get solveSignalGraphNeedsWifi =>
      'Verbinde dich zuerst mit einem WLAN, um den Signalverlauf zu sehen.';

  @override
  String get toolSpeedHistory => 'Speedtest und Verlauf';

  @override
  String get toolRawData => 'Rohdaten';

  @override
  String get toolChannels => 'Kanäle';

  @override
  String get toolSignalGraph => 'Signalverlauf';

  @override
  String get toolDnsTest => 'DNS-Test';

  @override
  String get toolNetworkMap => 'Netzwerkkarte';

  @override
  String devicesUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte erkenne ich nicht',
      one: '1 Gerät erkenne ich nicht',
    );
    return '$_temp0';
  }

  @override
  String devicesScannedOn(String ssid, String ago) {
    return '$ssid, gescannt: $ago';
  }

  @override
  String devicesScannedAgo(String ago) {
    return 'Gescannt: $ago';
  }

  @override
  String get devicesStillLooking => 'Ich suche noch, die Liste kann wachsen.';

  @override
  String get devicesLooking => 'Ich suche Geräte';

  @override
  String get devicesCouldNotLook => 'Ich konnte nicht nach Geräten suchen';

  @override
  String get devicesRescan => 'Erneut scannen';

  @override
  String get devicesKnownTitle => 'Bekannte Geräte';

  @override
  String get devicesStrangerAdvice =>
      'Wenn du eines gar nicht zuordnen kannst, ändere dein WLAN-Passwort im Router. Wer es nicht kennt, kommt nicht wieder rein.';

  @override
  String get deviceAskCta => 'Was ist das?';

  @override
  String deviceAskTitle(String name) {
    return 'Was ist $name?';
  }

  @override
  String get deviceAskBody => 'Wähle aus, dann frage ich nicht mehr.';

  @override
  String get deviceAskOther => 'Selbst eingeben';

  @override
  String get deviceChangeKind => 'Art ändern';

  @override
  String deviceSavedAs(String kind) {
    return 'Als $kind gespeichert';
  }

  @override
  String get deviceFindShort => 'Finden';

  @override
  String get deviceFindTitle => 'Finde heraus, welches es ist';

  @override
  String get deviceFindBody =>
      'Schalte beim verdächtigen Gerät das WLAN aus und scanne erneut. Das verschwundene ist es.';

  @override
  String get deviceFindCta => 'Ist aus, erneut scannen';

  @override
  String deviceFindGone(String ip) {
    return '$ip antwortet nicht mehr. Es war sehr wahrscheinlich das ausgeschaltete Gerät.';
  }

  @override
  String deviceFindStill(String ip) {
    return '$ip ist noch verbunden. Versuche es mit einem anderen Gerät.';
  }

  @override
  String get deviceNeedsLook => 'Es hat eine offene Tür, tippe zum Ansehen';

  @override
  String get devicePortsTitle => 'Prüfung auf offene Türen';

  @override
  String get devicePortsBody =>
      'Prüft, welche Dienste das Gerät im Netz offen lässt. Ändert nichts daran.';

  @override
  String get deviceTypeComputer => 'Computer';

  @override
  String get deviceTypePrinter => 'Drucker';

  @override
  String get deviceTypeSmartHome => 'Smart Home';

  @override
  String get guideStepsTitle => 'Versuche das';

  @override
  String guidePatternAll(int count) {
    return 'Keine der letzten $count Messungen kam an deinen Tarif heran';
  }

  @override
  String guidePatternSome(int count, int short) {
    return '$short der letzten $count Messungen lagen klar unter deinem Tarif';
  }

  @override
  String guidePatternBody(String best, String median) {
    return 'Höchstwert $best, Median $median Mbps.';
  }

  @override
  String guidePlanLine(String plan) {
    return 'Dein Tarif: $plan Mbps';
  }

  @override
  String guidePlanBarsSemantics(String values, String plan) {
    return 'Messungen von alt nach neu: $values Mbps. Tarif: $plan Mbps.';
  }

  @override
  String get onboardingTourOperationsLabel => 'Lösen';

  @override
  String get onboardingTourOperationsDesc =>
      'Wähle dein Problem, wir helfen weiter';

  @override
  String get onboardingTourDiscoveryDesc => 'Wer in deinem WLAN ist';

  @override
  String statusRowMeasured(String when) {
    return 'Gemessen: $when';
  }

  @override
  String get legWifi => 'WLAN';

  @override
  String get deviceNameless => 'Gerät ohne Namen';

  @override
  String get providerNoPlanTitle => 'Welche Geschwindigkeit bezahlst du?';

  @override
  String get providerNoPlanBody =>
      'Steht auf deiner Rechnung oder in der App deines Anbieters. Damit vergleiche ich deine Messungen.';

  @override
  String get providerNoTestsTitle => 'Ich muss erst messen';

  @override
  String get providerNoTestsBody =>
      'Miss ein paar Mal, während du im WLAN zu Hause bist. Den Bericht stelle ich zusammen.';

  @override
  String get providerUnderTitle =>
      'Du bekommst nicht die bezahlte Geschwindigkeit';

  @override
  String get providerBelowTitle => 'Du liegst etwas unter deinem Tarif';

  @override
  String get providerGoodTitle => 'Du bekommst, was du bezahlst';

  @override
  String providerAverageBody(String average, String plan) {
    return 'Deine Messungen liegen im Schnitt bei $average Mbps, dein Tarif bei $plan Mbps.';
  }

  @override
  String get providerTestsRow => 'Anzahl der Messungen';

  @override
  String providerMoreTests(int target) {
    return '$target Messungen überzeugen mehr. Miss an verschiedenen Tagen, auch abends.';
  }

  @override
  String get providerShare => 'Bericht senden';

  @override
  String get providerMeasure => 'Jetzt messen';

  @override
  String get providerMeasureAgain => 'Noch einmal messen';

  @override
  String get dataRetentionBody =>
      'Scans, Messungen und Warnungen werden danach vom Handy gelöscht.';

  @override
  String get scanTargetLabel => 'Zu scannendes Netz';

  @override
  String get dnsTestAgain => 'Erneut testen';

  @override
  String get dnsFastest => 'am schnellsten';

  @override
  String get channelStay => 'Kein Kanalwechsel nötig';

  @override
  String channelSwitch(int channel) {
    return 'Stell den Router auf Kanal $channel';
  }

  @override
  String channelSwitchWhy(int channel, String rating) {
    return 'Kanal $channel ist deutlich ruhiger ($rating/10)';
  }

  @override
  String channelQuietest(int channel) {
    return 'Ruhigster Kanal in diesem Band: $channel';
  }

  @override
  String get channelsMore => 'Alle Kanäle und Details';

  @override
  String get reportsScanSection => 'Letzter WLAN-Scan';

  @override
  String get walkStartTitle => 'Geh los';

  @override
  String get walkStartBody => 'Halt das Handy vor dich und geh langsam.';

  @override
  String get walkSweepTitle => 'Geh auch in die anderen Räume';

  @override
  String get walkWeakTitle => 'Hier ist das Signal schwach';

  @override
  String get walkWeakBody =>
      'Geh ein wenig drumherum, damit ich finde, wo es endet.';

  @override
  String get walkEnoughTitle => 'Du bist genug gelaufen';

  @override
  String get walkEnoughBody => 'Du kannst beenden oder weitergehen.';

  @override
  String get walkPausedTitle => 'Aufzeichnung pausiert';

  @override
  String get walkOtherAccessPoint =>
      'Dein Handy ist zu einem anderen Zugangspunkt gewechselt. Sobald es zurück ist, geht die Aufzeichnung weiter.';

  @override
  String get walkWaitingTitle => 'Warte auf das Signal';

  @override
  String get walkWaitingBody =>
      'Mach ein paar Schritte, die Aufzeichnung geht von selbst weiter.';

  @override
  String get walkNoSignalTitle => 'Hier gibt es fast kein Signal';

  @override
  String get walkNoSignalBody => 'Ist notiert. Geh weiter.';

  @override
  String get walkSignalHere => 'Signal hier';

  @override
  String walkRecorded(int count) {
    return '$count Punkte aufgezeichnet';
  }

  @override
  String get walkMapEmpty => 'Die Karte entsteht hier, während du gehst.';

  @override
  String get walkFinish => 'Beenden';

  @override
  String get walkDone => 'Fertig';

  @override
  String get walkLeaveTooltip => 'Rundgang verlassen';

  @override
  String get walkDiscard => 'Löschen und verlassen';

  @override
  String get walkKeepGoing => 'Weitergehen';

  @override
  String walkSpotTitle(String level) {
    return 'Signal hier: $level';
  }

  @override
  String get heatmapTutorialTitle => 'Signalkarte deiner Wohnung';

  @override
  String get heatmapNewSurveyDialogTitle => 'Neuer Rundgang';

  @override
  String get heatmapNewSurveyHint =>
      'Das Signal wird beim Gehen aufgezeichnet.';

  @override
  String get surveyComplete => 'Rundgang beendet';

  @override
  String get heatmapTutorialStep1 =>
      'Tippe auf „Rundgang starten“. Das Signal wird beim Gehen aufgezeichnet.';

  @override
  String get heatmapTutorialStep2 =>
      'Geh in jeden Raum, auch durch Flure und Ecken.';

  @override
  String get discardSurveyTooltip => 'Diesen Rundgang löschen';

  @override
  String get placementTooShort => 'Zu kurz für ein Urteil';

  @override
  String get placementTooShortDetail =>
      'Geh noch in ein paar Räume und beende dann.';

  @override
  String get mapFitTooltip => 'Ganze Karte zeigen';
}
