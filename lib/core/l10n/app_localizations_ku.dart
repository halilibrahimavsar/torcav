// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kurdish (`ku`).
class AppLocalizationsKu extends AppLocalizations {
  AppLocalizationsKu([String locale = 'ku']) : super(locale);

  @override
  String get deviceTypeRouterGateway => 'Router / dergeh';

  @override
  String get deviceTypeAccessPoint => 'Xala gihîştinê';

  @override
  String get deviceTypeDesktop => 'Sermasê';

  @override
  String get deviceTypeLaptop => 'Laptop';

  @override
  String get deviceTypeMobileDevice => 'Telefon';

  @override
  String get deviceTypeTablet => 'Tablet';

  @override
  String get deviceTypeSmartTV => 'Televîzyon';

  @override
  String get deviceTypeNASStorage => 'NAS/cîhê hilanînê';

  @override
  String get deviceTypeGameConsole => 'Konsola lîstikê';

  @override
  String get deviceTypeIPCamera => 'Kamera IP';

  @override
  String get deviceTypeSmartSpeaker => 'Deng-bêjê Aqilmend';

  @override
  String get deviceTypeServer => 'Server';

  @override
  String get deviceTypeUnknown => 'Nenas';

  @override
  String get notificationOpenAction => 'Agahdariyê veke';

  @override
  String get quickScan => 'Tarana bilez';

  @override
  String get deepScan => 'Tarana kûr';

  @override
  String get scanModesTitle => 'Modên taranê';

  @override
  String get scanModesInfo =>
      'Tarana bilez guhdariya weşanan dike. Tarana kûr bi awayekî çalak toran diceribîne.';

  @override
  String get readyToScan => 'Amade ye ji bo Taranê';

  @override
  String get noSignalsDetected => 'Sînyal nehatin tespîtkirin';

  @override
  String get compareWithPreviousScan => 'Bi tarana berê re berawird bike';

  @override
  String networksCount(int count) {
    return '$count tor';
  }

  @override
  String filteredNetworksCount(int count, int total) {
    return '$count ji $total toran';
  }

  @override
  String get securityAlertsTooltip => 'Hişyariyên ewlehiyê bibîne';

  @override
  String get livePulse => 'Pîvandin';

  @override
  String get networkLogs => 'Logên torê';

  @override
  String get ipLabel => 'IP';

  @override
  String get gatewayLabel => 'Dergeh';

  @override
  String get noSnapshotAvailable =>
      'Hêj şopandin tune. Pêşî Torên derdorê veke.';

  @override
  String get scanComparisonTitle => 'Berawirdkirina taranê';

  @override
  String get comparisonNeedsTwoScans =>
      'Berawirdkirin herî kêm 2 taranan dixwaze.\n\nJi bo dîtina guhertinan taranek din bike.';

  @override
  String get noChangesDetected =>
      'Di navbera her du taranên dawî de tu guhertin nehatin dîtin.';

  @override
  String newNetworksCountLabel(int count) {
    return 'NÛ ($count)';
  }

  @override
  String goneNetworksCountLabel(int count) {
    return 'ÇÛYÎ ($count)';
  }

  @override
  String changedNetworksCountLabel(int count) {
    return 'GUHERÎ ($count)';
  }

  @override
  String get hiddenLabel => '[Veşartî]';

  @override
  String channelLabel(int channel) {
    return 'K $channel';
  }

  @override
  String get securityLabel => 'Ewlekarî';

  @override
  String get initiatingSpectrumScan => 'Li torên derdorê dinêrim...';

  @override
  String get broadcastingProbeRequests => 'Daxwazên probe tên weşandin...';

  @override
  String get noRadiosInRange => 'Di qadê de tu radyo tune ne';

  @override
  String get noNetworksMatchFilter => 'Tu tor bi parzûna we re li hev nakin';

  @override
  String get searchSsidBssidVendor => 'Li torê bigere';

  @override
  String sortPrefix(String option) {
    return 'Rêzkirin: $option';
  }

  @override
  String get bandAll => 'Hemû band';

  @override
  String get sortSignal => 'Sînyal';

  @override
  String get sortName => 'Nav';

  @override
  String get sortChannel => 'Kanal';

  @override
  String get sortSecurity => 'Ewlekarî';

  @override
  String get sortByTitle => 'Rêzkirin bi';

  @override
  String recommendationTip(String channels, String band) {
    return 'Kanalên herî baş li ser $band: $channels';
  }

  @override
  String get channelInterferenceTitle => 'Destwerdana kanalên';

  @override
  String get networksLabel => 'Tor';

  @override
  String openCount(int count) {
    return '$count VEKIRÎ';
  }

  @override
  String get interfaceLabel => 'Navber';

  @override
  String bandwidthLabel(int width) {
    return '$width MHz';
  }

  @override
  String get wifiStandardLegacy => 'Wi-Fi (kevn)';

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
  String get deviceTypeWorkstation => 'Îstgeha kar';

  @override
  String get deviceTypePrinterIoT => 'Çaper an cîhaza mala jîr';

  @override
  String get vendorAndroidRestricted => 'Cîhaza Android (sînordar)';

  @override
  String get vendorAndroidLimited => 'Nenas (Android sînordar)';

  @override
  String frequencyLabel(int freq) {
    return '$freq MHz';
  }

  @override
  String get reportsTitle => 'Rapor';

  @override
  String get saveReportDialog => 'Raporê tomar bike';

  @override
  String get errorLabel => 'Şaşî';

  @override
  String get savePdfReportDialog => 'Rapora PDF tomar bike';

  @override
  String get scanning => 'Taran dike...';

  @override
  String get intelligenceReportTitle => 'Kurteya şopandinê';

  @override
  String get discoveredEndpointsTitle => 'Cîhazên hatine dîtin';

  @override
  String newDeviceFound(String ip) {
    return '1 amûra nû: $ip';
  }

  @override
  String newDevicesFound(int count) {
    return 'Di tora we de $count amûrên nû hatin dîtin';
  }

  @override
  String get targetSubnet => 'Subnet / IP target';

  @override
  String get scanAllCaps => 'Tara';

  @override
  String get refreshScanTooltip => 'Taranê nû bike';

  @override
  String get band24Ghz => '2,4 GHz';

  @override
  String get band5Ghz => '5 GHz';

  @override
  String get band6Ghz => '6 GHz';

  @override
  String get no24GhzChannels => 'Kanalên 2,4 GHz nehatin dîtin.';

  @override
  String get no5GhzChannels => 'Kanalên 5 GHz nehatin dîtin.';

  @override
  String get no6GhzChannels => 'Kanalên 6 GHz nehatin dîtin.';

  @override
  String get analyzing => 'Analîz dike...';

  @override
  String get runScanFirst => 'Pêşî taranek bike ku nexşeya torê were avakirin';

  @override
  String get retry => 'Disa ceribandin';

  @override
  String get thisDevice => 'Ev amûr';

  @override
  String get gatewayDevice => 'Dergeh';

  @override
  String get pingAction => 'Gecikiyayî test bike';

  @override
  String get settingsTitle => 'Mîheng';

  @override
  String get appearance => 'Xuyang';

  @override
  String get settingsLanguage => 'Ziman';

  @override
  String get theme => 'Tema';

  @override
  String get settingsDefaultScanPasses => 'Derbasbûnên taranê';

  @override
  String get settingsMonitoringInterval => 'Navbera şopandinê';

  @override
  String get settingsBackendPreference => 'Terciha backend';

  @override
  String get settingsIncludeHidden => 'Torên veşartî têxe nav';

  @override
  String get settingsStrictSafety => 'Moda ewlekariya hişk';

  @override
  String get settingsStrictSafetyDesc => 'Operasyonên metirsîdar sînor bike';

  @override
  String get settingsAiClassification => 'Dabeşkirina Cîhazê ya bi AI';

  @override
  String get settingsAiClassificationDesc =>
      'Naskirin û dîtina cîhazan bi AI ya herêmî çalak dike.';

  @override
  String get aiBadgeLabel => 'AI';

  @override
  String get darkTheme => 'Tarî';

  @override
  String get lightTheme => 'Ronî';

  @override
  String get exportJson => 'Wekî JSON bişîne';

  @override
  String get exportHtml => 'Wekî rûpela webê bişîne (HTML)';

  @override
  String get exportPdf => 'Wekî PDF bişîne';

  @override
  String get printPdf => 'Çap bike';

  @override
  String get navWifi => 'WLAN';

  @override
  String get backendLabel => 'Rêbaz';

  @override
  String get defenseTitle => 'Ewlehî';

  @override
  String get knownNetworks => 'Torên nas';

  @override
  String get noIdentifiedNetworks =>
      'Di arşîvên laboratûwarê de torên nasnavkirî tune';

  @override
  String get securityTimeline => 'Rêzika Demê ya Ewlehiyê';

  @override
  String get noSecurityEvents => 'Tu bûyerên ewlehiyê nehatine tomarkirin';

  @override
  String get dnsSecurityTitle => 'Tevahiya DNS';

  @override
  String get dnsPerformanceBenchmark => 'Kîjan bileztir e?';

  @override
  String dnsResultLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get osNetworkDevice => 'Cîhaza torê (TTL≈255)';

  @override
  String get osWindows => 'Windows (TTL≈128)';

  @override
  String get osLinuxMacOS => 'Linux / macOS (TTL≈64)';

  @override
  String get osUnknown => 'OS Nenas';

  @override
  String get osDetectedLabel => 'OS hat dîtin';

  @override
  String get hostnameLookupAction => 'Hostname li ber bigere';

  @override
  String get osDetectAction => 'OS bibîne';

  @override
  String get latencyLabel => 'Derengî';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String logIdLabel(String id) {
    return 'LOG_ID: $id';
  }

  @override
  String targetLabel(String target) {
    return 'ARMANC: $target';
  }

  @override
  String get dnsStatusInconsistent => 'Nebiçewt';

  @override
  String get notAvailableCaps => 'Tune';

  @override
  String get evilTwinSignalOuiMismatch =>
      'Her du xala gihîştinê ji hilberînerên cûda ne (pêşengên MAC li hev nayên).';

  @override
  String get evilTwinSignalSecurityDowngrade =>
      'Cot şîfrekirinek cûda diyar dike — mînaka êrîşa daxistinê (mînak: tora rastîn = WPA3, ya sexte = WPA2 an Vekirî).';

  @override
  String get evilTwinSignalSameBandChannelDrift =>
      'Herdu li heman bandê belav dibin lê li ser kanalên gelek cûda — antenên rastîn kêm caran ewqas dûr diçin.';

  @override
  String get evilTwinSignalChannelWidthMismatch =>
      'Ew firehiyên kanalê yên cûda bikar tînin (mînak: 80 MHz li hember 20 MHz). Amûrên xirab ên erzan bi gelemperî ji cîhaza ku kopî dikin teng dixebitin.';

  @override
  String get evilTwinSignalWpsToggleMismatch =>
      'WPS li ser yek xala gihîştinê çalak e lê li ser ya din ne.';

  @override
  String get evilTwinSignalPmfToggleMismatch =>
      'Çarçoveyên Rêveberiyê yên Parastî (802.11w) li ser aliyekî çalak in lê li aliyê din ne.';

  @override
  String get evilTwinSignalHiddenVsVisible =>
      'Yek xala gihîştinê veşartî ye, ya din navê xwe eşkere belav dike.';

  @override
  String get evilTwinSignalSharedMldMac =>
      'Herdu heman MAC ya pir-girêdanê ya Wi-Fi 7 parve dikin — ew bi rastî heman xala gihîştinê ya fîzîkî ne.';

  @override
  String get evilTwinSignalBssidProximity =>
      'Navnîşanên wan ên MAC tenê di reqemên dawî de cûda dibin — hilberîner ev şêwe ji bo antenên li ser heman routerê bikar tînin.';

  @override
  String get evilTwinSignalCrossBandSibling =>
      'Ew li ser bandên cûda yên Wi-Fi ne (2.4 / 5 / 6 GHz) lê heman hilberîner û ewlehiyê parve dikin — şêwaza klasîk a routera du-bandî.';

  @override
  String get evilTwinSignalKnownMeshVendor =>
      'Herdu navnîşanên MAC yên malbateke naskirî ya router-a mesh (Eero, Google Nest, Asus AiMesh, Netgear Orbi, TP-Link Deco, an Linksys Velop) in. Nodên mesh bi qest heman navê Wi-Fi parve dikin.';

  @override
  String get evilTwinSafeHeadline => 'Dişibihe heman router li ser bandên cûda';

  @override
  String get evilTwinSafeWhatIs =>
      'Piraniya routerên malê heman navê Wi-Fi (SSID) li ser 2,4 GHz, 5 GHz û carinan 6 GHz belav dikin. Telefona we wan wek xalên gihîştinê yên cûda dibîne her çend ew yek cîhaz bin jî. Pergalên mesh jî bi heman awayî dixebitin — her nod bi yek navê hevpar.';

  @override
  String get evilTwinSafeWhyItMatters =>
      'Ev cotbûn normal e û tê hêvîkirin — hewce bi tu tiştî nake. Em vê tenê nîşan didin da ku hûn zanibin em kontrol kirin û redkirin.';

  @override
  String get evilTwinSafeAction =>
      'Tiştek nake. Ev heman router e an beşek ji meshê we ye.';

  @override
  String get evilTwinSafePhrase =>
      'Me ev cot kontrol kir û bi şêwaza routereke normal a du-bandî an meshê re li hev tê — ne êrîş e.';

  @override
  String get evilTwinNoPatternHeadline => 'Şêwazek evil-twin nehat dîtin';

  @override
  String get evilTwinNoPatternAction =>
      'Tiştek lezgîn tune. Heke guman dikin tiştek li derdora we guherî ye, tarîkirinê dîsa bimeşînin.';

  @override
  String get evilTwinNoPatternPhrase =>
      'Di navbera xalên gihîştinê yên vî navî de hin cudahiyên piçûk hene, lê ne ewqas ku wek êrîşê xuya bike.';

  @override
  String get evilTwinWhatIs =>
      '\"Evil twin\" torek Wi-Fi ya sexte ye ku navê ya rastîn kopî dike — bi gelemperî tora we ya malê an cihê kar, an hotspoteke qehwexaneyê ya navdar. Armanc ev e ku telefona we li şûna ya rastîn bi routera êrîşkar ve girê bide.';

  @override
  String get evilTwinWhyItMatters =>
      'Gava cîhaza we li ser Wi-Fi ya êrîşkar be, ew dikare tîrafîka neşîfrekirî bixwîne an biguherîne, rûpelên têketina sexte nîşan bide, we ber bi malperên dişibin re bişîne, an şîfreyên ku di sepanên ku HTTPS rast bikar naînin de têne nivîsîn bigire. Bankîng, e-name û peyamnasî armancên adetî ne.';

  @override
  String get evilTwinHighHeadline =>
      'Şêwaza evil-twin ya bihêz — vê torê wek nebawer bihesibînin';

  @override
  String get evilTwinMediumHeadline =>
      'Şêwaza cêwî ya guman — berî girêdanê piştrast bikin';

  @override
  String get evilTwinLowHeadline => 'Sînyala cêwî ya lawaz — çav lê bigerînin';

  @override
  String evilTwinHighPhrase(int pct) {
    return 'Baweriya: %$pct. Gelek cudahiyên bihêz di navbera her du xalên gihîştinê yên vî navî de. Ev şêwaza ku êrîşkarek gava xwe wek Wi-Fiyek dide xuyakirin çêdike ye.';
  }

  @override
  String evilTwinMediumPhrase(int pct) {
    return 'Baweriya: %$pct. Gelek hûrgilî di navbera xalên gihîştinê yên vî navî de li hev nayên. Dibe ku bêzirar be, lê berî bawerî pêkanînê piştrast bikin.';
  }

  @override
  String evilTwinLowPhrase(int pct) {
    return 'Baweriya: %$pct. Çend cudahiyên piçûk hatin dîtin. Bi îhtîmaleke mezin bêzirar e — hatiye nîşankirin da ku hûn ducar kontrol bikin.';
  }

  @override
  String get evilTwinActionPasswords =>
      'Dema bi vê Wi-Fiyê ve girêdayî ne, şîfre, agahiyên dravdanê, an kodên du-faktorî tênexin.';

  @override
  String get evilTwinActionCheckMac =>
      'Heke hûn li malê ne, MAC (BSSID) ya rastîn a li binê routera we hatiye çapkirin bi BSSIDên ku ji bo vê torê têne nîşandan re bidin ber hev.';

  @override
  String get evilTwinActionForgetNetwork =>
      'Torê ji mîhengên Wi-Fi yên telefona xwe jibîr bikin û tenê bi destan bi BSSIDya ku we piştrast kiriye ve girê bidin.';

  @override
  String get evilTwinActionSecurityDowngrade =>
      'Yek ji her du xalên gihîştinê şîfrekirineke lawaztir bikar tîne. Her tim ya bihêztir hilbijêrin (WPA3 li ser WPA2 li ser Vekirî).';

  @override
  String get evilTwinActionDisconnectNow =>
      'Niha ji vê Wi-Fiyê veqetin û heta ku hûn piştrast bikin kîjan BSSID rastîn e, biçin ser daneya mobîl.';

  @override
  String get evilTwinActionHardwareVendor =>
      'Herdu router ji hilberînerên cihêreng in — routera we ya rastîn ne divê nişkave hilberînerê xwe biguherîne.';

  @override
  String get ipAddrLabel => 'Navnîşana IP';

  @override
  String get macValLabel => 'Nirxê MAC';

  @override
  String get mnfrLabel => 'Firoşkar';

  @override
  String get hiddenNetwork => 'Tora veşartî';

  @override
  String get signalGraph => 'Grafîka sînyalan';

  @override
  String get riskFactors => 'Faktorên Rîskê';

  @override
  String get vulnerabilities => 'Lawazî';

  @override
  String get bssId => 'BSSID';

  @override
  String get channel => 'Kanal';

  @override
  String get security => 'Ewlehî';

  @override
  String get signal => 'Sînyal';

  @override
  String recommendationLabel(String text) {
    return 'PÊŞNIYAR: $text';
  }

  @override
  String get noVulnerabilities => 'Tu lawazî nehatin dîtin.';

  @override
  String get securityScoreTitle => 'Puana ewlehiyê';

  @override
  String get securityScoreDesc =>
      'Puana ewlehiyê (0–100) nîşan dide ka ev tor çiqas baş tê parastin. Her ku zêde be çêtir e. Cureyê şîfrekirinê, rewşa WPS û taybetmendiyên din ên ewlehiyê li ber çavan digire.';

  @override
  String get networkSecurity => 'Ewlehiya torê';

  @override
  String get portScanCommonPorts => 'Deriyên berbelav';

  @override
  String get portScanCustomRange => 'Navber';

  @override
  String get portScanAllPorts => 'Hemû';

  @override
  String get portScanFullScanWarning =>
      'Nihêrtina li hemû 65.535 deriyan dirêj dikişîne.';

  @override
  String get portScanStartPort => 'Porta destpêkê';

  @override
  String get portScanEndPort => 'Porta dawî';

  @override
  String get portScanTooManyPorts =>
      'Nihêrtina li zêdetirî 1000 deriyan dikare hêdî be.';

  @override
  String get portScanSearching =>
      'Li portên vekirî tê gerîn. Dibe ku demekê bikişîne...';

  @override
  String portScanProbing(int port) {
    return 'Porta $port tê skankirin...';
  }

  @override
  String portScanFoundCount(int count) {
    return 'Heta niha $count xizmetên vekirî hatin dîtin.';
  }

  @override
  String get capabilitiesLabel => 'Taybetmendî';

  @override
  String get wifi7MldLabel => 'Wi-Fi 7 MLD';

  @override
  String get tagWpa3Desc =>
      'WPA3 standarta herî nû ya ewlehiyê ye — pir ewle ye.';

  @override
  String get tagWpa2Desc =>
      'WPA2 standartek ewlehiyê ya bi hêz e — ji bo karanîna rojane ewle ye.';

  @override
  String get tagWpaDesc =>
      'WPA standartek kevn a ewlehiyê ye ku kêmasiyên wê yên naskirî hene.';

  @override
  String get tagWpsDesc =>
      'WPS (Wi-Fi Protected Setup) vekirî ye. Heke rûter rêbaza PIN destûr bide, PIN dikare bi ceribandinê were dîtin; WPS ya bi bişkokê pir kêmtir vekirî ye.';

  @override
  String get tagPmfDesc =>
      'Protected Management Frames (PMF/MFP) li dijî êrîşên deauthentication diparêze.';

  @override
  String get tagEssDesc =>
      'ESS (Extended Service Set) tê wê wateyê ku ev toreke standarta access point e.';

  @override
  String get tagCcmpDesc =>
      'CCMP (AES) şîfrekirineke bi hêz e ku bi WPA2/WPA3 re tê bikaranîn.';

  @override
  String get tagTkipDesc =>
      'TKIP cureyekî şîfrekirinê yê kevn û lawaz e. CCMP/AES tê tercîhkirin.';

  @override
  String get tagUnknownDesc => 'Ala taybetmendiya torê ji beacon frame.';

  @override
  String get activeNodeRecon => 'Li cîhazan tê gerîn…';

  @override
  String get interrogatingSubnet =>
      'Ji her navnîşana tora te tê pirsîn ka kî li wir e.';

  @override
  String get nodesLabel => 'Navend';

  @override
  String get riskAvgLabel => 'Navîna Rîskê';

  @override
  String get servicesLabel => 'Xizmet';

  @override
  String get openPortsLabel => 'Portên vekirî';

  @override
  String get subnetLabel => 'Binter';

  @override
  String get cidrTargetLabel => 'Armanca CIDR';

  @override
  String portsCountLabel(int count) {
    return '$count PORT';
  }

  @override
  String get riskLabel => 'Rîsk';

  @override
  String get searchLanPlaceholder =>
      'Bi navê IP, mêvandar an firoşkar bigere...';

  @override
  String get hasVulnerabilitiesLabel => 'Lawazî hene';

  @override
  String get securityStatusSecure => 'Ewle';

  @override
  String get securityStatusModerate => 'Navîn';

  @override
  String get securityStatusAtRisk => 'Di Rîskê de';

  @override
  String get securityStatusCritical => 'Krîtîk';

  @override
  String get securitySummarySecure =>
      'Girêdana we baş xuya dike! Ev tor şîfrekirina bi hêz bikar tîne û li dijî êrîşên gelemperî baş tê parastin.';

  @override
  String get securitySummaryModerate =>
      'Ewlehiya vê torê baş e lê hinek xalên lawaz hene. Ji bo bikaranîna rojane ewle ye, lê karên pir hesas nekin.';

  @override
  String get securitySummaryAtRisk =>
      'Di vê torê de pirsgirêkên ewlehiyê hene ku daneyên we dixin metirsiyê. Dema girêdayî bin şîfreyan an agahiyên kesane nenivîsin.';

  @override
  String get securitySummaryCritical =>
      'Hişyarî: Ev tor ne ewle ye. Kesên nêzîk dikarin bibînin tu bi kîjan malperan ve girê didî û her tiştê ku bi HTTPS nehatiye parastin. VPN bikar bîne an torê biguherîne.';

  @override
  String get riskFactorNoEncryption => 'Şîfrekirin nayê bikaranîn';

  @override
  String get riskFactorDeprecatedEncryption => 'Şîfrekirina kevnar (WEP)';

  @override
  String get riskFactorLegacyWpa => 'WPA ya kevn di bikaranînê de ye';

  @override
  String get riskFactorHiddenSsid => 'Tevgera SSID a veşartî';

  @override
  String get riskFactorWeakSignal => 'Hawirdora sînyala lawaz';

  @override
  String get riskFactorWpsEnabled => 'WPS PIN vekirî ye';

  @override
  String get riskFactorPmfNotEnforced =>
      'PMF nayê xwestin — xetera deauth heye';

  @override
  String get refresh => 'Nû bike';

  @override
  String get cancel => 'Betal bike';

  @override
  String get save => 'Tomar bike';

  @override
  String get waitingForData => 'Li benda daneyan e...';

  @override
  String signalMonitoringTitle(String ssid) {
    return 'Sînyal: $ssid';
  }

  @override
  String get heatmapTooltip => 'Nexşeya germiyê';

  @override
  String get signalCaps => 'Sînyal';

  @override
  String get channelCaps => 'Kanal';

  @override
  String get frequencyCaps => 'Frekans';

  @override
  String bandChannels(String band) {
    return 'Kanalên $band';
  }

  @override
  String get recommendedChannel => 'Kanala pêşniyarkirî';

  @override
  String get riskFactorFingerprintDrift =>
      'Veqetîna şopa tiliya SSID hat dîtin';

  @override
  String get riskFactorHoneypotPattern =>
      'SSID bi şêwaza honeypot ya naskirî re li hev tê';

  @override
  String get riskFactorNo5Ghz => 'Bandê 5 GHz nehat dîtin';

  @override
  String get riskFactorKnownVulnerability => 'Qelsiya hardware ya naskirî';

  @override
  String get riskFactorEvilTwinCandidate =>
      'Berendama evil twin a vî SSIDî parve dike';

  @override
  String get riskFactorChannelCongested => 'Kanal pir qelebalix e';

  @override
  String get historyCaps => 'Dîrok';

  @override
  String get consistentlyBestChannel => 'Kanala herî baş a berdewam';

  @override
  String get avgScore => 'Skora navîn';

  @override
  String get channelBondingTitle => 'Girêdana kanalan';

  @override
  String get channelBondingDesc =>
      'Girêdana kanalan 2 an zêdetir kanalên cîranê hev dixe yek ku firehiya bandê zêde bibe (40 MHz = 2×, 80 MHz = 4×, 160 MHz = 8×). Kanalên firehtir leza zêdetir didin lê dikarin bandorê li ser torên cîran jî bikin.';

  @override
  String get qualityExcellent => 'Zaf baş';

  @override
  String get qualityVeryGood => 'Gelek baş';

  @override
  String get qualityGood => 'Baş';

  @override
  String get qualityFair => 'Normal';

  @override
  String get qualityCongested => 'Qelebalix';

  @override
  String channelBondingHeader(int count) {
    return 'GIRÊDANA KANALAN ($count AP)';
  }

  @override
  String get hiddenSsidLabel => '[Veşartî]';

  @override
  String get noHistoryPlaceholder =>
      'Hîn dîrok tune.\nHer cara ku hûn vê ekranê vedikin, pileya kanalan tê tomarkirin.';

  @override
  String historySummaryInfo(int sessions, int samples) {
    return '$sessions rûniştin · $samples nimûne · bilindtir = kêmtir qerebalix';
  }

  @override
  String get scanReportTitle => 'Rapora Skana Wi-Fi ya Torcav';

  @override
  String get reportTime => 'Dem';

  @override
  String get ssidHeader => 'SSID';

  @override
  String get bssidHeader => 'BSSID';

  @override
  String get dbmHeader => 'dBm';

  @override
  String get channelHeader => 'CH';

  @override
  String get navDashboard => 'Rewş';

  @override
  String get navDiscovery => 'Cîhaz';

  @override
  String get navOperations => 'Çareser bike';

  @override
  String get loading => 'Tê barkirin...';

  @override
  String get ssid => 'SSID';

  @override
  String get channelInterferenceDescription =>
      'Kanalên Wi-Fi wekî stasyonên radyoyê ne. Dema ku gelek tor heman kanalê parve dikin ew hev hêdî dikin - mîna ku her kes di heman demê de diaxive. Veguhestina ser kanalekî kêmtir qelebalix dikare lez û rehetiya we baştir bike.';

  @override
  String securityEventType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'rogueApSuspected': 'Gumana AP ya Sexte',
      'deauthBurstDetected': 'Êrîşa Qutkirinê Serî Hatiye Dîtin',
      'captivePortalDetected': 'Portala Girtî Hat Dîtin',
      'evilTwinDetected': 'Cêwîyê Xirab Hat Dîtin',
      'deauthAttackSuspected': 'Gumana Êrîşa Qutkirinê',
      'encryptionDowngraded': 'Şîfrekirin Hat Daxistin',
      'unsupportedOperation': 'Kareke Nayê Piştgirîkirin',
      'arpSpoofingDetected': 'Xapandina ARP Hat Dîtin',
      'dnsHijackingDetected': 'Revandina DNS Hat Dîtin',
      'other': '$type',
    });
    return '$_temp0';
  }

  @override
  String get historyAllBands => 'Hemû';

  @override
  String get historyBestChannel => 'Kanala herî baş';

  @override
  String get historyAvgRating => 'Navg. puan';

  @override
  String get historySessions => 'Danişîn';

  @override
  String get historyLineChart => 'Grafîka xêzikê';

  @override
  String get historyHeatmap => 'Nexşeya germê';

  @override
  String get historyNoDataForFilter => 'Ji bo fîltera bijartî dane tune.';

  @override
  String get historyChannelRatings => 'Puanên kanalê';

  @override
  String get dnsSecurityTest => 'Testa Ewlehiya DNS';

  @override
  String get dnsSecure => 'Di DNS\'a te de pirsgirêk nedît';

  @override
  String get dnsWarning => 'Di DNS\'a te de tiştek heye ku divê lê bê nihêrtin';

  @override
  String get dnsHijacked => 'Bersivên DNS\'a te tên guhertin';

  @override
  String dnsLastCheck(String hour, String minute) {
    return 'Kontrola dawî: $hour:$minute';
  }

  @override
  String get dnsTestNow => 'Testê dest pê bike';

  @override
  String get dnsTesting => 'Tê testkirin...';

  @override
  String get dnsCurrentDns => 'DNS ya niha';

  @override
  String get dnsIspProvider => 'Çareserker';

  @override
  String get jitterLabel => 'Jitter';

  @override
  String get evilTwinAlertTitle => 'Xalê gihîştinê yê derewîn hate dîtin';

  @override
  String get evilTwinAlertBody =>
      'Tora xwe wekî xaleke naskirî nîşan dide. Bi torên nenas ve nevekin.';

  @override
  String get wpsWarningTitle => 'WPS vekirî ye';

  @override
  String get wpsWarningBody =>
      'Li nêzîk torên bi WPS vekirî hene. Heke rêbaza PIN vekirî be, şîfre dikare were derbaskirin; heke rûtera te ye, wê bigire.';

  @override
  String get speedTestHistory => 'Dîroka testê';

  @override
  String get noSpeedTestHistory =>
      'Hêj test nehatiye tomar kirin. Testa yekem li jorê dest pê bike.';

  @override
  String get vulnLabTitle => 'Laboratûwara qelsiyan';

  @override
  String get vulnLabSubtitle =>
      'Li dijî torê xwe ya girêdayî testên ewlehiyê bimeşînin';

  @override
  String get vulnLabRunAll => 'Hemû testan bimeşîne';

  @override
  String get vulnLabRunning => 'Tê tarandin...';

  @override
  String get vulnLabNoNetwork =>
      'Hîn skanek ji bo testê tune. Wi-Fi û destûra cih veke, torên nêzîk skan bike û paşê li vir testan bide destpêkirin.';

  @override
  String get vulnLabAllClear =>
      'Hemû test derbas bûn. Di vê torê de qelsî nehat dîtin.';

  @override
  String vulnLabFoundCount(int count) {
    return '$count pirsgirêk hatin dîtin';
  }

  @override
  String get trustNetwork => 'Bi torê bawer bike';

  @override
  String get untrustNetwork => 'Baweriyê rake';

  @override
  String get trustedBaselineBadge => 'Bingehên bawer';

  @override
  String get dnsProtocol => 'Protokol';

  @override
  String get dnsSsec => 'DNSSEC';

  @override
  String get dnsDohLabel => 'DoH';

  @override
  String get dnsDotLabel => 'DoT';

  @override
  String get dnsReachable => 'Gihîştî';

  @override
  String get dnsBlocked => 'Astengkirî';

  @override
  String get dnsEncryptedBlocked =>
      'Ev tor DNSa şîfrekirî asteng dike — lêgerînên te wek nivîsa zelal têne şandin.';

  @override
  String get dnsInfoHijackingTitle => 'Revandina DNS';

  @override
  String get dnsInfoHijackingDesc =>
      'Gava dabînkerê torê we an kesekî xerab pirsên DNS ya we ber bi serverên xirab ve dizivirîne. Ev dihêle ew çalakiya we bişopînin an hin malperan asteng bikin.';

  @override
  String get dnsInfoEncryptedTitle => 'DNS ya Şîfrekirî (DoH/DoT)';

  @override
  String get dnsInfoEncryptedDesc =>
      'DNS over HTTPS (DoH) û DNS over TLS (DoT) pirsên we di qatek şîfrekirî de dipêçin. Ev daxwazên we ji bo guhdaristiyên herêmî û rêvebirên torê nexwendî dike.';

  @override
  String get dnsInfoDnssecTitle => 'DNSSEC';

  @override
  String get dnsInfoDnssecDesc =>
      'Extensionên Ewlehiya DNS îmzayên kriptografîk li pirsên we zêde dikin. Ev pêşî li \"spoofing\"ê digire, ku serverek navnîşanên IP yên sexte ji bo malperên rewa dişîne.';

  @override
  String get dnsInfoResolverDriftTitle => 'Zivirîna resolverê DNS';

  @override
  String get dnsInfoResolverDriftDesc =>
      'Gava daxwazên DNS ya we ji hêla dabînkerên cûda ji yên hatine mîhengkirin ve têne bersivandin tê dîtin — dibe ku bi sedema proxyeke şefaf an guherînên rêyê be.';

  @override
  String get netInfoSsidTitle => 'SSID (nasnavê koma xizmetê)';

  @override
  String get netInfoSsidDesc =>
      'Navê giştî yê torê we ya Wi-Fi. Her çend adetî be jî, dikare ji hêla êrîşkaran ve were sexte kirin da ku we bikşîne ber girêdana bi xalek gihîştinê ya xirab.';

  @override
  String get netInfoBssidTitle => 'BSSID (Nasnavê Bingehîn ê Koma Xizmetê)';

  @override
  String get netInfoBssidDesc =>
      'Navnîşana hardware ya bêhempa (MAC) ya routera bêtêl. Ji bo piştrastkirina ku hûn bi hardware ya rewa ve girêdayî ne û ne bi klonek nermalavê re, bikêr e.';

  @override
  String get netInfoGatewayTitle => 'Dergeha standard';

  @override
  String get netInfoGatewayDesc =>
      'Navnîşana IP ya herêmî ya routera we. Hemû tîrafîka we ji vê xalê derbas dibe. Heke ev nişkave biguhere, dibe ku nîşana êrîşeke Man-in-the-Middle be.';

  @override
  String get dnsReadyStatus => 'DNS\'a te saxlem e?';

  @override
  String get dnsIdleDescription =>
      'Dinêre ka kî navên malperan çareser dike, gelo bersiv tên guhertin û kîjan herî bilez e.';

  @override
  String get netSecInfoTitle => 'Modula ewlehiya torê';

  @override
  String get netSecInfoDesc =>
      'Tevahiya torên girêdayî dişopîne, xalên gihîştinê yên xirab dide dîtin, û profîlên Wi-Fi yên baweriya we yên li hember êrîşên Evil Twin diparêze.';

  @override
  String get aboutSpectrumTitle => 'Kanal çi ye?';

  @override
  String get aboutSpectrumWhatHeader => 'Çi ye?';

  @override
  String get aboutSpectrumWhatBody =>
      'Cîhazên Wi-Fi bi rêya beşên frekansê yên bi navê \"kanal\" diaxivin. Bandê 2,4 GHz tenê 3 kanalên bi rastî ne-li-ser-hev hene (1, 6, 11) û herî gelemperî ye. Bandê 5 GHz pir kanalên zêdetir û tevliheviya kêmtir heye. Bandê herî nû 6 GHz (Wi-Fi 6E/7) di piraniya malan de hema bibêje vala ye.';

  @override
  String get aboutSpectrumWhyHeader => 'Bi kêrî çi tê?';

  @override
  String get aboutSpectrumWhyBody =>
      'Gava gelek tor heman kanalê parve dikin, divê dorê bigirin û her tişt hêdî dibe (Tevliheviya Heman Kanalê). Li 2,4 GHz, kanalên cîran jî li ser hev radikevin û dengê paşxaneyî çêdikin (Tevliheviya Kanalê Cîran). Hilbijartina kanaleke bêdeng rasterast lez, derengî û aramiya girêdanê baştir dike.';

  @override
  String get aboutSpectrumHowHeader => 'Çawa dixebite?';

  @override
  String get aboutSpectrumHowBody =>
      'Ev rûpel hemû torên Wi-Fi yên derdorê dişopîne û her kanalê li gorî hejmara torên hevrik, hêza sînyalê û li-ser-hev-ketina bi cîranan re ji 0 heya 10 puan dide. Kanalek bi rengê kesk (≥8) hilbijêre: ev kanal niha herî kêm gelemperî ye. Tabela Dîrokê nîşan dide ku kanal li ser demê paqij dimîne an na.';

  @override
  String get bandSpectrumTitle => 'Aramiya kanalan';

  @override
  String get bandSpectrumInfoTitle => 'Spektruma kanalê';

  @override
  String get bandSpectrumInfoBody =>
      'Her bar yek kanal e. Barên bilind û kesk bêdeng in; barên kurt û sor gelemperî ne. Li barekê bide ku puanê (0-10) bibînî. Her tora ku heman kanalê parve dike 2 puanan kêm dike (Tevliheviya Heman Kanalê); li 2,4 GHz torên kanalên cîran jî kêmtir kêm dikin (Tevliheviya Kanalê Cîran). Torên nêzîk û xurt bêtir tê cezakirin ji yên dûr û qels.';

  @override
  String get consistentChannelInfoTitle => 'Kanala Herî Baş ya Berdewam';

  @override
  String get consistentChannelInfoBody =>
      'Wêneyek anî dikare şaşxistîner be: kanaleke ku niha bêdeng e dikare paşê gelemperî bibe. Em hemû şopandinên berê yên her kanalê navber dikin û ya ku bi awayekî berdewam puanê herî bilind digire diyar dikin. Heke ji pêşniyaza niha cuda be, kanala dîrokî ya aram bi gelemperî hilbijartineke ewletir e ji bo demê dirêj.';

  @override
  String get dfsBadgeLabel => 'DFS';

  @override
  String get dfsBadgeTooltip =>
      'DFS — bi radara hewa/leşkerî re tê parvekirin; routerê dibe ku ji vê kanalê demek kurt derkeve';

  @override
  String get dfsInfoTitle => 'DFS Çi ye?';

  @override
  String get dfsInfoBody =>
      'Kanalên DFS (Dynamic Frequency Selection) di bandê 5 GHz de (52-64 û 100-144) bi awayekî yasayî bi radarên hewa û leşkerî re têne parvekirin. Wi-Fi divê pêşîniyê bide van radaran: heke router lêgerîna radarê tespît bike, divê herî kêm 60 çirkeyan ji kanalê derkeve — cihazên we demek kurt qut dibin û diçin ser kanaleke din. Kanalên DFS bi gelemperî kêm gelemperî ne (loma puanê wan bilind e), lê li nêzîkê balafirgehan, bendergehan an stasyonên hewa dikarin nêbawer bin. Em ji bo nîşandana vê metirsiyê 0.5 puanan kêm dikin. Heke çavkaniya radarê nêzîk tune be wan bikar bînin; an na, ji wan dûr bikevin.';

  @override
  String get howToChangeChannelTitle => 'Kanalê Wi-Fi çawa biguherînim?';

  @override
  String get guideConnectedTo => 'Tora girêdayî';

  @override
  String get guideRouterVendor => 'Marka routerê';

  @override
  String get guideRouterUnknown => 'Nenas — rêbera giştî tê nîşandan';

  @override
  String get guideStep1 => 'Gav 1 · Panela rêveberiyê veke';

  @override
  String get guideStep1Body =>
      'Bişkoja VEKE ya jêr bitikîne — gerokê te yê standard di rûpela rêveberiya routerê de vedibe. (An jî navnîşanê kopî bike û destî bispêre.) Ji bo navnîşan bixebite, divê li vê Wi-Fi ve girêdayî bî; tenê bi daneya mobîl nagihîje.';

  @override
  String get guideOpenInBrowser => 'Veke';

  @override
  String get guideOpenFailedMessage =>
      'Gerokê bixweber venebû — navnîşanê kopî bike û destî bispêre.';

  @override
  String get guideCredentialsHeader => 'Navê bikarhêner û şîfre';

  @override
  String get guideCredentialsBody =>
      'Gava rûpela rêveberiyê ji te têketinê dixwaze:\n\n1. Li binî an pişta routerê binêre — bi gelemperî li wir etîketek heye ku şîfreya Wi-Fi û her wiha agahiyên têketina REVEBERIYÊ jî dinivîse. Têketina rêveberiyê wek \"Admin password\", \"Web password\", \"Modem password\" an \"Şîfreya Rêveberiyê\" tê nîşandan. Ev bi şîfreya Wi-Fi NEYAN E.\n\n2. Heke etîket tune be, van standardên fabrîkayê biceribîne:\n   • admin / admin\n   • admin / password\n   • admin / 1234\n   • root / admin\n   • Navê bikarhêner vala / şîfre admin\n\n3. Heke router ji aliyê pêşkêşkarê înternetê hatibe sazkirin, şîfreya rêveberiyê bi gelemperî 6-8 karakterên dawî yên seriya cihazê ye, ku ew jî li ser etîketê dinivîse. Gelek pêşkêşkar şîfreyek taybet a cihazî çap dikin.\n\n4. Heke tu yek nexebite, kesek berê şîfre guherandî ye. Dikarî bişkoja RESET ya li pişta routerê 10-15 çirkeyan bigirî da ku rewşa fabrîkayê vegere — lê ev navê Wi-Fi û şîfreya wê jî paqij dike, divê ji nû ve saz bikî.\n\n5. Hin routerên nû panela web bi sepanê telefonê re diguherînin (mînak TP-Link Tether, ASUS Router, Mi WiFi, Huawei AI Life). Heke rûpela web te ber bi sazkirina sepanê ve dişîne, sepanê saz bike û ji wir berdewam bike.';

  @override
  String get guideCopyAddress => 'Kopî bike';

  @override
  String get guideAddressCopied =>
      'Navnîşan hate kopîkirin — di gerokê de veke';

  @override
  String get guideStep2 => 'Gav 2 · Menûya Wi-Fi / Wireless bibîne';

  @override
  String get guideStep2Body =>
      'Piştî têketinê li menûyek bi navê Wi-Fi, Wireless an Mîhengên Torê bigere. Marka cuda navên cuda dikin — rêya jêrîn ji bo marka te ye:';

  @override
  String get guideStep3 => 'Gav 3 · Kanalê saz bike û bisepîne';

  @override
  String get guideStep3Body =>
      'Bijareya Channel/Kanal bibîne. Auto-yê biguhêre bo kanala pêşniyazkirî di ekrana berê de. Heke routerê te ji bo 2,4 GHz û 5 GHz cuda nîşan dide, ji bo her bandê kanala xwe ya pêşniyazkirî saz bike. Tê tomarkirin/sepandinê bitikîne. Wi-Fi dê demek kurt ji nû ve dest pê bike.';

  @override
  String get guideMenuPathLabel => 'Riya menûyê';

  @override
  String get guideGenericMenuPath =>
      'Wireless / Wi-Fi → Bingehîn / Pêşkeftî Mîheng → Kanal';

  @override
  String get channelWidthHeader => 'Pehnatiya kanalê — 20 / 40 / 80 / 160 MHz';

  @override
  String get channelWidthBody =>
      'Pehnatiya kanalê wek hejmara şiritan a otoyolê ye:\n• 20 MHz = 1 şirit. Hêdî lê li hember trafîkê bi hêz. Ji bo 2,4 GHz a tijî baştirîn.\n• 40 MHz = 2 şirit. Du qatî leza daneyan, lê bi cîranan re zêdetir li hev radikeve.\n• 80 MHz = 4 şirit. Lez — tenê di 5 GHz/6 GHz de.\n• 160 MHz = 8 şirit. Lezê herî bilind, lê nîvê bandê 5 GHz digire; tenê heke cîran tune be watedar e.\n\nQayîdeya giştî: di 2,4 GHz de 20 MHz; di 5 GHz de 80 MHz; di 6 GHz de heke berdest be 160 MHz.';

  @override
  String get guideRisksHeader => 'Guhertina kanalê ewle ye?';

  @override
  String get guideRisksBody =>
      'Bi gelemperî erê. Dema router radyoyê ji nû ve dide destpêkirin girêdan demeke kurt qut dibe û cîhaz bi xwe vedigerin; navê torê û şîfre nayên guhertin. Di 2,4 GHz de 1, 6 an 11 hilbijêre. Di 5 GHz de 52–144 kanalên radarê ne: heke router radarê bibîne dibe ku çend deqeyan weşan neke. Hin kanal dibe ku li welatê te an cîhazên kevn neyên. Heke tiştek xerabtir bibe, di heman menûyê de vegere Auto.';

  @override
  String get guideNoConnection =>
      'Bi tora Wi-Fi ve ne girêdayî yî — ji bo dîtina navnîşana rêveberiyê û rêbera taybet a markeyê pêşî girê bide.';

  @override
  String get currentChannelLabel => 'Niha';

  @override
  String currentChannelBannerYouAreOn(String channel) {
    return 'Niha li ser $channel';
  }

  @override
  String get currentChannelBannerOptimal => 'Ev jixwe kanala herî aram a vir e';

  @override
  String get spectrumOverlapTitle => 'Kî li ser kîjan kanalê ye?';

  @override
  String get spectrumOverlapInfoTitle => 'Li-ser-hev-ketina Toran';

  @override
  String get spectrumOverlapInfoBody =>
      'Her şeklê rengîn yek tora Wi-Fi ye. Cihê wê li ser axa X frekansa navendê nîşan dide, fireh̥iya wê pehnatiya kanalê (20/40/80/160 MHz), bilindahî jî hêza sînyalê (jor = xurt, jêr = qels). Cihên ku şekl li ser hev radikevin, ew tor heman dema weşanê parve dikin û hev hêdî dikin. Li firehîyek dîkî ku tê de tu şekil tune (an jî tenê yên qels li jêr) bigere — ew kanaleke bêdeng e. Li şeklekê bide ku tora wê bibînî.';

  @override
  String get spectrumOverlapEmptyHint => 'Li ser vî bandî tor xuya nake';

  @override
  String get channelDrilldownHeader => 'Torên li ser vê kanalê';

  @override
  String get channelDrilldownEmpty => 'Li vir tor weşanê nake';

  @override
  String get hiddenSsidPlaceholder => '<tora veşartî>';

  @override
  String scanComparisonImproved(String delta) {
    return 'Li gor şopandina dawî $delta puan baştir bûye';
  }

  @override
  String scanComparisonWorsened(String delta) {
    return 'Li gor şopandina dawî $delta puan xirabtir bûye';
  }

  @override
  String get scanComparisonStable => 'Ji şopandina dawî vir ve aram';

  @override
  String get countryAllowlistHeader => 'Herêm';

  @override
  String get channelIllegalBadge => 'Qedexeyî';

  @override
  String get channelIllegalTooltip =>
      'Ev kanal li herêma hilbijartî ji bo Wi-Fi yasayî nîne.';

  @override
  String get regionUS => 'Dewletên Yekgirtî';

  @override
  String get regionEU => 'Ewropa / Tirkiye';

  @override
  String get regionJP => 'Japonya';

  @override
  String get regionWorld => 'Cîhan (kêmtirîn sînor)';

  @override
  String get hourlyHeatmapTitle => 'Kanala herî baş li gor saetê';

  @override
  String get hourlyHeatmapInsufficient =>
      'Dîroka bes têrê nake. Vê ekranê di saetên cuda yên rojê de veke ku rêjeya saetan ava bibe.';

  @override
  String get afcInfoTitle => 'Sinifên hêza 6 GHz (AFC)';

  @override
  String get afcInfoBody =>
      'Wi-Fi 6 GHz dabeşbûyî sê sînifên hêzê ye:\n\n• LPI (Hêza Kêm a Hindurîn) — Pêşbinîn ji bo routerên malê. Heya 30 dBm EIRP, tenê di hindurê de yasayî ye. Koordînasyona cihê ne hewce ye.\n\n• Standard Power (SP) — Derve û hindurê hêza bilind. Heya 36 dBm. AFC (Koordînasyona Frekansa Otomatîk) hewce dike: router cihê GPS xwe ji databasaya rêveberiyê re dişîne û tê gotin ka kîjan kanal ji bikarhênerên niştecîh (uplink satelîtî, lînkên mîkrowave) vala ne.\n\n• VLP (Hêza Pir Kêm) — Bikaranîna mobîl, heya 14 dBm. Koordînasyon ne hewce ye lê dûrahiya wê pir kurt e; piranî ji bo AR/VR û laptopan.\n\nPiraniya torên malê tenê LPI dibînin; eger li derve îşareta xurt a 6 GHz bibînî, mimkun e ku ew SP û bi AFC hatî koordîne kirin be.';

  @override
  String get advancedTopicsHeader => 'Mijarên pêşkeftî';

  @override
  String get advancedMeshTitle => 'Mesh û geştûgeşt (roaming)';

  @override
  String get advancedMeshBody =>
      'Di tora mesh de (Google Nest, Eero, TP-Link Deco hwd.) tu kanalê bi destan hilnabijêrî — kontrolker ji bo her girêkê kanalek hildibijêre û gava cîran diguherin ji nû ve dibalans dike. Hin kontrolker overrideya ji bo girêka îstîsna pêşkêş dikin; lê moda otomatîk bi gelemperî baştir e, ji ber ku sîstem tevliheviya navbera girêkên mesh jî dipîve. Heke pêwîst bibe, radyoya pêş (a aliyê xerîdar) ya girêka sereke saz bike ser kanala pêşniyazkirî û radyoya paş (girêk-girêk) bila otomatîk bimîne.';

  @override
  String get advancedBandSteeringTitle => 'Band steering & yek SSID an du';

  @override
  String get advancedBandSteeringBody =>
      'Routerên nû band-steering pêşkêş dikin: yek SSID ji bo hem 2,4 hem 5 GHz, router cihazên kapasîteyî dixe nav 5 GHz. Erêniyên: hêsan, cihaz bi awayekî otomatîk diguhere. Neyîniyên: hin cihazên IoT (priz, kamera) tenê 2,4 GHz dibînin; gava router wê bandê di dema steeringê de veşêre nikare têkeve. Çareya temerî: SSID-an cuda bike (mînak \"MalaMin\" li ser 5 GHz, \"MalaMin-IoT\" li ser 2,4 GHz) ji bo sazkirinê û paşê heke bixwazî bike yek.';

  @override
  String get advancedWmmTitle => 'WMM / QoS';

  @override
  String get advancedWmmBody =>
      'WMM (Wi-Fi Multimedia) trafîkê dabeş dike li 4 sinifan: deng, vîdyo, normal, paşxane. Ji bo sertîfîkayê Wi-Fi 4+ pêwîst e û divê her dem vekirî bimîne. Vegirtinê leza te tixûb dike li 802.11g (~54 Mbps). Kanal ne dibe ku WMM bandor bike, lê kanaleke paqij hemû 4 sinifan bi hev re baştir dike.';

  @override
  String get dfsCacWarning =>
      '⚠ Kanala DFS: gava router biçe vê kanalê, divê 60 çirkeyan bêdeng guhdarî bike (Channel Availability Check) berî ku weşanê dest pê bike. Di vê demê de Wi-Fi nayê bikaranîn.';

  @override
  String get densityTrendStable => 'Pestoya aram';

  @override
  String densityTrendVolatile(String delta) {
    return 'Herêma guherbar · di saeta dawî de pestoy $delta tor heng kir';
  }

  @override
  String get routerGroupsHeader => 'Routerên nêzîk (du-band)';

  @override
  String get routerGroupsInfoBody =>
      'Gava heman router heman SSID li ser ji yek bandê zêdetir weşan dike (mînak 2,4 GHz CH 6 û 5 GHz CH 36), em wan li vir kom dikin da ku tu her du radyoyan bera ya hev bidî. Bişkokek bandê bide ku biçî wê tabê.';

  @override
  String crossBandSiblingHint(String band, String channel, String rating) {
    return 'Heman router li ser $band CH $channel · $rating/10';
  }

  @override
  String get connectedChannelGuideLabel => 'Tu';

  @override
  String get unstableChannelTooltip =>
      'Puanê vê kanalê di rûniştinên dawî de ji 1.5 puanan zêdetir guherî';

  @override
  String get historyHeatmapInfoTitle => 'Nexşeya Germayê Çi ye?';

  @override
  String get historyHeatmapInfoBody =>
      'Her rêz kanalek e û her stûn demek e ku te şopandin kir. Rengê hucreyê puanê wê demê nîşan dide: sor (xirab) → zer (orte) → kesk (zehf baş). Hucreyên vala wateya wê ye ku kanal di wê şopandinê de nediyar bû. Li rêzên temamî kesk bigere — ev ew kanal in ku bi demê re paqij dimînin.';

  @override
  String get clearChannelHistoryTitle => 'Dîroka kanalê paqij bike';

  @override
  String get clearChannelHistoryConfirmBody =>
      'Hemû tomarên puanê kanalê werin jêbirin? Ev nayê vegerandin.';

  @override
  String get deleteAllLabel => 'Hemû jêbibe';

  @override
  String get dualBandSiblingLabel => 'Du-band';

  @override
  String dualBandSiblingBanner(String band, String channel) {
    return 'Weşana $band ya modema te: $channel';
  }

  @override
  String get speedDoctorTagline => 'Çima înternet hêdî ye?';

  @override
  String get evilTwinDetailTitle => 'Bêtira Evil Twin';

  @override
  String get pingStabilizerTitle => 'DNS-a bilez û şopandina pingê';

  @override
  String get pingStabilizerToggleHint => 'Girtî';

  @override
  String get pingStabilizerDrawerLabel => 'DNS-a bilez û ping';

  @override
  String get onboardingLocationEnable => 'Cihê çalak bike';

  @override
  String get onboardingLocationGranted => 'Destûra cihê hat dayîn';

  @override
  String get onboardingAcceptAllHint =>
      'Ji kerema xwe ji bo berdewamiyê hemû şertan bipejirînin';

  @override
  String get onboardingDoneBody =>
      'Torcav li tora te dinêre û tiştekî li ser wê naguherîne. Encamên te li ser vê telefonê dimînin: hesab tune, ewr tune, analîtîk tune. Testên ku tu didî destpêkirin tenê bi xizmetên ku di polîtîkaya nepenîtiyê de hatine binavkirin ve girê didin (mînak servera testa lezê).';

  @override
  String get onboardingAcceptPrefix => 'Min xwend û qebûl kir ';

  @override
  String get onboardingTosLink => 'Mercên xizmetê';

  @override
  String get onboardingAcceptAnd => ' û ';

  @override
  String get onboardingPrivacyLink => 'Siyaseta nepenîtiyê';

  @override
  String get onboardingConfirmPermission =>
      'Ez piştrast dikim ku destûra min ji bo tarandina torên ku ez ê analîz bikim heye.';

  @override
  String get onboardingConfirmAge =>
      'Ez piştrast dikim ku ez 13 salî an mezintir im.';

  @override
  String get appTitle => 'Torcav';

  @override
  String get resetToInferred => 'Vegere hilbijartina xweber';

  @override
  String get securityAlertsTitle => 'Hişyariyên ewlehiyê';

  @override
  String get markAllRead => 'Hemûyan wek xwendî nîşan bike';

  @override
  String get clearAll => 'Hemûyan pak bike';

  @override
  String get allSystemsClear => 'Hişyariya nû tune';

  @override
  String get heuristicDetectionNote =>
      'Tespîtkirina sezgirî — ne êrîşek piştrastkirî ye. Di hawîrdorên qelebalix de dibe ku encamên çewt derkevin.';

  @override
  String get markAsRead => 'Wek xwendî nîşan bike';

  @override
  String get eventTypeRogueAp => 'AP xirab';

  @override
  String get eventTypeEvilTwin => 'Evil Twin';

  @override
  String get eventTypeDeauthAttack => 'Êrişa deauth';

  @override
  String get eventTypeEncryptionWeakened => 'Şîfrekirin lawaz bû';

  @override
  String get eventTypeDeauthBurst => 'Pelîstoka deauth';

  @override
  String get eventTypeCaptivePortal => 'Portala girtî';

  @override
  String get eventTypeUnsupported => 'Nayê piştgirikirin';

  @override
  String get eventTypeArpSpoofing => 'Xapandina ARP';

  @override
  String get eventTypeDnsHijacking => 'Revandina DNS';

  @override
  String deepScanSuppressed(String context) {
    return 'Tarandina kûr hat rawestandin — hûn bi torek $context ve girêdayî ne. Ji bo derbaskirinê parastina ewlehiyê di Mîhengan de bigirin.';
  }

  @override
  String get securityAssessmentFailed => 'Nirxandina ewlehiyê şkest';

  @override
  String get retryAnalytics => 'Analîzê dîsa bicehribîne';

  @override
  String get publicContextLabel => 'giştî';

  @override
  String get guestContextLabel => 'mêvan';

  @override
  String get clearScanHistoryTitle => 'Dîroka tarandinê pak bike';

  @override
  String get clearScanHistoryBody =>
      'Hemû tomarên tarandina LAN werin jêbirin? Ev nayê vegerandin.';

  @override
  String get cancelLabel => 'Betal bike';

  @override
  String get networkAuditConsentTitle => 'Cîhazên li ser tora xwe bibîne';

  @override
  String get networkAuditConsentDesc =>
      'Torcav ji bo dîtina kîjan cîhaz bersiv didin, bi kurtî li her navnîşana tora te ya herêmî dixe. Hin modem an amûrên ewlehiyê dibe ku vê seyrûseferê bibînin.';

  @override
  String get consentScanNodes =>
      'Cîhazên ku li ser Wi-Fi ya te bersiv didin rêz dike';

  @override
  String get consentFingerprint =>
      'Cureyê her cîhazê ji tiştên ku ew li ser xwe parve dike texmîn dike';

  @override
  String get consentIdentifyVulns =>
      'Cîhazên bi xizmetên ku divê ne vekirî bin nîşan dide';

  @override
  String get consentConfirmAuth =>
      'Tenê torên ku yên te ne an destûra te heye kontrol bikî bitarîne';

  @override
  String get iUnderstand => 'Fêm kirim';

  @override
  String get iosLanDiscoveryLimited =>
      'iOS: Vedîtina LAN sînordar e. Gerîna mDNS û gihîştina tabloya ARP dibe ku ji hêla OSê ve were sînorkirin.';

  @override
  String get androidLanVendorLimited =>
      'Android gihîştina MAC ya LAN sînordar dike. Navên hilberîner dibe ku tenê ji bo router/dergehê xuya bibin; cîhazên din bi IP, hostname û xizmetan têne naskirin dema gengaz be.';

  @override
  String get vendorUnavailableAndroid =>
      'Hilberîner tune: Android navnîşana MAC ya LAN ya vê cîhazê ji sepanan re eşkere nake.';

  @override
  String speedDoctorDataCostKnown(int megabytes) {
    return 'Nêzîkî $megabytes MB dane bi kar tîne.';
  }

  @override
  String speedDoctorDataCostUnknown(int megabytes) {
    return 'Dane bi kar tîne: li ser xeteke 100 Mbps nêzîkî $megabytes MB.';
  }

  @override
  String get evidenceLabel => 'Delîl';

  @override
  String get runAgain => 'Dîsa bimeşîne';

  @override
  String get aboutSpeedDoctorTitle => 'Derbarê vê pîvanê de';

  @override
  String get sdAboutWhatTitle => 'Ev çi ye?';

  @override
  String get sdAboutWhatBody =>
      'Teşhîseke bi yek-tikandinê ku astengiya muhtemel di navbera we û înternetê de dibîne — bêyî ku hûn hejmaran li ser ekranên cûda bidin ber hev.';

  @override
  String get sdAboutHowTitle => 'Ew çawa dixebite?';

  @override
  String get sdAboutHowBody =>
      'Pênc testên kurt bi dawî ve têne meşandin û encam bi armancên weşandî têne berhevdan:';

  @override
  String get sdAboutHowBullet1 =>
      'Sînyal — RSSI ji xala gihîştinê ya girêdayî dixwîne.';

  @override
  String get sdAboutHowBullet2 =>
      'Kanal — kanala we li hember APên cîran dinirxîne.';

  @override
  String get sdAboutHowBullet3 =>
      'Lez — testek dahatin/derketin a rastîn li dijî Cloudflare dimeşîne.';

  @override
  String get sdAboutHowBullet4 =>
      'Bufferbloat — gecikîna di bin barê de dipîve (Waveform A–F).';

  @override
  String get sdAboutHowBullet5 =>
      'DNS — resolverên giştî bi ya niha ya we re berhev dike.';

  @override
  String get sdAboutCategoriesTitle => 'Kategorî çi wateyê didin?';

  @override
  String get sdAboutCategoriesBullet1 =>
      'Sînyala Lawaz — dûrî û dîwar girêdana Wi-Fi dixin moda hêdî.';

  @override
  String get sdAboutCategoriesBullet2 =>
      'Kanala Qelebalix — APên cîran ên li ser heman kanalê dema hewayê ya we dixwin.';

  @override
  String get sdAboutCategoriesBullet3 =>
      'Bufferbloat — dema girêdan bi tevahî bar be gecikîn zêde dibe; bang û lîstik zehmet dibin.';

  @override
  String get sdAboutCategoriesBullet4 =>
      'ISP Hêdî — Wi-Fi baş e lê pîlana we / jorîn asta jorîn e.';

  @override
  String get sdAboutCategoriesBullet5 =>
      'DNS Hêdî — rûpel hêdî tên barkirin ji ber ku lêgerîna navan pir dem digire.';

  @override
  String get sdAboutEstimateTitle => 'Derbarê texmîna zêdebûna lezê';

  @override
  String get sdAboutEstimateBody =>
      'Her dîtin zêdebûneke texmînî ya bi hişyarî nîşan dide — tiştê ku hûn dikarin piştî sererastkirinê rasteqîn hêvî bikin. Ev sînorekî jêrîn e, ne garantî ye, û bi şert û mercên testê ve girêdayî ye.';

  @override
  String get diagnosisFailed => 'Teşhîs biserneket';

  @override
  String get settingsIncludeHiddenDesc =>
      'Bi çalakî li SSIDên veşartî digere. Bi xwerû girtî ye — tenê li ser torên xwe çalak bikin.';

  @override
  String get autoScanLabel => 'Tarandina xweber';

  @override
  String autoScanDesc(int seconds) {
    return 'Her ${seconds}s bi xweber taranekê dubare bike';
  }

  @override
  String get deepScanLabel => 'Tarandina kûr';

  @override
  String get deepScanDesc =>
      'Girtina banner + analîza eşkerebûnê. Tenê li ser torên ku destûra we ya testkirinê heye çalak bikin.';

  @override
  String get restrictDeepScanPublicLabel =>
      'Tarandina Kûr li Wi-Fi ya Giştî Sînordar Bike';

  @override
  String get restrictDeepScanPublicDesc =>
      'Dema bi torek giştî an mêvan ve girêdayî ne, taqîbê çalak rawestîne. Tê pêşniyarkirin — tarandinên çalak li ser torên ku ne yên we ne rîska sereke ya hiqûqî ne.';

  @override
  String get backgroundMonitoringLabel => 'Dema sepan girtî be bişopîne';

  @override
  String get backgroundMonitoringDesc =>
      'Nêzîkî her 30 deqeyan carekê dinêre, heke înternet qut bibe agahdar dike. Android dikare ji bo pîlê dereng bixe.';

  @override
  String get portScanTimeoutLabel => 'Dema Rawestandinê ya Tarandina Portê';

  @override
  String get privacyAndDataLabel => 'Daneyên te';

  @override
  String get dataRetentionLabel => 'Dîrokê biparêze';

  @override
  String get replayOnboardingLabel => 'Danasînê dîsa nîşan bide';

  @override
  String get wipeAllDataLabel => 'Hemû daneyên min jê bibe';

  @override
  String get legalDisclaimerBody =>
      'This application performs network observation and authorized LAN discovery. Active probing is strictly limited to service identification and security assessment. No brute-force authentication, frame injection, deauthentication packets, ARP poisoning, or credential harvesting are performed.\n\nUse of this application on networks you do not own or are not authorized to test may violate applicable laws (TCK 243/244, EU Directive 2013/40, CFAA). The user is solely responsible for ensuring lawful use.\n\nBu uygulama ağ gözlemi ve yetkili LAN keşfi gerçekleştirir. Aktif sorgulama yalnızca servis tanımlama ve güvenlik değerlendirmesi ile sınırlıdır. Yetkisiz ağlarda kullanım TCK 243/244 kapsamında suç teşkil edebilir.';

  @override
  String get enableDeepScanTitle => 'Tarandina kûr çalak bike?';

  @override
  String get enableDeepScanBody =>
      'Tarandina kûr girtina banner û analîza eşkerebûna xizmetê pêk tîne. Ev mod tenê divê li ser torên xwedî we an torên ku destûra we ya eşkere ya testkirinê heye were bikaranîn.\n\nBerdewamkirin li ser torên bêdestûr dibe ku qanûnên li ser bandê binpê bike.';

  @override
  String get wifiScanPermissionTitle => 'Destûra tarandina Wi-Fi';

  @override
  String get wifiScanPermissionDesc =>
      'Ji bo vedîtina torên Wi-Fi yên nêzîk û analîzkirina hêza sînyalê, Torcavê pêwîstiya gihîştina Cih heye. Ev pêwîstiyeke pergala Android ji bo tarandina Wi-Fi ye.';

  @override
  String get consentScanSsids => 'SSIDên Wi-Fi yên nêzîk bitarîne';

  @override
  String get consentAnalyzeSignal =>
      'Kalîteya sînyal û tevliheviyê analîz bike';

  @override
  String get consentNoTracking => 'Torcav qet cihê we naşopîne an parve nake';

  @override
  String get continueLabel => 'Berdewam';

  @override
  String get clearWifiHistoryBody =>
      'Hemû danişînên tarandina Wi-Fi yên tomarkirî werin jêbirin? Ev nayê vegerandin.';

  @override
  String get cachedResultsWarning =>
      'Ev lîste hinekî kevn e. Android rê nade şopandina pir caran; piştî 30 çirkeyan nû bike.';

  @override
  String get enableDeepScanBodyWifi =>
      'Tarandina Kûr girtina banner û analîza eşkerebûnê pêk tîne. Tenê li ser torên ku destûra we ya tarandinê heye bikar bînin. Bikaranîna bêdestûr dibe ku TCK 243/244 û qanûnên wek wê binpê bike.';

  @override
  String get iAmAuthorized => 'Destûra min heye';

  @override
  String get iosWifiScanLimited =>
      'iOS: Encamên tarandina Wi-Fi ji hêla APIyên Apple ve sînordar in. Destpêkirina tarandina çalak û hin hûrgiliyên torê ne berdest in.';

  @override
  String get allCategoriesLabel => 'Hemû kategorî (yek pakêt)';

  @override
  String get autoLabel => 'Xweber';

  @override
  String get dismissLabel => 'Bigire';

  @override
  String get applyLabel => 'Bicîh bîne';

  @override
  String get openSettingsLabel => 'Mîhengan veke';

  @override
  String get privacyPolicyTitle => 'Siyaseta nepenîtiyê';

  @override
  String get encryptionAndConfigTitle => 'Şîfrekirin & mîheng';

  @override
  String get environmentScanTitle => 'Tarandina hawîrdorê';

  @override
  String get dnsTestFailedTitle => 'Testa DNS biserneket';

  @override
  String get dnsTestFailedDesc =>
      'Nikarî bigihîje serverên testa DNS. Girêdana xwe kontrol bikin.';

  @override
  String get dnsHijackingDetectedTitle => 'Revandina DNS hat dîtin';

  @override
  String get dnsHijackingDetectedDesc =>
      'Bersivên DNS ber bi serverek nediyar ve têne zivirandin. Ev dibe ku nîşana êrîşeke man-in-the-middle an destwerdana ISP be.';

  @override
  String get dnsConfigWarningTitle => 'Hişyariya mîhengên DNS';

  @override
  String get dnsConfigWarningDesc =>
      'Mîhengên DNS pirsgirêkên gengaz hene ku dikarin bandorê li nepenîtî an ewlehiyê bikin.';

  @override
  String get noIssuesDetected => 'Tu pirsgirêk nehat dîtin';

  @override
  String get retryInternetConnection =>
      'Dema bi înternetê ve girêdayî bin dîsa biceribînin.';

  @override
  String get dnsHijackingRecommendation =>
      'Yekser biçin ser VPNê. Pirsên DNS ya we têne destwerdan.';

  @override
  String get dnsConfigRecommendation =>
      'Mîhengên DNS xwe binirxînin û dabînkerekî DNS ya li ser nepenîtiyê hûr dibe bihesibînin.';

  @override
  String openNetworksNearbyTitle(int count) {
    return '$count torên vekirî li nêzîk';
  }

  @override
  String openNetworksNearbyDesc(int count) {
    return '$count tor(ên) neşîfrekirî di rêzê de hatin dîtin. Torên vekirî bi hêsanî têne guhdarîkirin.';
  }

  @override
  String wpsEnabledNearbyTitle(int count) {
    return '$count tor bi WPS çalak';
  }

  @override
  String wpsEnabledNearbyDesc(int count) {
    return 'WPS li ser $count torên nêzîk vekirî ye. Li cihê ku rûter rêbaza PIN destûr dide, PIN dikare were texmînkirin û şîfre were derbaskirin.';
  }

  @override
  String get wpsRecommendation =>
      'WPS li ser routera xwe neçalak bikin. Heke ev ne torên we ne, bala xwe bidin ku APên nêzîk dibe kêmtir ewle bin.';

  @override
  String get renderingErrorTitle => 'Çewtiya renderkirinê';

  @override
  String get renderingErrorBody =>
      'Dema ev rûpel dihat çêkirin çewtiyek çêbû. Ji kerema xwe sepanê ji nû ve bide destpêkirin.';

  @override
  String get dbHealedNotice =>
      'Hin daneyên we ji bo çareserkirina pirsgirêkek bîranînê hatin sifirkirin. Heke pêwîst be, torên xwe yên pêbawer ji nû ve mîheng bikin.';

  @override
  String get pingStabilizerConsentTitle => 'DNS-a bilez veke';

  @override
  String get pingStabilizerConsentDesc =>
      'Li ser telefona te girêdaneke VPN ya herêmî tê avakirin. Lêpirsînên DNS ên sîstemê bi wê ve diçin pêşkêşkerê DNS ê ku tu hildibijêrî, û Torcav derengiyê bi lêpirsînên DNS ên biçûk dipîve. Ew trafîka lîstik an axaftinê bilez nake û pêş naxe.';

  @override
  String get pingStabilizerConsentRouting =>
      'Lêpirsînên te yên DNS diçin pêşkêşkerê ku tu hildibijêrî (wek Cloudflare 1.1.1.1); ew navên ku tu dipirsî û navnîşana IP ya te dibîne. Pêşkêşkera Torcav bi xwe tune û tiştek nayê tomarkirin.';

  @override
  String get pingStabilizerConsentDns =>
      'Tenê lêpirsînên DNS dikevin tunelê; trafîka web, lîstik û axaftinê nakeve tunelê û riya xwe ya asayî dişopîne.';

  @override
  String get pingStabilizerConsentControl =>
      'Tu dikarî tunelê her gav ji vê ekranê an ji agahdariyê rawestînî.';

  @override
  String get pingStabilizerConsentAction => 'Dest pê bike';

  @override
  String get appTitleLong => 'Torcav analîzkerê Wi-Fi';

  @override
  String get tosTitle => 'Mercên xizmetê';

  @override
  String get tosAcceptanceTitle => '1. qebûlkirin';

  @override
  String get tosAcceptanceBody =>
      'Bi gihîştin an bikaranîna Torcavê, hûn qebûl dikin ku bi van Mercan ve girêdayî bin. Heke qebûl nakin, divê hûn tavilê bikaranîna Sepanê rawestînin.';

  @override
  String get tosAuthorizedTestingTitle => '2. tenê testa bi destûr';

  @override
  String get tosAuthorizedTestingBody =>
      'Hûn beyan û garantî dikin ku hûn ê Sepanê tenê ji bo analîzkirina torên û cîhazên xwedî we an yên ku destûra we ya eşkere û nivîskî ya testkirinê heye bikar bînin. Gihîştina bêdestûr a torê tam qedexe ye û dibe ku li welatê we neqanûnî be.';

  @override
  String get tosDisclaimerTitle => '3. redkirina garantiyan';

  @override
  String get tosDisclaimerBody =>
      'Sepan \"wek e\" û \"wek berdest e\" tê pêşkêşkirin. Em garantî nakin ku Sepan hemû qelsiyên ewlehiyê nas bike an encamên wê %100 rast bin. Bikaranîn bi rîska we ye.';

  @override
  String get tosLiabilityTitle => '4. sînorkirina berpirsiyariyê';

  @override
  String get tosLiabilityBody =>
      'Bi ti awayî pêşdebir berpirsiyar nabin ji bo zirarên (di nav de, lê bêyî sînorkirin, zirara windakirina daneyan an qezencê, an navberdana karsaziyê) ku ji bikaranîn an nekaranîna Sepanê derdikevin.';

  @override
  String get tosModificationsTitle => '5. guherîn';

  @override
  String get tosModificationsBody =>
      'Em mafê xwe diparêzin ku van mercan her dem biguherînin. Berdewamkirina bikaranîna Sepanê piştî guherînan tê wateya qebûlkirina mercên nû.';

  @override
  String get tosLastUpdated => 'Dawî hat nûvekirin: Nîsan 2026';

  @override
  String get legalNoticeTitle => 'Agahdariya hiqûqî';

  @override
  String get legalNoticeBody =>
      'Ev sepan amûrek teftîşa ewlehiyê ye. Bikaranîna xerab a vê nermalavê ji bo gihîştin an şopandina torên bêdestûr tam qedexe ye.';

  @override
  String get privacyTitle => 'Siyaseta nepenîtiyê';

  @override
  String get privacyIntro =>
      'Torcav li ser prensîba \"Nepenîtî wek Standard\" hatiye avakirin. Hema hemû bayt li ser cîhaza we dimîne — ti hesab, ti senkronîzasyona cloud, ti analytics, ti reklam. Çend taybetmendî bi endpointên teknîkî yên giştî ve girêdayî ne (Cloudflare, proba portala girtî ya Google, resolverên DNS yên giştî, pêşkêşkerên STUN ên Google) — ew tenê IP ya we dibînin, qet nasnavekî hundirîn ê Torcavê na. Hûn dikarin bi yek tikandinê hemû tomarên hilanîbûyî jê bibin.';

  @override
  String get privacyViewFullGithub => 'Siyaseta tevahî li ser GitHubê bibîne';

  @override
  String get privacyFullPolicyDesc =>
      'Lîsteya kartan a li jêr kurteyek e. Siyaseta kanonîk, bi formata KVKK + GDPR, li github.io tê hostkirin.';

  @override
  String get privacyResponsibleTitle => 'Kî berpirsiyar e';

  @override
  String get privacyIndividualDev => 'Pêşdebirê takekesî';

  @override
  String privacyDevBody(String email) {
    return 'Torcav ji hêla pêşdebirekî takekesî (Halil İbrahim Avşar) ve tê xebitandin, ne ji hêla şîrketek tomarkirî ve. Hûn dikarin rasterast bi kontrolkerê daneyan re bi $email re têkilî daynin.';
  }

  @override
  String get privacyDataCollectionTitle => 'Berhevkirin û bikaranîna daneyan';

  @override
  String get privacyWifiAnalysisTitle => 'Analîza Wi-Fi û Torê';

  @override
  String get privacyWifiAnalysisBody =>
      'Metadaneyên SSID/BSSID/RSSI yên nêzîk û nîşanên ewlehiyê (WPA2/WPA3/WPS/PMF) ji API ya tarandina pergalê têne xwendin. Ev dane li databaseyeke SQLite ya herêmî û şîfrekirî dimîne. Qet nayê barkirin.';

  @override
  String get privacyLanInventoryTitle => 'Envantera cîhazên LAN';

  @override
  String get privacyLanInventoryBody =>
      'Dema hûn taranekê LAN bimeşînin, sepan IP/MAC/hostname/hilberîner/portên vekirî yên cîhazên li ser heman torê berhev dike. Ev dibe ku cîhazên aliyên sêyem tê de hebin — anonîmkirin ji bo eksporê bi xwerû çalak e.';

  @override
  String get privacyLocationTitle => 'Destûra cih (tenê Wi-Fi)';

  @override
  String get privacyLocationBody =>
      'Android ji bo çalakkirina tarandina Wi-Fi destûra cih hewce dike. Torcav wê tenê ji bo vê armancê bikar tîne — em koordînatên GPS naxwînin û tevgerê naşopînin. Dema sepan girtî ye cih nayê bikaranîn.';

  @override
  String get privacySensorsTitle => 'Senzor û Nexşeya Germahiyê';

  @override
  String get privacySensorsBody =>
      'Nexşeya sînyalê sensorên tevgerê û pûsulayê bi kar tîne da ku bişopîne tu di malê de çawa dimeşî. Ne kamera ne jî GPS tê bikaranîn.';

  @override
  String get privacyAiTitle => 'AI / dabeşkirina herêmî';

  @override
  String get privacyAiBody =>
      'Naskirina cureya cîhazê modelek ONNX ya herêmî bikar tîne. Ti daneyên taybet an hilberîner ji cîhazê dernakevin.';

  @override
  String get privacyExternalEndpointsTitle => 'Endpointên derveyî';

  @override
  String get privacyCloudflareTitle => 'Testa Lezê ya Cloudflare';

  @override
  String get privacyCloudflareBody =>
      '“Bipîve û baştir bike” û rûpela testa lezê 10 çirke daxistin û 10 çirke barkirin li hember speed.cloudflare.com dikin; dana ku tê bikaranîn bi leza xeta we re zêde dibe (li ser 100 Mbps nêzîkî 250 MB, li ser xeteke gigabit çend qat zêdetir). Cloudflare IP-ya we dibîne — tu nasnavê Torcav an telemetrî nayê zêdekirin.';

  @override
  String get privacyDnsProbesTitle => 'Probên DNS yên Giştî';

  @override
  String get privacyDnsProbesBody =>
      'Ji bo berawirdkirina DNS, google.com ji 1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS û AdGuard tê pirsîn (bê nasnameya bikarhêner). Testa DNS van navan jî ji çareserkerê te dipirse: google.com û cloudflare.com, whoami.akamai.net (kî bersiv dide), dnssec-failed.org ku bi qestî xelet hatiye îmzekirin (testa DNSSEC) û navekî tesadufî yê tune (testa desteserkirinê). Kontrola paşperdeyê 1.1.1.1 tenê dema DNS ya modemê bersiv nade dipirse. Dema sabîtkerê pingê vekirî ye, lêpirsîn diçin pêşkêşkara ku te hilbijartiye; dereng bi lêpirsînên cloudflare.com tê pîvan.';

  @override
  String get privacyCaptivePortalTitle => 'Proba portala girtî';

  @override
  String get privacyCaptivePortalBody =>
      'connectivitycheck.gstatic.com daxwazeke sade distîne da ku portalên girtî bibîne — heman prob e ku Android bi xwe dimeşîne. Dema ku şopandina paşxanê vekirî be, sepan wê nêzîkî her 30 deqîqeyan dubare dike da ku bibîne ka Wi-Fi digihîje înternetê an na.';

  @override
  String get privacyBreachCheckTitle =>
      'Kontrola derketina şîfreyê (Have I Been Pwned)';

  @override
  String get privacyBreachCheckBody =>
      'Kontrola derketinê bi k-anonîmiyê api.pwnedpasswords.com dipirse: şîfre li ser vê cîhazê dibe hasheke SHA-1 û tenê 5 tîpên pêşîn ên hashê tên şandin. Şîfreya tevahî an hasha tevahî tu carî ji telefonê dernakeve; tiştek nayê tomarkirin.';

  @override
  String get privacyNoTrackersTitle => 'Ti analytics, ti şopîner, ti reklam';

  @override
  String get privacyNoTrackersBody =>
      'Di v1.0 de sifir SDKên analytics, sifir IDên reklamê, sifir xizmetên raporkirina qezayê hene. Em dema destpêkirina sepanê têkiliyê danayin.';

  @override
  String get privacyRetentionTitle => 'Hilanîn û jêbirin';

  @override
  String get privacyConfigRetentionTitle => 'Hilanîna mîhengbar';

  @override
  String get privacyConfigRetentionBody =>
      'Sazkarî → Nihêniya rê dide te ku pencereyên hilgirtinê (7-365 roj) ji bo dîroka şopandinê, testên lezê (bi tomarên teşhîsê re) û bûyerên ewlehiyê saz bikî. Ya berdest 30 roj e. Tomarên kevntir bixweber tên jêbirin.';

  @override
  String get privacyWipeLocalDataTitle => 'Hemû daneyên herêmî jê bibe';

  @override
  String get privacyWipeLocalDataBody =>
      'Bi yek tikandinê di Mîheng → Nepenîtî de hemû tomarên hilanîbûyî têne pakkirin: taran, cîhaz, bûyerên ewlehiyê, danişînên nexşeya germahiyê, dîroka LAN, eksport. Nayê vegerandin.';

  @override
  String get privacyRightsTitle => 'Mafên we';

  @override
  String get privacyKvkkGdprTitle => 'KVKK (Tirkiye) + GDPR (EU/EEA)';

  @override
  String privacyRightsBody(String email) {
    return 'Hûn dikarin daxwaza gihîştin, sererastkirin, jêbirin, an veguhastina daneyên xwe bikin. Ji bo jêbirinê, bişkoja Hemûyan Pak Bike ya di sepanê de rêya herî zû ye. Ji bo daxwazên din, $email e-name bişînin — em di 30 rojan de bersivê didin.';
  }

  @override
  String get privacyChildrenTitle => 'Nepenîtiya zarokan';

  @override
  String get privacyChildrenBody =>
      'Torcav ne ji bo bikarhênerên di bin 13 salî de ye û texmîn dike bikarhêner bes mezin e ku berpirsiyariya torê ya têne tarandin hilgire.';

  @override
  String get privacyAuthorisedUseTitle => 'Tenê Bikaranîna bi Destûr';

  @override
  String get privacyAuthorisedUseBody =>
      'Torcavê li ser torên xwedî we an yên ku destûra we ya eşkere ya tarandinê heye bikar bînin. Vedîtina LAN ya çalak û tarandina portê li ser torên ku ne yên we ne dibe ku qanûnên Tirk, EU, û US binpê bike.';

  @override
  String get privacyContactLabel => 'Têkilî';

  @override
  String get privacyEffectiveDate =>
      'Ji 30.12.2026 ve derbasdar • Guhertoya 1.0';

  @override
  String get hardeningTitle => 'Tundkirina routerê';

  @override
  String get hardeningMarkDone => 'Wek qediyayî nîşan bike';

  @override
  String get hardeningOpenAdmin => 'Panela admin veke';

  @override
  String get hardeningStepsTitle => 'Gavên çalakiyê';

  @override
  String get hardeningMenuHintsTitle => 'Navên menuyê yên adetî';

  @override
  String get hardeningCriticalBadge => 'Kirîtîk';

  @override
  String get hardeningChangeAdminPasswordTitle =>
      'Şîfreya admin a routerê biguherîne';

  @override
  String get hardeningChangeAdminPasswordBody =>
      'Nasnameyên admin ên standard (admin/admin, admin/password) bi giştî hatine belgekirin. Her kesê li Wi-Fiya we dikare panela admin veke û mîhengan ji nû ve binivîse — DNS bidize, tîrafîkê bizivirîne, we asteng bike.';

  @override
  String get hardeningChangeAdminPasswordStep1 =>
      'Li bişkoja mezin a VEKIRINA PANELA ADMIN a li serê vê rûpelê bitikînin. Browsera we rûpela têketina routerê vedike.';

  @override
  String get hardeningChangeAdminPasswordStep2 =>
      'Têkevin. Heke we neguherandiye, \"admin\" wek navê bikarhêner û \"admin\" an \"password\" wek şîfre biceribînin.';

  @override
  String get hardeningChangeAdminPasswordStep3 =>
      'Menuyek bi navê \"Administration\", \"System\", \"Maintenance\" an \"Account\" bibînin.';

  @override
  String get hardeningChangeAdminPasswordStep4 =>
      'Di wê menuyê de li \"Login password\", \"Admin password\" an \"Change password\" bigerin.';

  @override
  String get hardeningChangeAdminPasswordStep5 =>
      'Şîfreyeke NÛ hilbijêrin — bi kêmî 12 tîp, tevlihevî ya tîpên mezin, biçûk, hejmar û sembolekî.';

  @override
  String get hardeningChangeAdminPasswordStep6 =>
      'Tomar bike / Bicîh bîne. Dibe ku router ~30 saniyeyan ji nû ve dest pê bike.';

  @override
  String get hardeningChangeAdminPasswordStep7 =>
      'Şîfreya nû li cihekî ewle binivîsin.';

  @override
  String get hardeningChangeAdminPasswordStep8 =>
      'Piştî tomarkirinê, vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningUseWpa3OrWpa2AesTitle =>
      'WPA3 bikar bînin, li WPA2-AES vegerin';

  @override
  String get hardeningUseWpa3OrWpa2AesBody =>
      'WPA3 standarda şîfrekirina Wi-Fi ya nûjen e. WPA/TKIP û WEP di çend deqeyan de têne şikandin.';

  @override
  String get hardeningDisableWpsTitle => 'WPS neçalak bike';

  @override
  String get hardeningDisableWpsBody =>
      'Heke rêbaza PIN ya WPS vekirî be, êrîşkar dikare PIN biceribîne û bigihîje şîfreya te. Wê bigire.';

  @override
  String get hardeningEnablePmfTitle => 'PMF / 802.11w çalak bike';

  @override
  String get hardeningEnablePmfBody =>
      'Çarçoveyên Rêveberiyê yên Parastî pêşî li êrîşkaran digirin ku cîhazên we ji torê derxin.';

  @override
  String get hardeningEnableGuestNetworkTitle => 'Torek mêvan çalak bike';

  @override
  String get hardeningEnableGuestNetworkBody =>
      'SSIDek duyem ji bo mêvan û cîhazên IoT torê we ya taybet ewle dihêle.';

  @override
  String get hardeningDisableRemoteAdminTitle =>
      'Admin a dûr / WAN neçalak bike';

  @override
  String get hardeningDisableRemoteAdminBody =>
      'Heke panela admin ji înternetê were gihîştin, her kes dikare şîfreyên standard biceribîne.';

  @override
  String get hardeningUpdateFirmwareTitle => 'Firmware nû bike';

  @override
  String get hardeningUpdateFirmwareBody =>
      'Piraniya routerên malê qelsiyên ewlehiyê yên naskirî hene ku hilberîner bêdeng sererast dikin.';

  @override
  String get hardeningStrongPassphraseTitle =>
      'Şîfreyeke Wi-Fi ya bihêz bikar bînin';

  @override
  String get hardeningStrongPassphraseBody =>
      '12+ tîp, tevlihevî ya mezin/biçûk, tu carî ji xizmetek din venegerandî.';

  @override
  String gatewayCopyError(String ip) {
    return 'Browser bixweber venebû. IP ya dergehê $ip hate kopîkirin — wê li şerîdê navnîşanê ya browsera xwe pêve bikin.';
  }

  @override
  String gatewayCopied(String ip) {
    return 'IP ya dergehê $ip li clipboardê hate kopîkirin.';
  }

  @override
  String get hardeningConnectWifiHint =>
      'Ji bo şopandina pêşketinê li gorî her routerê bi Wi-Fiya xwe ya malê ve girê bidin. Lîsteya kontrolê bêyî girêdanê jî dixebite.';

  @override
  String get progressLabel => 'Pêşketin';

  @override
  String get tapToCopy => 'ji bo kopîkirinê bitikîne';

  @override
  String get hardeningOpenAdminDesc =>
      'Rûpela têketina routerê di browserê de veke';

  @override
  String get hardeningConnectWifiRequired => 'Pêşî bi Wi-Fiyê ve girê bidin';

  @override
  String get hardeningGatewayHintDisconnected =>
      'Gava girêdayî bin, IP ya dergehê li jorê xuya dibe û bişkok browsera we vedike.';

  @override
  String get hardeningGatewayHintConnected =>
      'Venabe? Li IP ya dergehê ya li jorê bitikînin da ku wê kopî bikin, paşê li şerîdê navnîşanê ya browsera xwe pêve bikin (Chrome, Firefox, hwd.).';

  @override
  String get whyThisMattersLabel => 'Ev çima girîng e';

  @override
  String get markAsTodoLabel => 'Wek karê mayî nîşan bike';

  @override
  String get vpnRecommendation =>
      'Dema bi torên nenas an bêbawer ve girêdayî dibin, VPNeke bawer bikar bînin.';

  @override
  String get exportLocalDataTitle => 'Hemû tomarên li ser telefonê';

  @override
  String get exportLocalDataDesc =>
      'Daneyên we li ser vê cîhazê, di destê we de. Kategoriyekê hilbijêrin û wek JSON parve bikin an tomar bikin.';

  @override
  String get exportCategoryLabel => 'Kategorî';

  @override
  String get exportFormatLabel => 'Format';

  @override
  String get jsonExportLabel => 'JSON — tevahî, ji hêla makîneyê ve tê xwendin';

  @override
  String get csvExportLabel => 'CSV — di Excel/Sheets de vedibe';

  @override
  String get csvSingleCategoryOnlyLabel => 'CSV — tenê yek kategorî';

  @override
  String get htmlExportLabel => 'HTML — di browserê de tê dîtin';

  @override
  String get anonymizeIdentifiersLabel => 'Nasnavan anonîm bike';

  @override
  String get anonymizeIdentifiersDesc =>
      '3 oktetên dawî yên BSSID/MAC veşêre, SSID û hostname jê bibe.';

  @override
  String get noIdentifiersToMaskDesc =>
      'Vê kategoriyê nasnavên ku werin veşartin tune.';

  @override
  String get exportingLabel => 'Tê eksportkirin…';

  @override
  String exportAsLabel(String format) {
    return 'WEK $format EKSPORT BIKE';
  }

  @override
  String get exportPrivacyNote =>
      'Heta ku hûn parve bikin li ser cîhaza we dimîne. Tiştek ji serverekê re nayê şandin.';

  @override
  String get categoryWifiScanHistory => 'Dîroka tarandina Wi-Fi';

  @override
  String get categorySpeedTestResults => 'Encamên testa lezê';

  @override
  String get categorySecurityEvents => 'Bûyerên ewlehiyê';

  @override
  String get categoryKnownAndTrustedNetworks => 'Torên naskirî + bawer';

  @override
  String get categoryChannelRatingsHistory => 'Dîroka nirxandina kanalan';

  @override
  String get categoryHeatmapSessions => 'Danişînên nexşeya germahiyê';

  @override
  String get categoryLanScanLatest => 'Tarandina LAN (ya dawî)';

  @override
  String get categoryDeviceLabelOverrides => 'Veguherandinên etîketa cîhazan';

  @override
  String get categoryPinnedNetworks => 'Torên pêvekirî';

  @override
  String get categoryScoreHistory => 'Dîroka xala ewlehiyê';

  @override
  String get categoryNetworkContextOverrides => 'Veguherandinên çarçoveya torê';

  @override
  String get categoryRouterHardeningProgress => 'Pêşketina tundkirina routerê';

  @override
  String get macRandomizedLabel => 'MAC rasthatî';

  @override
  String get notificationsBlockedTitle => 'Agahdarî têne astengkirin';

  @override
  String get notificationsBlockedDesc =>
      'HUD ya pingê ya zindî di şerîda agahdariyê de dijî. Bêyî agahdarî hûn nikarin dema lîstinê pingê bibînin. Li ser MIUI/Xiaomi, herwiha \"Li ser ekrana girtî nîşan bide\" û \"Agahdariyên gemarî\" jî çalak bikin.';

  @override
  String get liveLatencyLabel => 'Gecikîna zindî';

  @override
  String get latencyStatLabel => 'Gecikîn';

  @override
  String get jitterStatLabel => 'Jitter';

  @override
  String get lossStatLabel => 'Windabûn';

  @override
  String baselineLatencyLabel(String ms) {
    return 'Bingeh (berî tunelê): $ms ms';
  }

  @override
  String jitterThresholdLabel(String ms) {
    return 'Asta hişyariya jitterê: $ms ms';
  }

  @override
  String get dnsLabel => 'DNS';

  @override
  String get notNowLabel => 'Niha na';

  @override
  String get newNetworkLabel => '+ Nû';

  @override
  String get goneNetworkLabel => 'Çûye';

  @override
  String get hiddenNetworkLabel => '[Veşartî]';

  @override
  String get randomizedMacDetectedLabel => 'MAC ya Rasthatî Hat Dîtin';

  @override
  String get howPingStabilizerWorksTitle => 'DNS-a bilez çawa dixebite';

  @override
  String get stabilizerExplainerSubtitle =>
      'Li ser cîhaza te dixebite; tenê DNS diguherîne û girêdana te dişopîne.';

  @override
  String get whatItDoesTitle => 'Ew çi dike';

  @override
  String get whatItDoesBullet1 =>
      'Li ser telefona te girêdaneke VPN ya herêmî ava dike. Tenê lêpirsînên DNS ên sîstemê dikevinê; trafîka din nakeve û tiştek di ser pêşkêşkereke Torcav re derbas nabe.';

  @override
  String get whatItDoesBullet2 =>
      'Lêpirsînên DNS dişîne pêşkêşkerê ku tu hildibijêrî. Dema hilbijartina otomatîk vekirî be (standard) pêşkêşkeran bi rêkûpêk dipîve û dema yek eşkere bileztir be derbasî wî dibe.';

  @override
  String get whatItDoesBullet3 =>
      'Derengî, jitter û windabûna pakêtan dişopîne; dema pirsgirêkek ji çend saniyeyan dirêjtir bajo te hişyar dike û dibêje tu dikarî çi bikî. Dema pirsgirêk derbas bibe hişyarî bi xwe radibe.';

  @override
  String get whatItDoesBullet4 =>
      'Jitter navgîniya nermkirî ya guherîna derengiyê di navbera pîvandinên li pey hev de ye (rêbaza RFC 3550 ya ku sepanên axaftinê bi kar tînin). Pîvandin bi lêpirsînên biçûk ên ji pêşkêşkerê DNS ê hilbijartî re tê kirin; derengiya te ya ji pêşkêşkera lîstikê re dikare cuda be.';

  @override
  String get whatItDoesNotTitle => 'Ew çi NAKE';

  @override
  String get whatItDoesNotBullet1 =>
      'Ew nikare rêya ISPya we ber bi servera lîstikê ve fîzîkî kurttir bike — ti sepana li ser cîhazê nikare vê bike.';

  @override
  String get whatItDoesNotBullet2 =>
      'Ew şûna xizmetek VPN/relay ya dravdayî wek ExitLag an WTFast nagire (ew ji serverên xwe derbas dibin; ev tenê herêmî ye).';

  @override
  String get whatItDoesNotBullet3 =>
      'Ew trafîka sepanên din pêşîn nake û nîşan nake (QoS tune): pakêtên lîstik û axaftinê wekî berê diçin.';

  @override
  String get risksAndThingsToKnowTitle =>
      'Rîsk û tiştên ku hûn hewce ne zanibin';

  @override
  String get risksBullet1 =>
      'Dema tunel çalak be Android îkonek mifteyê nîşan dide — ev normal e û ji hêla pergalê ve tê xwestin.';

  @override
  String get risksBullet2 =>
      'Android di heman demê de tenê yek VPN dimeşîne. Heke VPN-eke din vekirî be (VPN-a kar, astengkerê reklaman…), Torcav pêşî te hişyar dike; heke tu dîsa jî dest pê bikî, ew VPN tê qutkirin. Heke paşê VPN-eke din were vekirin, DNS-a bilez radiweste.';

  @override
  String get risksBullet3 =>
      'Dema tunel dimeşe agahdariyeke zindî ya berdewam (pinga niha + bişkoka Rawestandinê) di şerîdê de dimîne — ev HUD ya we ya di-lîstikê ye; wê ranekin.';

  @override
  String get risksBullet4 =>
      'Li ser Xiaomi/MIUI, OnePlus/OxygenOS û skînên wek wan, dibe ku hûn hewce bikin Torcavê di bin Mîheng → Agahdarî û Mîheng → Bataryayê → Ti sînor de destûr bidin, wekî din OS ê agahdariyê bêdeng vedişêre.';

  @override
  String get risksBullet5 =>
      'Guherîna otomatîk, dema tunel vekirî be, pêşkêşkerê ku bersiva lêpirsînên te dide diguherîne. Dema DNS-a bilez raweste, telefon vedigere mîhenga xwe ya DNS.';

  @override
  String get risksBullet6 =>
      'Dema dixebite her saniyeyê lêpirsîneke DNS a biçûk dişîne (saetê nêzîkî 0,6 MB); dema ekran girtî be û axaftin tune be, her 10 saniyeyan carekê. Li ser daneya mobîl dikare bataryayê hinekî zûtir biqedîne; dema karê te qediya wî bigire.';

  @override
  String bssidLabel(String bssid) {
    return 'BSSID: $bssid';
  }

  @override
  String gatewayWithIpLabel(String gateway) {
    return 'DERGEH: $gateway';
  }

  @override
  String get trustedBadge => 'Bawer';

  @override
  String get identifiedBadge => 'Naskirî';

  @override
  String authEstablishedLabel(String date) {
    return 'AUTH: HAT AVAKIRIN $date';
  }

  @override
  String get revokeTrustTooltip => 'Baweriyê rake';

  @override
  String get apsLabel => 'APs';

  @override
  String get openLabel => 'Vekirî';

  @override
  String get wpsLabel => 'WPS';

  @override
  String get wepLabel => 'WEP';

  @override
  String get publicWifiLabel => 'Wi-Fi giştî';

  @override
  String get guestNetworkLabel => 'Tora mêvan';

  @override
  String get publicWifiDesc =>
      'Torek vekirî an bêbawer — texmîn bikin ku tîrafîk dikare were dîtin.';

  @override
  String get guestNetworkDesc =>
      'Hûn li beşa mêvan in. Bi xwerû wek bêbawer bihesibînin.';

  @override
  String get tipVpnTitle => 'VPN bikar bînin';

  @override
  String get tipVpnBody =>
      'Berî tiştekî hesas bişînin, tîrafîkê ji VPNeke bawer derbas bikin. VPN ya OSê ya çêbûyî ji bo piraniya bikarhêneran têrê dike.';

  @override
  String get tipHttpsTitle => 'HTTPS piştrast bikin';

  @override
  String get tipHttpsBody =>
      'Nasnameyan tenê li malperên bi kilîdek girtî têkevin. Hişyariyên sertîfîkayê red bikin — êrîşkar bi vî awayî TLSê radikin.';

  @override
  String get tipSensitiveTitle => 'Çalakiyên hesas paşve bikin';

  @override
  String get tipSensitiveBody =>
      'Heta hûn vegerin torek bawer, ji bankîng, dravdan, ji nû ve mîhengkirina şîfreyê û têketina hesaban dûr bimînin.';

  @override
  String get tipDnsTitle => 'Tenduristiya DNS kontrol bikin';

  @override
  String get tipDnsBody =>
      'Hotspotên giştî dikarin DNS bidizin. Ji vê ekranê testek DNS bimeşînin da ku piştrast bikin bersiv nayên nivîsandin.';

  @override
  String evilTwinPrefix(String confidence) {
    return 'EVIL TWIN · $confidence';
  }

  @override
  String get whatIsEvilTwinTitle => 'Evil-twin çi ye?';

  @override
  String get whyItMattersTitle => 'Ev çima girîng e?';

  @override
  String get whatWeObservedTitle => 'Me çi dît';

  @override
  String get whatLookedLegitimateTitle => 'Çi rewa xuya bû';

  @override
  String get whatYouShouldDoTitle => 'Divê hûn çi bikin';

  @override
  String get hardeningUseWpa3OrWpa2AesStep1 =>
      'Bi bişkoja li serî panela admin veke.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep2 =>
      'Beşa bêtêl bibînin: \"Wireless\", \"Wi-Fi\" an \"WLAN\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep3 =>
      'Li mîhenga ewlehiyê an şîfrekirinê bigerin — bi gelemperî \"Security mode\", \"Authentication\" an \"Encryption\" tê gotin.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep4 =>
      'Vê rêzê bihilbijêrin: WPA3-Personal > WPA2/WPA3 tevlihev > WPA2-Personal (AES). Ji her tiştê bi navê \"WPA-PSK\", \"TKIP\", \"WEP\" an \"Open\" dûr bimînin — ew ne ewle ne.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep5 =>
      'Heke hûn WPA3-Personal saz bikin û cîhazek kevn (ampûla aqilmend, çapker, telefonek kevn) nesekine, biçin \"WPA2/WPA3 tevlihev\" — ev dihêle amûrên kevn girê bidin dema cîhazên nû hîna WPA3 bikar tînin.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep6 =>
      'Heke mîhengên we yên 2,4 GHz û 5 GHz cûda ne, HERDU bandan biguherînin.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep7 =>
      'Tomar bike / Bicîh bîne. Dibe ku cîhazên we kurt veqetin — dê di çend saniyeyan de dîsa têkevin.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep8 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningDisableWpsStep1 => 'Panela admin veke.';

  @override
  String get hardeningDisableWpsStep2 => 'Beşa Wireless an Wi-Fi bibînin.';

  @override
  String get hardeningDisableWpsStep3 =>
      'Li binmenuyek bi navê \"WPS\", \"Easy Setup\", \"Quick Connect\" an tabek di Mîhengên Wireless de bi navê WPS bigerin.';

  @override
  String get hardeningDisableWpsStep4 => 'Vebijêrka WPS bibin OFF / Neçalak.';

  @override
  String get hardeningDisableWpsStep5 =>
      'Hin router jî bişkojek fîzîkî ya WPS li ser cîhazê hene — ew jî wê rawestin, ev armanc e.';

  @override
  String get hardeningDisableWpsStep6 => 'Tomar bike / Bicîh bîne.';

  @override
  String get hardeningDisableWpsStep7 =>
      'Ji niha û pê ve, dema cîhazek nû girê didin tenê şîfreya Wi-Fi bi awayê normal binivîsin. 10 saniyeyên din digire, lê rêyeke êrîşê ya cidî radike.';

  @override
  String get hardeningDisableWpsStep8 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningEnablePmfStep1 => 'Panela admin veke.';

  @override
  String get hardeningEnablePmfStep2 => 'Biçin beşa Wireless / Wi-Fi.';

  @override
  String get hardeningEnablePmfStep3 =>
      'Di \"Advanced\" an \"Wireless Security\" de li mîhengek bi navê \"PMF\", \"802.11w\" an \"Management Frame Protection\" bigerin.';

  @override
  String get hardeningEnablePmfStep4 =>
      'Heke hemû cîhazên we nû bin (~5 salên dawî), wê bikin \"Required\". Heke cîhazên kevn êdî torê nabînin, wê bikin \"Optional / Capable\" — dîsa jî dibe alîkar, tenê kêmtir tund.';

  @override
  String get hardeningEnablePmfStep5 =>
      'Heke hûn vê mîhengê qet nabînin, dibe ku router wê di moda WPA3 de bi xwe re bîne (ku gava 2 ya jorîn wê jixwe vedihewîne). Di vê rewşê de jî li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningEnablePmfStep6 => 'Tomar bike / Bicîh bîne.';

  @override
  String get hardeningEnablePmfStep7 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningEnableGuestNetworkStep1 => 'Panela admin veke.';

  @override
  String get hardeningEnableGuestNetworkStep2 =>
      'Menuyek bi navê \"Guest Network\", \"Guest Wi-Fi\" an \"Multi-SSID\" bibînin.';

  @override
  String get hardeningEnableGuestNetworkStep3 =>
      'Wê çalak bikin. Navek cûda ji Wi-Fiya xwe ya sereke bidin wê — mînak, heke ya we ya sereke \"Home\" e, ya mêvan jê re \"Home-Guest\" bibêjin.';

  @override
  String get hardeningEnableGuestNetworkStep4 =>
      'Şîfreyekê saz bikin. Dikare ji ya sereke hêsantir be (mêvan wê binivîsin), lê dîsa jî 10+ tîp.';

  @override
  String get hardeningEnableGuestNetworkStep5 =>
      'Li mîhengek bi navê \"Client Isolation\", \"AP Isolation\" an \"Guest network isolation\" bigerin. Wê BIKIN ON. Ev pêşî li cîhazên mêvan digire ku bi hev re an bi torê we ya taybet re bipeyivin.';

  @override
  String get hardeningEnableGuestNetworkStep6 =>
      'Cîhazên xwe yên IoT (pirîza aqilmend, kamera, robota paqijiyê, TV aqilmend) bibin ser torê mêvan — bi şîfreya nû girê bidin.';

  @override
  String get hardeningEnableGuestNetworkStep7 => 'Tomar bike / Bicîh bîne.';

  @override
  String get hardeningEnableGuestNetworkStep8 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningDisableRemoteAdminStep1 => 'Panela admin veke.';

  @override
  String get hardeningDisableRemoteAdminStep2 =>
      'Biçin \"Administration\", \"System Tools\" an \"Security\".';

  @override
  String get hardeningDisableRemoteAdminStep3 =>
      'Mîhengek bi navê \"Remote Management\", \"Web Access from WAN\" an \"Remote admin\" bibînin.';

  @override
  String get hardeningDisableRemoteAdminStep4 => 'Wê bikin OFF / Neçalak.';

  @override
  String get hardeningDisableRemoteAdminStep5 =>
      'Li vir dema hene, herwiha \"Cloud / Remote App access\" jî kontrol bikin (hin marka wê hene — TP-Link Tether, Asus Router app, Mi Wi-Fi). Heke hûn bi çalakî wê sepanê bikar naînin, wê jî bigirin.';

  @override
  String get hardeningDisableRemoteAdminStep6 => 'Tomar bike / Bicîh bîne.';

  @override
  String get hardeningDisableRemoteAdminStep7 =>
      'Hûn hîna jî dikarin routera xwe ji hundirê mala xwe ve bi rê ve bibin — tenê rêya dûr / înternetê ya giştî hatiye girtin.';

  @override
  String get hardeningDisableRemoteAdminStep8 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningUpdateFirmwareStep1 => 'Panela admin veke.';

  @override
  String get hardeningUpdateFirmwareStep2 =>
      'Menuyek bi navê \"Firmware Update\", \"System Update\", \"Online Upgrade\" an \"Maintenance\" bibînin.';

  @override
  String get hardeningUpdateFirmwareStep3 =>
      'Li \"Check for update\" an \"Online check\" bitikînin. Router li serverê hilberîner li guhertoyeke nûtir digere.';

  @override
  String get hardeningUpdateFirmwareStep4 =>
      'Heke nûvekirinek were pêşkêşkirin, wê saz bikin. Router dê 2-5 xulekan ji nû ve dest pê bike — di dema nûvekirinê de wê ji pêvajokê JIBER NEKIN, wekî din dibe ku bêkêr bibe.';

  @override
  String get hardeningUpdateFirmwareStep5 =>
      'Piştî ku vegeriya, biçin heman menuyê û li \"Auto update\" an \"Automatic upgrade\" bigerin. Heke berdest be wê bikin ON.';

  @override
  String get hardeningUpdateFirmwareStep6 =>
      'Hin routerên kevntir nûvekirina serhêl nikarin. Di vê rewşê de, modela routerê ji stîkera cîhazê binivîsin, malpera hilberîner bigerin, dosyeya firmware ya herî nû dakêşin, û vebijêrka \"Manual upload\" ya di heman menuyê de bikar bînin.';

  @override
  String get hardeningUpdateFirmwareStep7 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get hardeningStrongPassphraseStep1 => 'Panela admin veke.';

  @override
  String get hardeningStrongPassphraseStep2 =>
      'Biçin \"Wireless\", \"Wi-Fi\" an \"WLAN\".';

  @override
  String get hardeningStrongPassphraseStep3 =>
      'Qada şîfreyê bibînin — bi navê \"Wireless password\", \"Pre-Shared Key (PSK)\", \"Wireless Key\" an tenê \"Password\".';

  @override
  String get hardeningStrongPassphraseStep4 =>
      'Wê bi şîfreyeke NÛ biguherînin: bi kêmî 12 tîp, tevlihevî ya tîpên mezin, biçûk, hejmar û sembolekî. Ji peyvên ferhengê û agahiyên şexsî (rojbûn, navên heywanên malê) dûr bimînin.';

  @override
  String get hardeningStrongPassphraseStep5 =>
      'Rêyeke baş: sê peyvên bêpêwendî û hejmarekê hilbijêrin, mînak \"correct-horse-battery-9\". Şîfreyên dirêj ji yên kurt û tevlihev zortir têne şikandin.';

  @override
  String get hardeningStrongPassphraseStep6 =>
      'Heke torên we yên 2,4 GHz û 5 GHz cûda ne, HERDUYAN biguherînin.';

  @override
  String get hardeningStrongPassphraseStep7 =>
      'Tomar bike / Bicîh bîne. Her cîhaz dê veqete — li her yekê şîfreya nû ji nû ve binivîsin.';

  @override
  String get hardeningStrongPassphraseStep8 =>
      'Şîfreyê binivîsin (rêveberê şîfreyan, nivîsareke li ser sarincê ji bo mêvanan, tiştê ku ji we re dixebite).';

  @override
  String get hardeningStrongPassphraseStep9 =>
      'Vegerin vir û li WEK QEDIYAYÎ NÎŞAN BIKE bitikînin.';

  @override
  String get severity_critical => 'Kirîtîk';

  @override
  String get severity_high => 'Bilind';

  @override
  String get severity_medium => 'Navîn';

  @override
  String get severity_low => 'Nizim';

  @override
  String get severity_info => 'Agahdarî';

  @override
  String get rule_scan_deep_scan_active_title => 'Taqîba Çalak Çalak e';

  @override
  String get rule_scan_deep_scan_active_desc =>
      'Tarandina kûr çalak e, testên torê yên bêtir destwerdanî pêk tîne.';

  @override
  String get rule_scan_deep_scan_active_rec =>
      'Tenê li ser torên xwedî we an yên ku destûra we ya tarandinê heye bikar bînin.';

  @override
  String get rule_wifi_open_network_title => 'Tora vekirî';

  @override
  String get rule_wifi_open_network_desc =>
      'Şîfrekirin tune. Kesên nêzîk dikarin bibînin tu bi kîjan malperan ve girêdidî û her tiştê ku bi HTTPS nayê parastin bixwînin.';

  @override
  String get rule_wifi_open_network_rec =>
      'Ji çalakiya hesas dûr bimînin. VPNeke bawer an torek din tercîh bikin.';

  @override
  String get rule_wifi_wep_title => 'Şîfrekirina WEP';

  @override
  String get rule_wifi_wep_desc => 'WEP hatiye betalkirin û zû tê şikandin.';

  @override
  String get rule_wifi_wep_rec => 'APê tavilê bike WPA2 an WPA3.';

  @override
  String get rule_wifi_legacy_wpa_title => 'WPA ya Kevn';

  @override
  String get rule_wifi_legacy_wpa_desc =>
      'WPA/TKIP kevntir û li hember teknîkên êrişê yên nûjen lawaztir e.';

  @override
  String get rule_wifi_legacy_wpa_rec => 'APê û clientan bikin WPA2/WPA3.';

  @override
  String get rule_wifi_hidden_ssid_title => 'SSID ya Veşartî';

  @override
  String get rule_wifi_hidden_ssid_desc =>
      'SSIDên veşartî hîna jî têne dîtin û dibe ku li hevgirtinê zirarê bidin.';

  @override
  String get rule_wifi_hidden_ssid_rec =>
      'Tenê SSID veşartin parastin nîne. Xwe li ser şîfrekirina bihêz bisekinînin.';

  @override
  String get rule_wifi_very_weak_signal_title => 'Sînyala pir lawaz';

  @override
  String get rule_wifi_very_weak_signal_desc =>
      'Sînyala lawaz dikare nîşana girêdanên nebiçewt û bêparastina li hember spoofingê be.';

  @override
  String get rule_wifi_very_weak_signal_rec =>
      'Nêzî APê biçin an biçewtiya BSSIDê piştrast bikin.';

  @override
  String get rule_wifi_wps_enabled_title => 'WPS Çalak e';

  @override
  String get rule_wifi_wps_enabled_desc =>
      'WPS vekirî ye. Heke modem destûrê dide rêbaza WPS PIN, PIN dikare were texmînkirin û şîfre were derbaskirin; WPS ya bi bişkokê pir kêmtir vekirî ye. Skan nikare bibîne kîjan rêbaz çalak e.';

  @override
  String get rule_wifi_wps_enabled_rec =>
      'WPS di mîhengên modemê de bigire; ji bo girêdana amûrên nû şîfre bes e.';

  @override
  String get rule_wifi_pmf_not_enforced_title =>
      'Çarçoveyên rêveberiyê neparastî';

  @override
  String get rule_wifi_pmf_not_enforced_desc =>
      'Ev xala gihîştinê Çarçoveyên Rêveberiyê yên Parastî (PMF / 802.11w) neçespîne, dihêle êrîşên deauthentication.';

  @override
  String get rule_wifi_pmf_not_enforced_rec =>
      'PMF di mîhengên routera xwe de çalak bikin (bi gelemperî \"802.11w\" an \"Management Frame Protection\" tê gotin).';

  @override
  String get rule_wifi_suspicious_sibling_ap_title => 'Evil Twin ya Gengaz';

  @override
  String get rule_wifi_suspicious_sibling_ap_desc =>
      'Xalek gihîştinê ya nêzîk navê vê torê bi şîfrekirinek pir qels an bê şîfre bi kar tîne. Torek sexte wisa xuya dike.';

  @override
  String get rule_wifi_suspicious_sibling_ap_rec =>
      'Berî ku şîfre binivîsî, kontrol bike tu bi kîjanê ve girêdayî yî.';

  @override
  String get rule_wifi_suspicious_ssid_title => 'Navê Torê yê Guman';

  @override
  String get rule_wifi_suspicious_ssid_desc =>
      'Ev SSID bi şêwazên honeypot/xapandinê yên adetî (mînak \"Free WiFi\") ku êrîşkar ji bo xapandina bikarhêneran bikar tînin re li hev tê.';

  @override
  String get rule_wifi_suspicious_ssid_rec =>
      'Berî girêdanê vê torê ligel xwediyê cîhê piştrast bikin. Heke pêwîst be VPN bikar bînin.';

  @override
  String get rule_wifi_high_channel_congestion_title =>
      'Qelebalixiya Kanalê ya Bilind';

  @override
  String get rule_wifi_high_channel_congestion_desc =>
      'Qelebalixiya giran a li ser vê kanalê performans û pêbaweriya girêdanê xera dike.';

  @override
  String get rule_wifi_high_channel_congestion_rec =>
      'Ji admînê torê bixwazin kanalekî kêmtir qelebalix hilbijêre.';

  @override
  String get rule_wifi_only_24ghz_title => 'Tenê 2,4 GHz';

  @override
  String get rule_wifi_only_24ghz_desc =>
      'Ev tor tenê li ser bandê 2,4 GHz yê qelebalix belav dibe. 5 GHz performansek çêtir peyda dike.';

  @override
  String get rule_wifi_only_24ghz_rec =>
      'Ji bo performansek çêtir bandê 5 GHz li ser routera xwe çalak bikin.';

  @override
  String get rule_trusted_baseline_drift_title => 'Guherîna bingeha bawer';

  @override
  String get rule_trusted_baseline_drift_desc =>
      'Mîhengên ewlehiyê yên vê xala gihîştinê ji dema ku te pê bawer kir qelstir in.';

  @override
  String get rule_trusted_baseline_drift_rec =>
      'Mîhengên modemê kontrol bike; heke te guhertin nekiriye, dîsa bi torê bawer neke.';

  @override
  String get rule_hardware_vulnerability_title => 'Hardwarea qels';

  @override
  String get rule_hardware_vulnerability_desc =>
      'Pêşenga BSSID bi profîlek hardware ya qels a naskirî re li hev tê.';

  @override
  String get rule_hardware_vulnerability_rec =>
      'Ji bo nûvekirinên firmware yên hilberîner ên li ser CVEyên naskirî yên vê modelê kontrol bikin.';

  @override
  String get noLiveScanAvailable => 'Tarandina zindî tune';

  @override
  String noLiveScanDesc(String ssid) {
    return 'Niha taranek Wi-Fi ya nû ya ku \"$ssid\" tê de heye tune, ji ber vê hûrgiliya sînyalê ya zindî ne berdest e. Ji tabê Vedîtin taranekek nû ya Wi-Fi bimeşînin û vê hişyariyê ji nû ve vekin da ku hemû delîlan bibînin.';
  }

  @override
  String get networkLabel => 'Tor';

  @override
  String get noActivityYet => 'Hêj çalakiyek tune';

  @override
  String get runFirstScanDesc =>
      'Ji bo dagirtina demnameyê taranakiya xwe ya yekem bimeşînin.';

  @override
  String get networkContextTitle => 'Ev der kîjan tor e?';

  @override
  String get networkContextHomeDesc =>
      'Modema te an a kesekî ku nas dikî. Leza pakêtê tenê li vir didim ber hev.';

  @override
  String get networkContextPublicDesc =>
      'Kafe, otêl, balafirgeh. Hişyariyên ewlehiyê li vir tundtir in.';

  @override
  String get networkContextGuestDesc =>
      'Toreke ku kesekî ji bo mêvanan vekiriye.';

  @override
  String get networkContextUnknownDesc => 'Biryarê ji min re bihêle.';

  @override
  String scanVia(String backend) {
    return 'Bi $backend taran bike';
  }

  @override
  String get justNow => 'niha';

  @override
  String minutesAgo(int count) {
    return '${count}xul berê';
  }

  @override
  String hoursAgo(int count) {
    return '${count}sd berê';
  }

  @override
  String daysAgo(int count) {
    return '${count}roj berê';
  }

  @override
  String get rogueApSuspected => 'Gumana AP ya sexte';

  @override
  String get deauthActivity => 'Çalakiya deauth';

  @override
  String get captivePortal => 'Portala girtî';

  @override
  String get evilTwinDetected => 'Evil twin hat dîtin';

  @override
  String get encryptionDowngrade => 'Daxistina şîfrekirinê';

  @override
  String get unsupportedOp => 'Operasyona nayê piştgirîkirin';

  @override
  String get arpSpoofing => 'Xapandina ARP';

  @override
  String get dnsHijacking => 'Revandina DNS';

  @override
  String signalStability(String stability) {
    return 'Guherîna sînyalê ±$stability dB';
  }

  @override
  String get metricSignal => 'Sînyal';

  @override
  String get metricScoreTrend => 'Tendansa xalê';

  @override
  String get metricChannels => 'Kanal';

  @override
  String get metricThreats => 'Gef';

  @override
  String get metricSpeed => 'Lez';

  @override
  String get severityCrit => 'Kirît';

  @override
  String get severityHighShort => 'Bilind';

  @override
  String get severityMedShort => 'Nav';

  @override
  String get severityInfoShort => 'Agh';

  @override
  String get hardenRouterTitle => 'Routerê tund bike';

  @override
  String get hardenRouterSubtitle => 'Lîsteya kontrolê ya ewlehiyê';

  @override
  String get loadedLatencyLabel => 'Gecikîna bi bar';

  @override
  String get clearHistoryTooltip => 'Hemû dîrokê pak bike';

  @override
  String get whatIsThisSection => 'Ev çi ye?';

  @override
  String get whyItMattersSection => 'Ev çima girîng e';

  @override
  String get rssiLabel => 'RSSI';

  @override
  String get capturedLabel => 'Hatiye girtin';

  @override
  String get heatmapPermissionsTitle => 'Ji bo nexşeyê destûra cih';

  @override
  String get exportCsvLabel => 'Wekî tablo bişîne (CSV)';

  @override
  String get setDeviceType => 'Cureya cîhazê saz bike';

  @override
  String get resetToAiLabel => 'Vegere etîketa AI';

  @override
  String get gatewayCaps => 'Dergeh';

  @override
  String get identifiedCaps => 'Naskirî';

  @override
  String get unknownMacRestricted => 'MAC nenas (sînordar)';

  @override
  String get scanPortsCaps => 'Li deriyên vekirî binêre';

  @override
  String get noOpenPortsFound => 'Min deriyekî vekirî nedît';

  @override
  String get criticalCaps => 'Kirîtîk';

  @override
  String get wpsActiveCaps => 'WPS çalak e';

  @override
  String get protectPdfTitle => 'PDFê bi şîfreyekê biparêze';

  @override
  String get pdfLockedHint =>
      'Bijarte. Dosyeya girtî: .torcav-pdf — ji Raporan dîsa veke.';

  @override
  String get pdfLockedLabel =>
      'Dosyeya girtî: .torcav-pdf — ji Raporan dîsa veke.';

  @override
  String get pdfPasswordHint => 'Şîfre (ji bo PDF ya sade vala bihêlin)';

  @override
  String get pdfPasswordWarning =>
      'Hişyar bin: ev veşartineke sivik e, ne şîfrekirina asta bankê ye. Dosyeyê li hember derketinên hêsan (thumbnailên cloud, cache ya emailê) diparêze lê êrîşkarek biryardar ku dosyeyê hebe hîna jî dikare şîfreyeke lawaz bi zorê biceribîne. Şîfreyeke dirêj û bêhempa bikar bînin.';

  @override
  String get openLockedReport => 'Rapora girtî veke';

  @override
  String get unlockDialogBody =>
      'Şîfreya ku te dema girtina vê dosyeyê bikaranî binivîse.';

  @override
  String get unlockPasswordHint => 'Şîfre';

  @override
  String get unlockFailed =>
      'Şîfre çewt e, an ev dosye ji aliyê Torcav ve nehatiye girtin.';

  @override
  String unlockedToast(String path) {
    return 'Rapor hate vekirin: $path';
  }

  @override
  String get understandEnable => 'Fêm kirim — çalak bike';

  @override
  String get categorySignal => 'Sînyal';

  @override
  String get categoryChannel => 'Kanal';

  @override
  String get categoryBufferbloat => 'Bufferbloat';

  @override
  String get categoryIsp => 'Derbaziya ISPê';

  @override
  String get categoryDns => 'DNS';

  @override
  String get categoryHealthy => 'Tendurist';

  @override
  String get speedDoctorActionMoveCloser => 'Nêzî routerê biçin';

  @override
  String get speedDoctorActionAddMesh => 'Nodek mesh zêde bikin';

  @override
  String get speedDoctorActionSwitchTo5Ghz => 'Biçin 5 GHz';

  @override
  String get speedDoctorActionChangeChannel => 'Kanala Wi-Fi biguherînin';

  @override
  String get speedDoctorActionMoveTo5Ghz => 'Biçin bandê 5/6 GHz';

  @override
  String get speedDoctorActionEnableQos => 'QoS ya routerê çalak bikin';

  @override
  String get speedDoctorActionUpdateFirmware => 'Firmware ya routerê nû bikin';

  @override
  String get speedDoctorActionCallIsp => 'Bi ISPya xwe re têkilî daynin';

  @override
  String get speedDoctorActionRunWiredTest => 'Bi kablo ji nû ve test bikin';

  @override
  String get speedDoctorActionChangeDns => 'Dabînkerê DNS biguherînin';

  @override
  String get speedDoctorActionEnableDoh => 'DoH / DoT çalak bikin';

  @override
  String get waitingForHistory => 'Li bendê dîrokê ye';

  @override
  String get noScanData => 'Daneyên tarandinê tune';

  @override
  String get mbps => 'Mbps';

  @override
  String get primaryCauseWeakSignalTitle => 'Sînyala lawaz';

  @override
  String get primaryCauseWeakSignalDesc =>
      'Cîhaza we ji routerê dûr e an gelek dîwar li ber hene. Nêzî biçin an nodek mesh li vê deverê zêde bikin.';

  @override
  String get primaryCauseCrowdedChannelTitle => 'Kanala qelebalix';

  @override
  String get primaryCauseCrowdedChannelDesc =>
      'Çend xalên gihîştinê yên cîran kanala we parve dikin. Guherîna kanalekî kêmtir qelebalix — an biçin 5/6 GHz — dê bibe alîkar.';

  @override
  String get primaryCauseBufferbloatTitle => 'Bufferbloat';

  @override
  String get primaryCauseBufferbloatDesc =>
      'Dema girêdan mijûl be gecikîn dijîşe. Ji bo birêvebirina pêketinên tîrafîkê QoS / SQM li ser routera xwe çalak bikin.';

  @override
  String get primaryCauseIspSlowTitle => 'Xeta te hêdî xuya dike';

  @override
  String get primaryCauseIspSlowDesc =>
      'Girêdana te ya Wi-Fi tendurist xuya dike lê daxistin kêm e. Asteng bi îhtîmaleke mezin di xetê an operatorê de ye.';

  @override
  String get primaryCauseSlowDnsTitle => 'DNS ya hêdî';

  @override
  String get primaryCauseSlowDnsDesc =>
      'Nav pir dem digirin ku werin çareserkirin. Guherîna dabînkerê DNS an çalakkirina DoH/DoT bi gelemperî vê gecikînê radike.';

  @override
  String get primaryCauseHealthyTitle => 'Tor tendurist e';

  @override
  String get primaryCauseHealthyDesc =>
      'Tiştek ku girêdana te hêdî dike nehat dîtin.';

  @override
  String get diagStepReadingSignal => 'Sînyal tê xwendin';

  @override
  String get diagStepAnalysingChannels => 'Kanal têne analîzkirin';

  @override
  String get diagStepMeasuringSpeed => 'Lez tê pîvandin';

  @override
  String get diagStepBenchmarkingDns => 'DNS tê pîvandin';

  @override
  String get hideDetails => 'Hûrgiliyan veşêre';

  @override
  String get whatIsThisHowToFix => 'Ev çi ye? · Çawa tê sererastkirin';

  @override
  String get reviewing => 'Nirxandin';

  @override
  String get idle => 'Bêkar';

  @override
  String get coverage => 'Kapsam';

  @override
  String get diagStepFinalizing => 'Teşhîs tê qedandin';

  @override
  String get diagStopLabel => 'Rawestîne';

  @override
  String get diagLastRunTitle => 'Teşhîsa dawî';

  @override
  String get diagReportTitle => 'Torcav — rapora teşhîsê';

  @override
  String get diagReportNetwork => 'Tor';

  @override
  String get diagReportPrimaryCause => 'Sedema sereke';

  @override
  String get diagReportActions => 'Gavên pêşniyarkirî';

  @override
  String get diagReportDns => 'DNS';

  @override
  String get diagReportDisclaimer =>
      'Nîşe: bi sepana Torcav, li ser cîhazê û bi Wi-Fi hate pîvandin. Encam li gorî demjimêra rojê û şert û mercên malê diguherin; ji bo pirsgirêkeke domdar, dîtina ku di çend teşhîsan de dubare dibe girîng e.';

  @override
  String get diagShareLabel => 'Teşhîsê parve bike';

  @override
  String timeAgoMinutes(int minutes) {
    return '$minutes xl. berê';
  }

  @override
  String timeAgoHours(int hours) {
    return '$hours st. berê';
  }

  @override
  String timeAgoDays(int days) {
    return '$days roj berê';
  }

  @override
  String diagRemainingSeconds(int seconds) {
    return '~$seconds ç. maye';
  }

  @override
  String get diagStepSkippedNoScan =>
      'hate derbaskirin — daneya şopandinê tune';

  @override
  String diagFindingSignal(int rssi) {
    return '$rssi dBm';
  }

  @override
  String diagFindingChannel(int channel, int count) {
    return 'K$channel · $count cîran';
  }

  @override
  String diagFindingChannelAged(int channel, int count, int minutes) {
    return 'K$channel · $count cîran · $minutes xl. berê';
  }

  @override
  String diagFindingDns(String name, int ms) {
    return '$name · $ms ms';
  }

  @override
  String diagFindingLoadedLatency(int ms) {
    return 'di bin barî de $ms ms';
  }

  @override
  String get heatmapPageTitle => 'Nexşeya sînyalê';

  @override
  String get heatmapHistoryTooltip => 'Meşên berê';

  @override
  String get heatmapRestartSurvey => 'Dîsa bimeşe';

  @override
  String get heatmapRenameSurvey => 'Navê biguherîne';

  @override
  String get heatmapShareHeatmap => 'Nexşeya germahiyê parve bike';

  @override
  String get heatmapRenameDialogTitle => 'Navê biguherîne';

  @override
  String get heatmapSave => 'Tomar bike';

  @override
  String get heatmapShareSubject => 'Nexşeya min a sînyalê ya Torcav';

  @override
  String get heatmapShareText =>
      'Min nexşeya Wi-Fi ya mala xwe bi Torcav çêkir! Li xalên mirî binêre. Bibîne çima înterneta te hêdî ye û Torcav daxîne: torcav.com';

  @override
  String get heatmapNoSurveyYetTitle =>
      'Li malê bigere, ez cihên qels nîşan bidim';

  @override
  String get heatmapNoSurveyYetBody =>
      'Telefonê di destê xwe de bigire û li odeyan bigere. Di dawiyê de cihên qels li ser nexşeyê dibînî û dixwînî ka çi dikarî bikî.';

  @override
  String get heatmapStartSurvey => 'Dest bi meşê bike';

  @override
  String get heatmapSessionNameField => 'Nav';

  @override
  String get heatmapSavedSurveysTitle => 'Meşên berê';

  @override
  String get heatmapNoSavedSurveys => 'Hêj meşeke tomarkirî tune.';

  @override
  String get heatmapDeleteSurveyTooltip => 'Vê meşê jê bibe';

  @override
  String get howToFixSection => 'Çawa tê sererastkirin';

  @override
  String get endSurveyDialogTitle => 'Ji meşê derkevî?';

  @override
  String get endSurveyDialogBody =>
      'Heke derkevî, ev meş tê jêbirin. Ji bo parastinê li “Biqedîne” bixe.';

  @override
  String get continueAction => 'Berdewam';

  @override
  String get autoSamplingDistance => 'Dûrahiya nimûneya xweber';

  @override
  String get clearHistoryAction => 'Dîrokê pak bike';

  @override
  String get dataUsageWarningTitle => 'Daneyên mobîl tên bikaranîn';

  @override
  String latencyExcellentTitle(String ms) {
    return 'Gecikîn: $ms ms — Berbiçav';
  }

  @override
  String latencyGoodTitle(String ms) {
    return 'Gecikîn: $ms ms — Baş';
  }

  @override
  String latencyAcceptableTitle(String ms) {
    return 'Gecikîn: $ms ms — Qebûlbar';
  }

  @override
  String latencyHighTitle(String ms) {
    return 'Gecikîn: $ms ms — Bilind';
  }

  @override
  String get latencyExcellentBody =>
      'Bersiveke bêhempa zû. Ji bo lîstikê, banga vîdyoyê, û sepanên zindî îdeal e.';

  @override
  String get latencyGoodBody =>
      'Ji bo banga vîdyoyê û stream baş e. Piraniya sepanan dê bertek bidin.';

  @override
  String get latencyAcceptableBody =>
      'Ji bo gerîn û stream baş e, lê banga vîdyoyê dibe ku hinek gecikîn hebe.';

  @override
  String get latencyHighBody =>
      'Derengiyeke diyar. Gotûbêj û lîstik dibe ku giran bibin. Nêzîkî modemê bibe û dîsa biceribîne.';

  @override
  String jitterStableTitle(String ms) {
    return 'Jitter: $ms ms — Aram';
  }

  @override
  String jitterGoodTitle(String ms) {
    return 'Jitter: $ms ms — Baş';
  }

  @override
  String jitterModerateTitle(String ms) {
    return 'Jitter: $ms ms — Navîn';
  }

  @override
  String jitterUnstableTitle(String ms) {
    return 'Jitter: $ms ms — Nearam';
  }

  @override
  String get jitterStableBody =>
      'Girêdaneke pir domdar. Pakêtên we bi guherîna demjimêrê ya herî kêm têne.';

  @override
  String get jitterGoodBody =>
      'Ji bo gotûbêj û streamê têra xwe saz e. Guherînên biçûk normal in.';

  @override
  String get jitterModerateBody =>
      'Hinek nearamî hat dîtin. Bangên dengî dibe ku di dema pêketinan de perçe-perçe bên bihîstin.';

  @override
  String get jitterUnstableBody =>
      'Guherîna bilind — bangên deng û vîdyoyê bi îhtîmaleke mezin wê perçe bibin. Ev dibe ku ji tevliheviyê an kanalek qelebalix be.';

  @override
  String downloadFastTitle(String mbps) {
    return 'Dadanîn: $mbps Mbps — Zû';
  }

  @override
  String downloadGoodTitle(String mbps) {
    return 'Dadanîn: $mbps Mbps — Baş';
  }

  @override
  String downloadModerateTitle(String mbps) {
    return 'Dadanîn: $mbps Mbps — Navîn';
  }

  @override
  String downloadSlowTitle(String mbps) {
    return 'Dadanîn: $mbps Mbps — Hêdî';
  }

  @override
  String downloadFastBody(int streams) {
    return 'Bi hêsanî $streams+ streamên HD yên hevdemî digire. Ji bo malên mezin baş e.';
  }

  @override
  String downloadGoodBody(int streams) {
    return '$streams streamên HD yên hevdemî destek dike. Ji bo piraniya malan baş e.';
  }

  @override
  String get downloadModerateBody =>
      'Ji bo gerîn û yek-du streamên SD têrê dike. Dadanînên mezin wê hêdî bin.';

  @override
  String get downloadSlowBody =>
      'Pir sînorkirî. Nêzîkî modemê dîsa bipîve; heke her wisa bimîne, em sedemê bibînin.';

  @override
  String uploadFastTitle(String mbps) {
    return 'Hildakişîn: $mbps Mbps — Zû';
  }

  @override
  String uploadGoodTitle(String mbps) {
    return 'Hildakişîn: $mbps Mbps — Baş';
  }

  @override
  String uploadLimitedTitle(String mbps) {
    return 'Hildakişîn: $mbps Mbps — Sînordar';
  }

  @override
  String uploadSlowTitle(String mbps) {
    return 'Hildakişîn: $mbps Mbps — Hêdî';
  }

  @override
  String get uploadFastBody =>
      'Ji bo konferansa vîdyoyê, paşnusxeya cloud, û stream a zindî pir baş e.';

  @override
  String get uploadGoodBody =>
      'Ji bo banga vîdyoyê û parvekirina dosyeyan baş e. Hildakişînên cloud dê maqûl bin.';

  @override
  String get uploadLimitedBody =>
      'Ji bo bangên vîdyoyê yên bingehîn têrê dike. Hildakişîna dosyeyên mezin dê demê bigire.';

  @override
  String get uploadSlowBody =>
      'Hildakişîna pir hêdî. Vîdyoya zindî û senkronîzasyona cloud dê zehmet bibin.';

  @override
  String get packetLossPerfectTitle => 'Ping bêbersiv tune';

  @override
  String packetLossMinimalTitle(String pct) {
    return 'Pingên bêbersiv: %$pct — kêm';
  }

  @override
  String packetLossHighTitle(String pct) {
    return 'Pingên bêbersiv: %$pct — zêde';
  }

  @override
  String get packetLossPerfectBody =>
      'Hemû daxwazên kurt ên di dema pîvanê de hatin şandin bersiv dan.';

  @override
  String get packetLossMinimalBody =>
      'Windabûneke pir piçûk. Bi îhtîmaleke mezin ji bo piraniya çalakiyan nayê hîskirin.';

  @override
  String get packetLossHighBody =>
      'Hin daxwaz bêbersiv man. Gotûbêj û lîstik dibe ku asê bimînin.';

  @override
  String loadedLatencyExcellentTitle(String ms) {
    return 'Gecikîna Bi Bar: $ms ms — Berbiçav';
  }

  @override
  String loadedLatencyGoodTitle(String ms) {
    return 'Gecikîna Bi Bar: $ms ms — Baş';
  }

  @override
  String loadedLatencyFairTitle(String ms) {
    return 'Gecikîna Bi Bar: $ms ms — Navîn';
  }

  @override
  String loadedLatencyPoorTitle(String ms) {
    return 'Gecikîna Bi Bar: $ms ms — Xirab';
  }

  @override
  String get loadedLatencyExcellentBody =>
      'Tora we tewra dema dadanînê jî bertek dide. Kalîteya routerê ya berbiçav.';

  @override
  String get loadedLatencyGoodBody =>
      'Dema bersivê di bin barê de hinekî zêde dibe, lê hîna jî pir kêrhatî ye.';

  @override
  String get loadedLatencyFairBody =>
      'Dema yên din torê bikar tînin gecikîneke berçav heye. Lîstin dema dadanînê dibe ku zehmet be.';

  @override
  String get loadedLatencyPoorBody =>
      'Bufferbloat a bilind. Girêdan di dema dadanînên mezin de bêbersiv dibe. QoS li ser routera xwe çalak bikin.';

  @override
  String get bufferbloatGradeLabel => 'Pileya bufferbloat';

  @override
  String get bufferbloatGradeA =>
      'Kontrola bufferbloat a berbiçav. Routera we tewra di bin barê giran de jî gecikînê kêm digire.';

  @override
  String get bufferbloatGradeB =>
      'Bufferbloat a baş. Zêdebûneke piçûk a gecikînê di bin barê de — piraniya bikarhêneran wê hîs nakin.';

  @override
  String get bufferbloatGradeC =>
      'Bufferbloat a navîn. Lîstin û banga vîdyoyê dibe ku gecikî dema yên din dadixin.';

  @override
  String get bufferbloatGradeD =>
      'Bufferbloat a xirab. Girêdan di bin barê de hêdî dibe. QoS li ser routera xwe çalak bikin.';

  @override
  String get bufferbloatGradeE =>
      'Bufferbloat a giran. Sepanên demjimêr-hesas dê di dema dadanînên hevdemî de bişkên.';

  @override
  String get bufferbloatGradeF =>
      'Bufferbloat a kirîtîk. Routera we kûrahiya rêzê kontrol nake. Firmware an hardware nû bikin.';

  @override
  String get speedTestDisclaimer =>
      'Encam lezê ber bi servera Cloudflare ya herî nêzîk nîşan didin û ji Wi-Fi, hardware ya cîhazê, û dûrahiya PoP bandor dibin. Ew pîvana rasterast a leza peymana ISPya we nînin.';

  @override
  String get clearAllHistoryAction => 'Hemû dîrokê pak bike';

  @override
  String get deleteAllHistoryConfirm =>
      'Hemû tomarên testa lezê werin jêbirin? Ev nayê vegerandin.';

  @override
  String get deleteAllAction => 'Hemûyan jê bibe';

  @override
  String whyIsThisLabel(String level) {
    return 'EV ÇIMA $level E?';
  }

  @override
  String get noSpecificConcerns =>
      'Ji bo vê cîhazê guman nehatiye tomarkirin. Nîşan xala giştî nîşan dide.';

  @override
  String get whatToDoLabel => 'Çi bête kirin';

  @override
  String get trustLevelSafe => 'Ewle';

  @override
  String get trustLevelCaution => 'Balkêşî';

  @override
  String get trustLevelRisky => 'Rîskdar';

  @override
  String get wipeAllDialogTitle => 'Hemû dane bên jêbirin?';

  @override
  String get wipeAllDialogBody =>
      'Şopandin, pîvan û hişyarî bi temamî ji vê telefonê tên jêbirin. Nayê vegerandin.';

  @override
  String get wipeAllAction => 'Jê bibe';

  @override
  String get allDataWiped => 'Hemû daneyên herêmî hatin jêbirin.';

  @override
  String get systemDefault => 'Wekî telefonê';

  @override
  String portScanTimeoutMs(int ms) {
    return '$ms ms';
  }

  @override
  String get uploadLabel => 'Hildakişîn';

  @override
  String get downloadLabel => 'Dadanîn';

  @override
  String get speedTestSemanticsIdle => 'Testa lezê dest pê bike';

  @override
  String speedTestSemanticsRunning(String mbps) {
    return 'Testa lezê dixebite, niha $mbps Mbps';
  }

  @override
  String speedTestSemanticsComplete(String dl, String ul) {
    return 'Testa lezê qediya — $dl Mbps dadanîn, $ul Mbps hildakişîn.';
  }

  @override
  String get measurementLockNoWifi =>
      'Bi Wi-Fi ve girê bide û destûra cih bide.';

  @override
  String get wifiSecurityOpen => 'Vekirî';

  @override
  String get newSessionPermLocation =>
      'Cih: Android tenê bi vê destûrê dibêje ku tu bi kîjan weşana Wi-Fi ve girêdayî yî.';

  @override
  String get reportsMacMaskDesc =>
      'Berî parvekirinê beşa dawî ya navnîşanên xala gihîştinê (XX:XX:XX) vedişêre.';

  @override
  String get reportsShareSubject => 'Rapora tarandina Torcav';

  @override
  String exportNoDataYet(String label) {
    return 'Di \"$label\" de hê dane tune.';
  }

  @override
  String get exportSubject => 'Eksporta daneya herêmî ya Torcav';

  @override
  String exportFailedError(String error) {
    return 'Eksport biserneket: $error';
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
      'Hêza sînyalê (RSSI) dipîve ka cîhaza we çiqas bi dengekî bilind routerê dibihîze. Ji ~−70 dBm nizimtir, Wi-Fi neçar dimîne biçe modên hêdîtir û zêdetir dubarekirî da ku pêbawer bimîne.';

  @override
  String get sdWeakSignalWhyItMatters =>
      'Sînyaleke lawaz radyoyê neçar dike moda nirxa nizim. Tewra pîlana înternetê ya we zû be jî, girêdana Wi-Fi bi xwe dibe asta jorîn — dadanîn disekinin, banga vîdyoyê dikeve, û rûpel dem digirin.';

  @override
  String get sdWeakSignalHowToFix1 =>
      'Nêzî modemê bibe an biçe cihekî ku di navberê de kêmtir dîwar hene.';

  @override
  String get sdWeakSignalHowToFix2 =>
      'Heke odeya ku tu pir bi kar tînî dûr be, li wir yekîneyeke mesh an berfirehkera Wi-Fi deyne.';

  @override
  String get sdWeakSignalHowToFix3 =>
      'Nêzî modemê tora 5 GHz bi kar bîne; li dûr 2,4 GHz ji dîwaran çêtir derbas dibe.';

  @override
  String get sdWeakSignalHowToFix4 =>
      'Modemê ji nav dolabê, ji pişt televîzyonê, ji kêleka mîkrodalgayê derxe.';

  @override
  String sdWeakSignalEstimate(String gain) {
    return 'Zêdebûna texmînî: heta +$gain Mbps dadanîn heke hûn karibin cîhazê nêzî routerê bikin.';
  }

  @override
  String get sdCrowdedChannelWhatIs =>
      'Kanalên Wi-Fi spektrûmek hevpar in. Dema çend xalên gihîştinê yên nêzîk li ser heman kanalê belav dikin, divê ew dorê bigirin — dema hewayê di navbera hemûyan de, ya we jî tê de, tê dabeşkirin.';

  @override
  String get sdCrowdedChannelWhyItMatters =>
      'Li ser kanalek qelebalix derbaziya we dadikeve tewra kesekî li malê torê bikar neyîne jî. Radyo tendurist e, lê divê li benda dora xwe bimîne da ku bipeyive.';

  @override
  String get sdCrowdedChannelHowToFix1 =>
      'Li rûpela modemê bikeve mîhengên Wi-Fi û kanalê biguherîne.';

  @override
  String get sdCrowdedChannelHowToFix2 =>
      'Li 2,4 GHz tenê 1, 6 an 11 hilbijêre; ew li ser hev nayên.';

  @override
  String get sdCrowdedChannelHowToFix3 =>
      'Heke modema te 5 GHz hebe, telefona xwe pê ve girêde; li wir gelek kanalên vala hene.';

  @override
  String get sdCrowdedChannelHowToFix4 =>
      'Navên cuda bide 2,4 û 5 GHz da ku cîhaz venegerin ya qerebalix.';

  @override
  String sdCrowdedChannelEstimate(String gain) {
    return 'Zêdebûna texmînî: heta +$gain Mbps dadanîn piştî guherîna kanalekî hêminetir.';
  }

  @override
  String get sdBufferbloatWhatIs =>
      'Bufferbloat gecikîna ku dema girêdan bi tevahî bar be di bufferên şandinê yên routera we de kom dibe ye — pakêtên adetî divê li pişt bareke tîrafîka mezin li rêzê bisekinin.';

  @override
  String get sdBufferbloatWhyItMatters =>
      'Leza dadanîna we dibe ku dema dosyeyek diçe baş xuya bike, lê bangên dengî jitter dikin, konferansên vîdyoyê disekinin, û lîstik gecikî dibin — her tiştê demjimêr-hesas li pişt rêzê disekine.';

  @override
  String get sdBufferbloatHowToFix1 =>
      'Li rûpela modemê mîhenga QoS, SQM an \"rêza jîr\" veke.';

  @override
  String get sdBufferbloatHowToFix2 =>
      'Nivîsbariya modemê nû bike; guhertoyên nû dikarin qerebalixiyê çêtir birêve bibin.';

  @override
  String get sdBufferbloatHowToFix3 =>
      'Heke modem kevn be û ev mîheng tune be, çareya mayînde bi piranî modemeke nûtir e.';

  @override
  String get sdBufferbloatHowToFix4 =>
      'Li modemê leza barkirinê bi qasî %90 ê pakêta xwe sînor bike; barkirinên mezin xetê nagirin.';

  @override
  String sdBufferbloatEstimate(String reduction) {
    return 'Zêdebûna texmînî: nêzî −$reduction ms gecikîna bi bar. Bang û lîstik tewra di dema dadanînên mezin de jî dê bertek bidin.';
  }

  @override
  String get sdIspSlowWhatIs =>
      'Wi-Fi ya te saxlem xuya dike û dikare ji ya ku niha tê pir zêdetir hilgire. Asteng bi îhtîmaleke mezin berî modemê ye, li aliyê operatorê.';

  @override
  String get sdIspSlowWhyItMatters =>
      'Tu mîhenga Wi-Fi an modemê vê cudahiyê nagire. Heke bi kablo jî hêdî be, li ba operatorê qeydek veke an pakêta xwe binirxîne.';

  @override
  String get sdIspSlowHowToFix1 =>
      'Ji bo derxistina Wi-Fi ji holê, li cem modemê (heke hebe bi kabloyê) dîsa bipîve.';

  @override
  String get sdIspSlowHowToFix2 =>
      'Di demên cuda de, êvar jî tê de, bipîve. Heke tenê êvaran hêdî be, bi gelemperî xet qelebalix e.';

  @override
  String get sdIspSlowHowToFix3 =>
      'Ji rojên cuda çend encaman berhev bike; operator dikare testek tenê bi hêsanî paşguh bike.';

  @override
  String get sdIspSlowHowToFix4 =>
      'Heke lez bi berçavî di binê pakêta te de bimîne, rapora lezê ji operatorê xwe re bişîne.';

  @override
  String sdIspSlowEstimate(String phy, String download) {
    return 'Wi-Fi ya te dikare bi qasî $phy Mbps hilgire; tu niha $download Mbps distînî. Cudahî bi îhtîmaleke mezin berî modemê ye.';
  }

  @override
  String get sdSlowDnsWhatIs =>
      'DNS navên wek example.com dike navnîşanên IP yên ku cîhaza we bi rastî pê ve girê dide. Her barkirina rûpelê çend ji van lêgerînan dişîne berî ku dane biherike.';

  @override
  String get sdSlowDnsWhyItMatters =>
      'DNS ya hêdî leza dadanîna we nizim nake — ew di destpêka her girêdanê de gecikînekê zêde dike. Web tewra dema testên lezê baş xuya dikin jî \"hêdî\" tê hîskirin.';

  @override
  String get sdSlowDnsHowToFix1 =>
      'Vê telefonê derbasî DNS\'eke bileztir bike.';

  @override
  String get sdSlowDnsHowToFix3 =>
      'Ji bo ku tevahiya malê bilez bibe, heman guhertinê li modemê bike: 1.1.1.1, 8.8.8.8 an 9.9.9.9.';

  @override
  String sdSlowDnsEstimate(int reduction) {
    return 'Zêdebûna texmînî: nêzî −$reduction ms ji bo her lêgerîna navekî. Barkirina rûpelan bi gelemperî %5–20 zûtir tê hîskirin ji ber ku her rûpel dehan lêgerînan dide destpêkirin.';
  }

  @override
  String get sdHealthyWhatIs =>
      'Pênc tişt tên kontrolkirin: hêza sînyalê, qelebalixiya kanalê, lez di bin barê de (bufferbloat), leza daxistinê li hember kapasîteya Wi-Fi, û dema çareserkirina DNS.';

  @override
  String get sdHealthyWhyItMatters =>
      'Ti yek ji wan di vê meşê de negihîşt asta hişyariyê. Girêdana we niha di rewşeke baş de ye — heke hûn dest bi hîskirina pirsgirêkekê bikin testê ji nû ve bimeşînin da ku bibînin gelo tiştek guherî.';

  @override
  String sdMetricRssi(int rssi) {
    return 'RSSI: $rssi dBm';
  }

  @override
  String sdThresholdRssi(int healthy, int severe) {
    return 'Tendurist ≥ $healthy dBm · Giran ≤ $severe dBm';
  }

  @override
  String sdMetricChannel(int channel, String score) {
    return 'Kanal $channel · xal $score/10';
  }

  @override
  String sdThresholdChannel(String healthy, String severe) {
    return 'Tendurist ≥ $healthy · Giran ≤ $severe';
  }

  @override
  String sdMetricBufferbloat(String induced, String latency, String loaded) {
    return 'Δ gecikîna bi bar: $induced ms ($latency → $loaded)';
  }

  @override
  String sdThresholdBufferbloat(String healthy, String severe) {
    return 'Tendurist ≤ $healthy ms · Giran ≥ $severe ms';
  }

  @override
  String sdMetricIsp(String download, String phy) {
    return 'Dadanîn: $download Mbps · PHY: $phy Mbps';
  }

  @override
  String sdMetricIspNoPhy(String download) {
    return 'Dadanîn: $download Mbps';
  }

  @override
  String sdThresholdIsp(String healthy) {
    return 'Tendurist ≥ $healthy Mbps dema radyo ne qelebalix e';
  }

  @override
  String sdMetricDns(String name, int latency) {
    return 'Resolvera herî baş: $name · $latency ms';
  }

  @override
  String sdThresholdDns(int healthy, int severe) {
    return 'Tendurist ≤ $healthy ms · Giran ≥ $severe ms';
  }

  @override
  String get networkContextHomeLabel => 'Mal';

  @override
  String get networkContextPublicLabel => 'Giştî';

  @override
  String get networkContextGuestLabel => 'Mêvan';

  @override
  String get networkContextUnknownLabel => 'Nenas';

  @override
  String get noChangeLabel => 'guherîn tune';

  @override
  String get sinceLastScanLabel => 'ji taranê dawî ve';

  @override
  String get allClearLabel => 'hemû pak e';

  @override
  String get tapToTestLabel => 'ji bo testê bitikîne';

  @override
  String get notificationChannelSecurityCritical => 'Hişyariyên kirîtîk';

  @override
  String get notificationChannelSecurityHigh => 'Pêşeng a Bilind';

  @override
  String get notificationChannelSecurityMedium => 'Pêşeng a Navîn';

  @override
  String get notificationChannelSecurityWarning => 'Hişyarî';

  @override
  String get notificationChannelSecurityLow => 'Pêşeng a Nizim';

  @override
  String get notificationChannelSecurityInfo => 'Agahdarî';

  @override
  String get notificationChannelSecurityDescription =>
      'Agahdariyên hişyariya ewlehiyê';

  @override
  String wifiChannelQualityDroppedBody(
    int channel,
    String rating,
    int recommendedChannel,
    String recommendedRating,
  ) {
    return 'Kanal $channel niha $rating/10 e. Kanal $recommendedChannel li $recommendedRating/10 e — guherînê bihesibînin.';
  }

  @override
  String get stabilizerJitterSpikeTitle => 'Pêketina jitterê hat dîtin';

  @override
  String get stabilizerFasterDnsTitle => 'DNS ya zûtir berdest e';

  @override
  String get stabilizerPacketLossTitle => 'Windabûna pakêtan a dubare';

  @override
  String stabilizerFasterDnsBody(String label) {
    return 'DNSyeke zûtir ($label) berdest e.';
  }

  @override
  String stabilizerPacketLossBody(String loss) {
    return 'Di deqeya dawî de %$loss ji pîvandinan bê bersiv man, û ev dubare dibe. Heke sînyala Wi-Fi qels be, nêzîkî modemê bûn an derbasbûna daneya mobîl bi gelemperî dibe alîkar.';
  }

  @override
  String get connCompareTitle => 'Wi-Fi an daneyên mobîl?';

  @override
  String get connCompareCellular => 'Mobîl';

  @override
  String get connCompareNoWifi => 'Wi-Fi ne girêdayî ye';

  @override
  String get connCompareNoCell => 'Agahiya sînyala mobîl tune';

  @override
  String get connCompareCellPermission =>
      'Ji bo xwendina sînyala mobîl destûra cihê pêwîst e';

  @override
  String get connCompareWifiStronger => 'Niha Wi-Fi bihêztir xuya dike';

  @override
  String get connCompareCellStronger => 'Niha daneya mobîl bihêztir xuya dike';

  @override
  String get connCompareBothWeak => 'Herdu girêdan qels xuya dikin';

  @override
  String get connCompareEven => 'Girêdan hevseng xuya dikin';

  @override
  String stabilizerNativeJitterBody(String jitter, String threshold) {
    return 'Jitter $jitter ms e (sînor $threshold ms). Nêzîkî modemê bibe an daxistinên mezin rawestîne.';
  }

  @override
  String get stabilizerDnsSwitchedTitle => 'DNS hate guhertin';

  @override
  String stabilizerDnsSwitchedBody(String dns, String delta) {
    return 'Niha $dns tê bikaranîn — $delta ms zûtir bersiv da.';
  }

  @override
  String get stabilizerAlertChannelName => 'Hişyariyên DNS-a bilez û pingê';

  @override
  String get stabilizerAlertChannelDesc =>
      'Agahiyên derengî, jitter, windabûna pakêtan û DNS ji DNS-a bilez.';

  @override
  String get stabilizerHudChannelDesc =>
      'Agahdariya domdar dema DNS-a bilez vekirî be.';

  @override
  String get stabilizerHudMeasuring => 'Tê pîvandin…';

  @override
  String stabilizerHudBody(String dns) {
    return 'DNS $dns';
  }

  @override
  String get stabilizerActionStop => 'Rawestîne';

  @override
  String get callHealthTitle => 'Testa tenduristiya hevdîtinê';

  @override
  String get callHealthSubtitle =>
      'Nirxandina pileya ITU-T G.107 MOS, derengmayîn, jitter û celebê NAT ji bo bangên vîdyoyê.';

  @override
  String get callHealthRunTest => 'Qalîteya hevdîtinê test bike';

  @override
  String get callHealthTesting => 'Rêya STUN û Medyayê tê ceribandin...';

  @override
  String get callHealthRatingExcellent => 'Qalîteya HD ya Berbiçav';

  @override
  String get callHealthRatingGood => 'Qalîteya Hevdîtinê ya Baş';

  @override
  String get callHealthRatingFair => 'Qalîteya navîn';

  @override
  String get callHealthRatingPoor => 'Qalîteya qels (dengê robotîk)';

  @override
  String get callHealthRatingBad => 'Bêkêr (qutbûnên pir)';

  @override
  String get callHealthNatType => 'Cureyê NAT';

  @override
  String get callHealthNatOpen => 'Înterneta vekirî (bê NAT)';

  @override
  String get callHealthNatCone => 'Cone NAT (Ji bo P2P guncan)';

  @override
  String get callHealthNatSymmetric => 'Symmetric NAT (Rêlê hewce ye)';

  @override
  String get callHealthNatBlocked => 'UDP hat astengkirin (dîwarê ewlehiyê)';

  @override
  String get bgBatteryHint =>
      'Heke agahdarî dereng tên: di rûpela ku vedibe de bikeve Bataryayê û sînor rake.';

  @override
  String get bgBatteryOpen => 'Mîhengê veke';

  @override
  String get backgroundMonitoringNotifWarning =>
      'Danezan girtî ne — çavdêriya paşxanê dê bixebite lê hişyarî nayên xuyakirin. Ji mîhengên pergalê danezanan veke.';

  @override
  String get monitorChannelName => 'Hişyariyên çavdêriya torê';

  @override
  String get monitorChannelDesc =>
      'Hişyariyên kontrola Wi-Fi ya paşxanê ya periyodîk.';

  @override
  String get monitorBssidChangedTitle => 'Xala gihîştinê ya nenas';

  @override
  String get monitorBssidChangedBody =>
      'Cîhaza we bi xaleke gihîştinê ve girêdayî bû ku berê li ser vê torê nedîtibû. Heke we modem an cîhazeke mesh lê zêde nekiribe, di Torcav de kontrol bikin.';

  @override
  String get monitorEnvironmentChangedTitle => 'Derdora Wi-Fi hate guhertin';

  @override
  String monitorEnvironmentChangedBody(String from, String to) {
    return 'Hejmara torên nêzîk ji $from bû $to. Ji bo vekolînê Torcav veke.';
  }

  @override
  String get lanDiscoveryTitle => 'Cîhazên LAN hatin dîtin';

  @override
  String get lanDiscoveryRecommendation =>
      'Piştrast bikin ku hûn hemû cîhazên li ser torê xwe ya herêmî nas dikin.';

  @override
  String get gatewayPortsExposedTitle => 'Portên Dergehê Eşkere ne';

  @override
  String get gatewayPortsExposedRecommendation =>
      'Xizmetên ne pêwîst li ser routera dergehê neçalak bikin û şîfreyên bihêz piştrast bikin.';

  @override
  String get openServiceDetectedTitle => 'Xizmeteke vekirî hat dîtin';

  @override
  String get openServiceDetectedRecommendation =>
      'Piştrast bikin ku armanc ev e ku ev xizmet were gihîştin.';

  @override
  String lanDeviceDiscoveredTitle(String name) {
    return 'Cîhaza LAN: $name';
  }

  @override
  String get lanDeviceDiscoveredRecommendation =>
      'Piştrast bikin ev cîhaz ya we ye. Cîhazên xirab bi gelemperî di LANê de xwe vedişêrin.';

  @override
  String get rule_arp_spoofing_title => 'Xapandina ARP hat dîtin';

  @override
  String get rule_arp_spoofing_desc =>
      'Çend navnîşanên MAC heman navnîşana IP dixwazin. Dibe ku êrîşkarek tîrafîka we digire.';

  @override
  String get rule_arp_spoofing_rec =>
      'Biçin torek din an tavilê VPN bikar bînin.';

  @override
  String get rule_dns_hijacking_title => 'Revandina DNS hat dîtin';

  @override
  String get rule_dns_hijacking_desc =>
      'Pirsên DNS ya we ber bi serverek nediyar ve têne zivirandin. Ev dihêle êrîşkarek kontrol bike hûn kîjan malperan biçin.';

  @override
  String get rule_dns_hijacking_rec =>
      'Tavilê biçin ser VPNê. Pirsên DNS ya we têne destwerdan.';

  @override
  String get rule_dns_check_unavailable_title => 'Kontrola DNS nehat kirin';

  @override
  String get rule_dns_check_unavailable_desc =>
      'Testa yekpariya DNS neqediya, ji ber vê yekê ev tor ji bo revandina DNS nehat kontrolkirin. Ev ne encamek der barê tora te de ye — tê wateya ku me nekarî binêre.';

  @override
  String get rule_dns_check_unavailable_rec =>
      'Gava girêdana te stabîl bû, şopandinê dîsa bimeşîne.';

  @override
  String channelWithRating(int channel, String rating) {
    return 'kanala $channel ($rating/10)';
  }

  @override
  String lanDiscoveryEvidence(String devices) {
    return 'Hat Dîtin: $devices';
  }

  @override
  String gatewayPortsExposedEvidence(String ports) {
    return 'Portên Vekirî: $ports';
  }

  @override
  String openServiceDetectedEvidence(String ip, int port, String service) {
    return 'Armanc: $ip, Port: $port, Xizmet: $service';
  }

  @override
  String lanDeviceDiscoveredEvidence(String ip, String mac, String vendor) {
    return 'IP: $ip, MAC: $mac, Hilberîner: $vendor';
  }

  @override
  String evidenceNoEncryption(String network) {
    return 'Xala gihîştinê ji bo $network ti şîfrekirinê îlan nake.';
  }

  @override
  String lanDiscoveryDesc(int count) {
    return 'Tarandina çalak $count cîhaz li ser vê torê nas kir.';
  }

  @override
  String gatewayPortsExposedDesc(String ip) {
    return 'Host $ip portên vekirî hene ku dibe ku qels bin.';
  }

  @override
  String openServiceDetectedDesc(String ip, String service, int port) {
    return 'Host $ip li ser portê $port $service dixebitîne.';
  }

  @override
  String get genericErrorMessage => 'Çewtiyek çêbû.';

  @override
  String get networkErrorMessage =>
      'Çewtiya torê — ji kerema xwe girêdana xwe kontrol bike.';

  @override
  String get permissionDeniedMessage => 'Destûr hat redkirin.';

  @override
  String get storageErrorMessage => 'Çewtiya bîrê.';

  @override
  String get securityErrorMessage => 'Kontrola ewlehiyê bi ser neket.';

  @override
  String get hardenRouterTaskTitle => 'Routerê xurt bike';

  @override
  String get hardenRouterTaskDesc =>
      'Routera xwe li hember xalên qels ên belavbûyî biparêze.';

  @override
  String get enableWpa3TaskTitle => 'WPA3 çalak bike';

  @override
  String get enableWpa3TaskDesc =>
      'Ji bo şîfrekirina xurttir derbasî WPA3 bibe.';

  @override
  String get disableWpsTaskTitle => 'WPS bide sekinandin';

  @override
  String get disableWpsTaskDesc =>
      'WPS rawestîne daku êrîşên şîfreya PIN werin astengkirin.';

  @override
  String get changeDefaultPasswordsTaskTitle => 'Şîfreyên bingehîn biguherîne';

  @override
  String get changeDefaultPasswordsTaskDesc =>
      'Agahiyên têketinê yên rêveberiyê biguherîne.';

  @override
  String get runSpeedTestTaskTitle => 'Testa lezê bike';

  @override
  String get runSpeedTestTaskDesc =>
      'Kontrol bike ka leza te wekî ya tê xwestin e yan na.';

  @override
  String get optimizeChannelTaskTitle => 'Qanala WiFi baştir bike';

  @override
  String get optimizeChannelTaskDesc =>
      'Derbasî qanaleke WiFi ya kêmtir qelebalix bibe.';

  @override
  String get lanViewListLabel => 'Lîste';

  @override
  String get lanViewMapLabel => 'Nexşe';

  @override
  String get speedHubTitle => 'Lez';

  @override
  String get breachMonitorTitle => 'Çavdêra derketinê';

  @override
  String get breachMonitorSubtitle => 'Kontrol bike ka şîfreyek derketiye';

  @override
  String get breachInputLabel => 'Şîfreya ku tê kontrolkirin';

  @override
  String get breachCheckButton => 'Şîfreyê kontrol bike';

  @override
  String get breachCheckingButton => 'Tê kontrolkirin...';

  @override
  String get breachResultSafeTitle => 'Nehat dîtin';

  @override
  String get breachResultCompromisedTitle => 'Xeternak';

  @override
  String get breachResultSafe =>
      'Ev şîfre di tu derketina daneyên naskirî de nehat dîtin. Ev garantî nake ku ew bihêz e — şîfreyên dirêj û yekta hilbijêre.';

  @override
  String breachResultCompromised(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ev şîfre di $countString tomarên derketinê yên naskirî de xuya dibe. Li her derê bikaranîna wê rawestîne û tavilê biguherîne.';
  }

  @override
  String get breachAdvice =>
      'Bi şîfreyek yekta biguherîne û li ser hesabên bandorbûyî pejirandina du-gavî çalak bike.';

  @override
  String get breachError =>
      'Kontrola derketinê biserneket. Girêdana xwe kontrol bike û dîsa biceribîne.';

  @override
  String get breachPrivacyNote =>
      'Tenê pêşgireke hash ya 5-tîpî tê şandin. Şîfreya te qet ji vê cîhazê dernakeve.';

  @override
  String get breachWhatTitle => 'Ev çi ye?';

  @override
  String get breachWhatBody =>
      'Bi salan re gelek malper hatin hakkirin, û milyaran şîfre hatin dizîn û li înternetê belav bûn. Êrîşkar van lîsteyên amade bikar tînin da ku hesaban dest bixin. Ev amûr ji te re dibêje ka şîfreyek ku tu bikar tînî di wan lîsteyên derketinê de heye yan na. Ger hebe, ew şîfre êdî ne ewle ye û divê were guhertin.';

  @override
  String get breachHowTitle => 'Çawa dixebite?';

  @override
  String get breachStep1 =>
      'Şîfreya ku tu dinivîsî li ser vê cîhazê dibe şopek vegernebar (hashek SHA-1).';

  @override
  String get breachStep2 =>
      'Tenê 5 tîpên pêşîn ên wê şopê ji servîsa \'Have I Been Pwned\' re têne şandin. Servîs bi hezaran şopên gengaz ên ku bi wan 5 tîpan dest pê dikin vedigerîne.';

  @override
  String get breachStep3 =>
      'Kîjan şop a şîfreya te ye bi tevahî li ser vê cîhazê tê berhevkirin. Servîs qet nikare fêr bibe ku te kîjan şîfre pirsî.';

  @override
  String get breachSafetyTitle => 'Çima nivîsandina şîfreya te ewle ye';

  @override
  String get breachSafety1 =>
      'Şîfre bi xwe qet ji cîhaza te dernakeve — tenê pêşgireke şopê ya 5-tîpî bi înternetê re tê şandin.';

  @override
  String get breachSafety2 =>
      'Ev pêşgira 5-tîpî bi hezaran şîfreyên cuda re hevpar e; ne nasnameya te ne jî şîfreya te eşkere dike (k-anonîmî).';

  @override
  String get breachSafety3 =>
      'Şîfre qet nayê tomarkirin an qeydkirin, û gava ku kontrol diqede tavilê ji ekranê tê jêbirin.';

  @override
  String get breachTransparencyLabel => 'Tişta tenê ku tê şandin';

  @override
  String get breachTransparencyEmpty =>
      'Şîfreyek binivîse; 5 tîpên ku dê werin şandin dê li vir zindî xuya bibin.';

  @override
  String get breachTransparencyHint =>
      'Ev 5 tîp tenê destpêka şopa şîfreya te ne — şîfre ji wan nayê ji nû ve avakirin.';

  @override
  String get dnsInfoDohTitle => 'DNS over HTTPS (DoH)';

  @override
  String get dnsInfoDohDesc =>
      'DoH lêpirsînên DNS di nav trafîka HTTPS ya asayî de şîfre dike. \"Tê gihîştin\" tenê nîşan dide ku ev tor destûrê dide DoH, ne ku telefona te bi kar tîne. Ji bo şîfrekirina lêpirsînên telefonê, DNS ya Taybet di mîhengên Android de veke.';

  @override
  String get dnsInfoDotTitle => 'DNS over TLS (DoT)';

  @override
  String get dnsInfoDotDesc =>
      'DoT jî lêgerînên DNSê yên te şîfre dike, lê vê yekê li ser kanalek şîfrekirî ya cuda li portê 853 dike. Armanc heman e: parastina nepenîtiya lêgerînên DNSê. Hin tor portê 853 asteng dikin — wê demê tu \'Astengkirî\' dibînî û cîhaza te dibe ku vegere DNSa neşîfrekirî.';

  @override
  String get dashSsidHidden => 'Navê torê veşartî ye';

  @override
  String get dashConnDetailCopyHint => 'Ji bo kopîkirinê li nirxekê bide';

  @override
  String dashValueCopied(String label) {
    return '$label hat kopîkirin';
  }

  @override
  String get planSpeedEnterCta => 'Leza pakêta min binivîse';

  @override
  String get planSpeedSheetHint =>
      'Leza daxistinê ya pakêta te ya înternetê. Li ser fatûreyê an di sepana operator de dinivîse.';

  @override
  String get planSpeedPlanLabel => 'Pîlan';

  @override
  String get planSpeedMeasuredLabel => 'Navîn';

  @override
  String planSpeedPercentOfPlan(int percent) {
    return '%$percent ya plansaziya te';
  }

  @override
  String get ispEvidenceTitle => 'Torcav — belgeya leza înternetê';

  @override
  String get ispEvidenceGeneratedAt => 'Hatî çêkirin';

  @override
  String get ispEvidenceBest => 'Pîvandina herî baş';

  @override
  String get ispEvidenceSamples => 'Pîvandin';

  @override
  String get ispEvidenceDisclaimer =>
      'Têbînî: ev pîvan li ser vê telefonê bi Torcav û bi Wi-Fi\'ya malê hatine girtin. Encamên yekane li gorî saetê û rewşa Wi-Fi diguherin. Ev rapor leza pîvayî tomar dike; tu encameke qanûnî garantî nake.';

  @override
  String get scheduledSpeedTestLabel => 'Rojê du caran lezê bipîve';

  @override
  String get scheduledSpeedTestDesc =>
      'Tenê li ser Wi-Fi, ji bo her pîvanê herî zêde 100 MB. Daneyên mobîl bi kar nayîne.';

  @override
  String get reviewLanDevicesTaskTitle => 'Amûrên li ser tora xwe binirxîne';

  @override
  String get reviewLanDevicesTaskDesc =>
      'Lîsteya LAN veke û pê bawer be ku tu her amûrê û her karûbarê vekirî nas dikî.';

  @override
  String get reviewTrustedNetworkTaskTitle =>
      'Vê tora pêbawer ji nû ve kontrol bike';

  @override
  String get reviewTrustedNetworkTaskDesc =>
      'Ji dema ku te pê bawer kir ve şopa wê hatiye guhertin. Piştrast bike ku ew hîn jî heman tor e.';

  @override
  String get leaveNetworkTaskTitle => 'Ji vê torê derkeve';

  @override
  String get leaveNetworkTaskDesc =>
      'Trafîka li vir dibe ku were girtin. Tu mîhengek rûterê vê çareser nake — girêdanê qut bike û daneya mobîl an torek pêbawer bikar bîne.';

  @override
  String get showPasswordTooltip => 'Şîfreyê nîşan bide';

  @override
  String get hidePasswordTooltip => 'Şîfreyê veşêre';

  @override
  String get placementNoSurvey => 'Di vê meşê de pîvan tune';

  @override
  String get placementGoodCoverage => 'Cihên ku lê geriyayî baş digirin';

  @override
  String get placementGoodCoverageDetail => 'Ne hewce ye ku modemê bar bikî.';

  @override
  String get placementRelocate => 'Modemê nêzî cihê qels bike';

  @override
  String get placementRelocateDetail =>
      'Cihên qels li cem hev in. Modemê heta nîvê rê ber bi wir ve bibe; ji televîzyon, mîkrodalga û sarincê dûr bigire.';

  @override
  String get placementAddMesh => 'Barkirina modemê têrê nake';

  @override
  String get placementAddMeshDetail =>
      'Cihên qels belav bûne. Di navbera modem û cihên qels de amûreke mesh deyne.';

  @override
  String placementDeadZoneCount(int dead, int total) {
    return 'Ji $total cihên pîvandî $dead qels bûn';
  }

  @override
  String get healthReportTitle => 'Tenduristiya tora malê';

  @override
  String get healthDialWifi => 'Wi-Fi';

  @override
  String get healthDialSecurity => 'Ewlehî';

  @override
  String get healthDialInternet => 'Înternet';

  @override
  String get healthDialLan => 'Cîhazên li torê';

  @override
  String get healthHeadlineGreat => 'Tora te ya malê di rewşeke baş de ye.';

  @override
  String healthHeadlineFocus(String dial) {
    return 'Qada ku divê tu bala xwe bidiyê: $dial.';
  }

  @override
  String healthHeadlineAttention(String dial) {
    return 'Pêşî li vê binêre: $dial.';
  }

  @override
  String get healthActionMonthlyRecheck =>
      'Vê raporê mehane dubare bike da ku ger tiştek xera bibe tu pê hesiyayî.';

  @override
  String get healthActionWifi =>
      'Rûterê bilindtir û dûrî tiştên metalî yên mezin bike, an li cihê ku sînyal dikeve girêkek mesh zêde bike.';

  @override
  String get healthActionSecurity =>
      'Di ekrana Rewşê de li rêza Ewlehiyê bixe; ez gav bi gav vedibêjim çi bikî.';

  @override
  String get healthActionInternet =>
      'Di ekrana Rewşê de li nûkirinê bixe; ez sedema hêdîbûnê dibînim.';

  @override
  String healthActionLanRisky(String ip, String vendor) {
    return 'Cîhaza li $ip ($vendor) xeternak xuya dike. Di tabloya Cîhazan de lê bixe, sedem li wir e.';
  }

  @override
  String get healthActionLanCaution =>
      'Li ser çend cîhazan derîyek vekirî heye. Di tabloya Cîhazan de dibînî kîjan in.';

  @override
  String get healthActionShare =>
      'Heke kesek din torê bi rê ve dibe, vê kurteyê jê re bişîne.';

  @override
  String get healthReportShare => 'Kurteyê bişîne';

  @override
  String get healthReportEmpty =>
      'Pêşî şopandineke Wi-Fi bike — rapor ji tiştên ku amûrên din pîvandine tê çêkirin.';

  @override
  String a11ySignalTrend(int quality, int count, int rssi) {
    return 'ji sedî $quality kalîte, $count nimûneyên dawî, ya dawî $rssi dBm';
  }

  @override
  String get a11ySignalTrendUnknown => 'hêj xwendina sînyalê tune';

  @override
  String a11yScoreTrend(int score, int count) {
    return 'ya dawî $score ji 100, $count xal hatine tomarkirin';
  }

  @override
  String get a11yScoreTrendEmpty => 'hêj dîrok tune';

  @override
  String a11yChannelBars(int count, int channel, String rating) {
    return '$count kanal hatin nirxandin, ya çêtirîn kanala $channel bi $rating ji 10';
  }

  @override
  String get a11yChannelBarsEmpty => 'hêj nirxandina kanalê tune';

  @override
  String a11yThreatEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bûyerên ewlehiyê',
      one: '1 bûyera ewlehiyê',
      zero: 'bûyerên ewlehiyê yên dawî tune',
    );
    return '$_temp0';
  }

  @override
  String a11ySpeedSnapshot(String down, String up) {
    return 'daxistin $down megabît, barkirin $up megabît';
  }

  @override
  String get a11ySpeedSnapshotEmpty => 'hêj testa leza tune';

  @override
  String a11ySpectrumChart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'di vê bendê de $count tor',
      one: 'di vê bendê de 1 tor',
      zero: 'di vê bendê de tu tor xuya nake',
    );
    return '$_temp0, li gorî kanal û firehiyê hatiye xêzkirin';
  }

  @override
  String a11yHourlyChart(int count, int channels) {
    return 'Kalîteya kanalê li gorî demjimêrê: $count nimûne li ser $channels kanalan';
  }

  @override
  String get a11yHourlyChartEmpty => 'hêj dîroka demjimêrî tune';

  @override
  String a11yChannelHistoryChart(int count, int channels) {
    return 'Dîroka kalîteya kanalê: $count nimûne li ser $channels kanalan';
  }

  @override
  String a11yCoverageMap(int count, int weak) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pîvan',
      one: '1 pîvan',
      zero: 'hêj pîvan tune',
    );
    return 'Nexşeya berfirehiyê: $_temp0, $weak ji wan qels';
  }

  @override
  String get failureGeneric => 'Tiştek çewt çû. Dîsa biceribîne.';

  @override
  String get failureHostnameNotFound => 'Ev amûr navê hostê belav nake.';

  @override
  String get failureOsUnknown =>
      'Ji portên vekirî pergala xebitandinê nehat destnîşankirin.';

  @override
  String get failureNetworkNotFound => 'Ew tor êdî ne di nav rêzê de ye.';

  @override
  String get failureLocationPermission =>
      'Li Androidê şopandina Wi-Fi destûra cihî dixwaze. Ji mîhengên pergalê bide û dîsa biceribîne.';

  @override
  String get failureScanUnavailable =>
      'Encamên şopandinê nehatin xwendin. Kontrol bike ka Cih di mîhengên pergalê de vekirî ye.';

  @override
  String get failureNoNetworksFound =>
      'Tu tora Wi-Fi nehat dîtin. Kontrol bike ka Wi-Fi û Cih her du jî vekirî ne.';

  @override
  String get failureScanConsentRequired =>
      'Şopandina tora te pêşî erêkirina te dixwaze.';

  @override
  String get failureScanTargetTooLarge =>
      'Ev rêze ji bo şopandinê pir fireh e. Li ser jêr-tora /24 an biçûktir bimîne.';

  @override
  String get failureDeepScanBlocked =>
      'Dema Moda Ewlehiya Hişk vekirî be şopandina kûr girtî ye.';

  @override
  String get failureScanTargetNotLocal =>
      'Ev amûr li derveyî tora te ya herêmî ye, ji ber vê yekê Torcav wê naşopîne.';

  @override
  String get dataCatWifiScanHistory => 'Dîroka şopandina Wi-Fi';

  @override
  String get dataCatSpeedTests => 'Encamên testa lezê';

  @override
  String get dataCatDiagnoses => 'Dîroka teşhîsê';

  @override
  String get categoryDiagnosisHistory => 'Dîroka teşhîsê';

  @override
  String get dataCatSecurityEvents => 'Bûyerên ewlehiyê';

  @override
  String get dataCatKnownNetworks => 'Torên naskirî û pêbawer';

  @override
  String get dataCatChannelRatings => 'Dîroka nirxandina kanalê';

  @override
  String get dataCatHeatmapSessions => 'Danişînên nexşeya germahiyê';

  @override
  String get dataCatLanScan => 'Şopandina LAN (ya dawî)';

  @override
  String get dataCatDeviceLabels => 'Guhertinên navê amûran';

  @override
  String get dataCatPinnedNetworks => 'Torên pêvekirî';

  @override
  String get dataCatScoreHistory => 'Dîroka puana ewlehiyê';

  @override
  String get dataCatNetworkContexts => 'Guhertinên çarçoveya torê';

  @override
  String get dataCatRouterHardening => 'Pêşketina hişkkirina rûterê';

  @override
  String get risksBullet7 =>
      'Heke DNS-a taybet (moda hişk) vekirî be, DNS-a bilez dest pê nake: Android nikare herduyan bi hev re bimeşîne û tu sepan nikaribe navnîşanan bibîne. Heke dema ew dixebite DNS-a taybet were vekirin, DNS-a bilez xwe digire.';

  @override
  String get callHealthAdviceSymmetricNat =>
      'Tora te (modem an operator) NAT-a sîmetrîk bikar tîne, lewma gotûbêj dibe ku bi rêya serverekî navîn biçin. Heke pirsgirêk hebe, bi daneya mobîl biceribîne.';

  @override
  String get callHealthAdviceJitter =>
      'Guherîn an daxwazên bêbersiv kalîteya gotûbêjê sînor dikin. Li Wi-Fi nêzîkî modemê bibe û 5 GHz hilbijêre; di dema gotûbêjê de daxistinên mezin rawestîne.';

  @override
  String get storageEphemeralNotice =>
      'Embara ewle nehat vekirin, ji ber vê yekê mîhengên ku niha têne guhertin nayên tomarkirin. Daneyên we yên berê saxlem in; ji nû ve destpêkirina telefonê bi gelemperî vê çareser dike.';

  @override
  String get deviceNicknameAdd => 'Navê vê cîhazê deyne';

  @override
  String get deviceNicknameEdit => 'Navê biguherîne';

  @override
  String get deviceNicknameDialogTitle => 'Navê cîhazê';

  @override
  String get deviceNicknameHint => 'mînak tableta Ayşê';

  @override
  String get deviceNicknameClear => 'Navê rake';

  @override
  String get wifiShareTitle => 'Wi-Fi parve bike';

  @override
  String get wifiShareIntro =>
      'Ji bo tora xwe koda QR çêbikin. Mêvan kameraya telefonê ber bi wê ve digirin û bi yek pêlêkirinê girê didin.';

  @override
  String get wifiShareSsidLabel => 'Navê torê (SSID)';

  @override
  String get wifiShareSecurityLabel => 'Ewlehî';

  @override
  String get wifiShareSecurityWpa => 'WPA / WPA2 / WPA3';

  @override
  String get wifiShareSecurityWep => 'WEP (kevn)';

  @override
  String get wifiShareSecurityOpen => 'Vekirî (bê şîfre)';

  @override
  String get wifiSharePasswordLabel => 'Şîfreya Wi-Fi';

  @override
  String get wifiShareTogglePassword => 'Şîfreyê nîşan bide/veşêre';

  @override
  String get wifiShareHiddenLabel => 'Tora veşartî';

  @override
  String get wifiShareMissingSsid => 'Ji bo çêkirina kodê navê torê binivîsin.';

  @override
  String get wifiSharePasswordShort => 'Şîfreyên Wi-Fi herî kêm 8 tîp in.';

  @override
  String get wifiSharePasswordLong => 'Şîfreyên Wi-Fi herî zêde 64 tîp in.';

  @override
  String get wifiShareScanHint =>
      'Kameraya li ser telefona mêvan vekin û ber bi kodê ve bigirin.';

  @override
  String get wifiShareButton => 'Kodê parve bike';

  @override
  String wifiShareMessage(String ssid) {
    return 'Ji bo girêdana bi \"$ssid\" re skan bikin';
  }

  @override
  String get wifiSharePrivacyNote =>
      'Şîfre ji aliyê Torcav ve li tu derê nayê tomarkirin an şandin. Ji bîr nekin ku her kesê ku kod an wêneya wê hebe dikare bi tora we ve girê bide.';

  @override
  String get statusLevelGood => 'Baş';

  @override
  String get statusLevelAttention => 'Baldarî';

  @override
  String get statusLevelProblem => 'Pirsgirêk';

  @override
  String get statusLevelUnknown => 'Nayê zanîn';

  @override
  String get statusTitleHealthy => 'Girêdana te baş e';

  @override
  String get statusTitleDisconnected => 'Tu bi Wi-Fi ve ne girêdayî yî';

  @override
  String get statusBodyDisconnected =>
      'Dema tu bi torekê Wi-Fi ve girê bidî, rewşa wê li vir xuya dibe.';

  @override
  String get statusTitleWeakSignal => 'Sînyala Wi-Fi ya te qels e';

  @override
  String get statusTitleCrowdedChannel => 'Kanala modema te qerebalix e';

  @override
  String get statusTitleBufferbloat => 'Dema barkirî be girêdana te disekine';

  @override
  String get statusTitleIspSlow => 'Xeta te hêdî ye';

  @override
  String get statusTitleSlowDns => 'Rûpel dereng vedibin';

  @override
  String get statusCauseHealthy => 'Sînyal û girêdana te niha baş xuya dikin.';

  @override
  String get statusCauseWeakSignal =>
      'Telefona te ji modemê dûr e an di navberê de gelek dîwar hene.';

  @override
  String get statusCauseCrowdedChannel =>
      'Torên derdorê heman kanalê parve dikin; ev leza te kêm dike.';

  @override
  String get statusCauseBufferbloat =>
      'Dema tiştek tê daxistin, gazî û lîstik dereng dibin.';

  @override
  String get statusCauseIspSlow =>
      'Wi-Fi ya te saxlem e; hêdîbûn li aliyê operatorê xuya dike.';

  @override
  String get statusCauseSlowDns =>
      'Dîtina navnîşanên înternetê (DNS) dirêj dikişîne.';

  @override
  String get statusSpeedTestCta => 'Testa lezê bike';

  @override
  String statusOtherIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count pirsgirêkên biçûk ên din',
      one: '+1 pirsgirêka biçûk a din',
    );
    return '$_temp0';
  }

  @override
  String get statusHideOtherIssues => 'Pirsgirêkên biçûk veşêre';

  @override
  String get statusRevealSsid => 'Destûr bide da ku navê torê bibînî';

  @override
  String get tileSpeed => 'Lez';

  @override
  String get tileSecurity => 'Ewlehî';

  @override
  String get signalStrong => 'Bihêz';

  @override
  String get signalFair => 'Navîn';

  @override
  String get signalWeak => 'Qels';

  @override
  String get signalCaptionFair => 'Carinan dibe ku hêdî bibe';

  @override
  String get signalCaptionWeak => 'Dibe ku lez kêm bibe';

  @override
  String get speedNotMeasured => 'Nehatiye pîvan';

  @override
  String securityCaptionAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hişyarî',
      one: '1 hişyarî',
    );
    return '$_temp0';
  }

  @override
  String get securityCaptionModerate => 'Dikare xurtir be';

  @override
  String get securityCaptionAtRisk => 'Parastina qels';

  @override
  String get connCompareBasis =>
      'Berawird li gorî hêza sînyalê ye, ne pîvana lezê.';

  @override
  String get fixGuideTitleWeakSignal => 'Sînyalê xurt bike';

  @override
  String get fixGuideTitleCrowdedChannel => 'Kanalê biguherîne';

  @override
  String get fixGuideTitleBufferbloat => 'Derengiya di barê de kêm bike';

  @override
  String get fixGuideTitleIspSlow => 'Ji operatorê re ragihîne';

  @override
  String get fixGuideTitleSlowDns => 'DNS bilezîne';

  @override
  String get fixOpenRouterPage => 'Rûpela modemê veke';

  @override
  String fixRecommendedChannel(int channel) {
    return 'Kanala pêşniyarkirî: $channel';
  }

  @override
  String get fixOpenDnsOptimizer => 'DNS li vê telefonê biguherîne';

  @override
  String get fixOpenPlanReport => 'Raporê bibîne';

  @override
  String get fixOpenHeatmap => 'Odeyên qels li nexşeyê bibîne';

  @override
  String get fixOpenHardening => 'Alîkarê mîhengên modemê';

  @override
  String get fixOpenExpertTool => 'Pispor: amûra berfireh veke';

  @override
  String get fixHandsOffNote =>
      'Torcav destê xwe nade modema te; guhertinê tu dikî. Şîfreya modemê nakeve sepanê, rûpel di geroka te de vedibe.';

  @override
  String get fixRecheckCta => 'Min kir, dîsa bipîve';

  @override
  String get fixRecheckRunning => 'Dîsa tê pîvan…';

  @override
  String get fixRecheckRunningBody =>
      'Bi heman testan em kontrol dikin ka guhertin kêrhatî bû yan na.';

  @override
  String get fixRecheckFailed => 'Pîvan nehat qedandin.';

  @override
  String get fixResultFixed => 'Çareser bû';

  @override
  String get fixResultFixedBody => 'Ev pirsgirêk êdî di pîvanan de xuya nake.';

  @override
  String get fixResultImproved => 'Hinekî baştir bû';

  @override
  String get fixResultImprovedBody =>
      'Pirsgirêk kêm bû lê bi temamî neçû. Gavên mayî jî biceribîne.';

  @override
  String get fixResultUnchanged => 'Hê jî wek berê ye';

  @override
  String get fixResultUnchangedBody =>
      'Pîvan neguherîn. Piştrast be ku mîheng hate tomarkirin, an gava din biceribîne.';

  @override
  String fixNextCause(String cause) {
    return 'Sedema gengaz a din: $cause';
  }

  @override
  String get fixBefore => 'Berê';

  @override
  String get fixAfter => 'Niha';

  @override
  String get fixBackToStatus => 'Vegere rewşê';

  @override
  String get fixTryAgain => 'Dîsa bipîve';

  @override
  String get toolsNearbyNetworks => 'Torên derdorê';

  @override
  String get settingsPlanSpeed => 'Leza pakêta min';

  @override
  String get settingsPlanSpeedNotSet => 'Nehatiye danîn';

  @override
  String get settingsAdvanced => 'Pêşketî';

  @override
  String get onboardingIntroTitle =>
      'Em ê ji te re bêjin çima înterneta te hêdî ye.';

  @override
  String get onboardingIntroBody =>
      'Zanîna teknîkî ne pêwîst e. Torcav kontrol dike, sedemê dibîne û nîşan dide ka tu çi bikî.';

  @override
  String get onboardingPromisePlain => 'Pirsgirêkê bi zimanekî sade dibêje';

  @override
  String get onboardingPromiseSteps =>
      'Gav bi gav nîşan dide ka tu çawa çareser bikî';

  @override
  String get onboardingPromisePrivate =>
      'Daneyên te li vê telefonê dimînin; hesab ne pêwîst e';

  @override
  String get onboardingLocationWhyTitle =>
      'Ji bo dîtina navê tora te destûrek pêwîst e';

  @override
  String get onboardingLocationWhyBody =>
      'Android navên torên Wi-Fi tenê bi destûra cihê nîşanî sepanan dide.';

  @override
  String get onboardingLocationPromise =>
      'Torcav cihê te naxwîne û tomar nake; destûr tenê ji bo dîtina navên toran e.';

  @override
  String get onboardingPlanTitle => 'Pakêta înterneta te çiqas bilez e?';

  @override
  String get onboardingPlanBody =>
      'Li ser fatûreya te an di sepana operatorê te de nivîsandî ye. Em bi vê dibêjin ka tu tiştê ku tu didî distînî an na.';

  @override
  String get onboardingPlanField => 'Leza pakêtê';

  @override
  String get onboardingPlanSkip => 'Nizanim, ez ê paşê lê zêde bikim';

  @override
  String get onboardingAgreeTitle => 'Gava dawî';

  @override
  String get onboardingStart => 'Dest pê bike';

  @override
  String get onboardingContinue => 'Berdewam';

  @override
  String get statusTitleMobile => 'Tu daneyên mobîl bi kar tînî';

  @override
  String statusBodyMobile(String network) {
    return 'Înterneta te bi rêya $network tê. Dema ku tu bi Wi-Fi ve girê bidî, rewşa tora malê li vir xuya dibe.';
  }

  @override
  String get statusMobileNetworkFallback => 'tora mobîl';

  @override
  String statusUpdatedAgo(String ago) {
    return 'Nûkirin: $ago';
  }

  @override
  String get bgWatchTitle => 'Dema ku sepan girtî bû';

  @override
  String bgWatchOutages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qutbûnên înternetê',
      one: '1 qutbûna înternetê',
    );
    return '$_temp0';
  }

  @override
  String bgWatchDnsFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pirsgirêkên DNS',
      one: '1 pirsgirêka DNS',
    );
    return '$_temp0';
  }

  @override
  String bgWatchWeakSignal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caran sînyala qels',
      one: 'carekê sînyala qels',
    );
    return '$_temp0';
  }

  @override
  String bgWatchAccessPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count xalên gihîştinê yên nenas',
      one: '1 xala gihîştinê ya nenas',
    );
    return '$_temp0';
  }

  @override
  String get bgWatchSheetTitle => 'Kontrola paşxanê — 24 demjimêrên dawî';

  @override
  String get bgWatchCheckNote =>
      'Kontrol dema ku Android destûr dide tên kirin (nêzîkî her 30 deq); dem demên kontrolê ne, ne destpêka rast a pirsgirêkê.';

  @override
  String get bgFindingInternetDown => 'Wi-Fi girêdayî bû lê înternet tune bû';

  @override
  String bgFindingInternetRestored(String since) {
    return 'Înternet vegeriya (pirsgirêk cara yekem di kontrola $since de hat dîtin)';
  }

  @override
  String get bgFindingDnsFailure => 'DNS ya modemê bersiv neda';

  @override
  String bgFindingDnsRestored(String since) {
    return 'DNS dîsa bersiv dide (pirsgirêk cara yekem di kontrola $since de hat dîtin)';
  }

  @override
  String bgFindingWeakSignal(int rssi) {
    return 'Sînyala Wi-Fi qels bû ($rssi dBm)';
  }

  @override
  String get bgFindingUnfamiliarAp =>
      'Telefon bi xaleke gihîştinê ya ku berê li ser vê torê nehatibû dîtin ve girê da';

  @override
  String bgFindingEnvShift(int from, int to) {
    return 'Torên nêzîk ji $from bûn $to';
  }

  @override
  String get monitorNoInternetTitle => 'Li ser Wi-Fi înternet tune';

  @override
  String get monitorNoInternetBody =>
      'Telefona te bi Wi-Fi ve girêdayî ye lê nagihîje înternetê. Ji nû ve destpêkirina modemê bi gelemperî alîkar e; hûrgilî di Torcav de ne.';

  @override
  String get monitorDnsFailureTitle => 'DNS ya modema te bersiv nade';

  @override
  String get monitorDnsFailureBody =>
      'Înternet tê gihîştin, lê navên malperan nayên çareserkirin. Ji bo gavên çareseriyê Torcav veke.';

  @override
  String bgLastCheck(String ago) {
    return 'Kontrola dawî: $ago';
  }

  @override
  String get bgNeverRan => 'Hêj tu kontrol nehatiye kirin';

  @override
  String get bgStartFailed => 'Şopandina paşxanê nehat destpêkirin.';

  @override
  String get apWatchTitle => 'Şopandina xala gihîştinê';

  @override
  String get apWatchOn =>
      'Vekirî — heke xaleke gihîştinê ya nenas tevlî tora te bibe, agahdar dike.';

  @override
  String get apWatchOff =>
      'Pêdivî bi destûra cih a “Her dem destûr bide” heye; bêyî wê Android xalên gihîştinê ji kontrolên paşxanê vedişêre.';

  @override
  String get apWatchGrant => 'Destûr bide';

  @override
  String get apWatchDisclosureTitle => 'Cih di paşxanê de';

  @override
  String get apWatchDisclosureDesc =>
      'Android tenê dema ku destûra cih her dem were dayîn, di paşxanê de nîşan dide ku tu bi kîjan xala gihîştinê ya Wi-Fi ve girêdayî yî. Torcav vê tenê ji bo ferqkirina xaleke gihîştinê ya nenas bi kar tîne; cihê te nayê tomarkirin û qet ji cîhazê dernakeve.';

  @override
  String get apWatchSettingsHint =>
      'Li ser ekrana din “Her dem destûr bide” hilbijêre.';

  @override
  String get signalGraphScanNote =>
      'Sînyala torên din tenê bi şopandina Wi-Fi tê xwendin; Android vê di 2 deqîqeyan de 4 caran destûr dide, grafîk jî bi vê lezê diçe.';

  @override
  String sdMetricIspPlan(String download, String pct, String plan) {
    return '$download Mbps — %$pct ji pakêta te ya $plan Mbps';
  }

  @override
  String sdThresholdIspPlan(String healthy) {
    return 'Tendurist ≥ %$healthy ji pakêtê';
  }

  @override
  String sdMetricWifiLink(String link, String plan) {
    return 'Leza girêdana Wi-Fi: $link Mbps · pakêt: $plan Mbps';
  }

  @override
  String sdThresholdWifiLink(String needed) {
    return 'Ji bo vê pakêtê leza girêdanê ≥ $needed Mbps pêwîst e';
  }

  @override
  String get primaryCauseWifiLinkLimitedTitle =>
      'Girêdana Wi-Fi lezê sînor dike';

  @override
  String get primaryCauseWifiLinkLimitedDesc =>
      'Girêdana Wi-Fi ya telefona te bi modemê re têra hilgirtina pakêta te nake. Dibe ku xet baş be; asteng di girêdana Wi-Fi de ye.';

  @override
  String get statusTitleWifiLinkLimited => 'Wi-Fi ya te ji pakêta te hêdîtir e';

  @override
  String get statusCauseWifiLinkLimited =>
      'Xet baş xuya dike; girêdana Wi-Fi ya telefona te nikare leza tevahî hilgire.';

  @override
  String get fixGuideTitleWifiLinkLimited => 'Girêdana Wi-Fi bilez bike';

  @override
  String get categoryWifiLink => 'Girêdana Wi-Fi';

  @override
  String get sdWifiLinkLimitedWhatIs =>
      'Leza girêdanê ew lez e ku telefon û modem di hewayê de li ser li hev kirine. Daxistinên rastîn tenê digihîjin nêzîkî %60 a wê; girêdanek 72 Mbps herî zêde ~45 Mbps dide.';

  @override
  String get sdWifiLinkLimitedWhyItMatters =>
      'Heke leza girêdanê ji ya ku pakêta te hewce dike kêmtir be, asteng ne operator e; gilî bikî, bi heqî bersiva \"xeta we normal e\" tê.';

  @override
  String get sdWifiLinkLimitedHowToFix1 =>
      'Heke modema te tora 5 GHz hebe (pir caran heman nav bi \"5G\"), pê ve girêde; bi gelemperî çend qat bileztir e.';

  @override
  String get sdWifiLinkLimitedHowToFix2 =>
      'Li cem modemê dîsa bipîve; heke lez pir zêde bibe, sînor dûrahî an dîwar in.';

  @override
  String get sdWifiLinkLimitedHowToFix3 =>
      'Telefonên kevn û cîhazên tenê 2,4 GHz bi Wi-Fi nagihîjin lezên pakêtê yên bilind; dibe ku kablo an cîhazek nûtir pêwîst be.';

  @override
  String get sdWifiLinkLimitedHowToFix4 =>
      'Tenê heke li cem modemê û li ser 5 GHz jî hêdî bimîne, ji operatorê re ragihîne.';

  @override
  String sdWifiLinkLimitedEstimate(String max, String plan) {
    return 'Bi vê girêdanê herî zêde ~$max Mbps distînî; pakêta te $plan Mbps e.';
  }

  @override
  String speedTestMobileDataBody(int megabytes) {
    return 'Tu li ser daneyên mobîl î. Testek nêzîkî $megabytes MB bi kar tîne û ji kotaya te kêm dibe. Li ser Wi-Fi belaş e.';
  }

  @override
  String downloadVsPlanTitle(String mbps, int pct) {
    return 'Daxistin: $mbps Mbps — %$pct ji pakêta te';
  }

  @override
  String speedResultVsPlan(int pct, String plan) {
    return '%$pct ji pakêta te ya $plan Mbps';
  }

  @override
  String get statusCauseHealthyWithNote =>
      'Girêdana te baş e; li jêr mijarek heye ku hêjayî nihêrînê ye.';

  @override
  String get statusTitleOpenNetwork => 'Wi-Fi ya te bê şîfre ye';

  @override
  String get statusCauseOpenNetwork =>
      'Girêdana te baş e; lê her kesê nêzîk dikare bikeve vê torê û bibîne tu bi kîjan malperan ve girê didî û tiştên bê HTTPS.';

  @override
  String get statusTitleOutdatedSecurity => 'Parastina Wi-Fi ya te kevn e';

  @override
  String get statusCauseOutdatedSecurity =>
      'Girêdana te baş e; lê tor şîfrekirineke kevn (WEP/WPA) ya ku hêsan tê şikandin bi kar tîne.';

  @override
  String get statusTitlePublicNetwork => 'Tu li ser toreke giştî yî';

  @override
  String get statusCausePublicNetwork =>
      'Kesên din ên li ser vê torê dikarin bibînin tu bi kîjan malperan ve girê didî û tiştên bê HTTPS; karên wekî bankeyê ji daneyên mobîl re bihêle.';

  @override
  String get statusTitleRouterRisk =>
      'Mîhengeke ewlehiyê ya modemê divê were rastkirin';

  @override
  String get statusCauseRouterRisk =>
      'Girêdana te baş e; kontrola ewlehiyê di mîhengên modemê de pirsgirêkek dît.';

  @override
  String get secGuideOpenTitle => 'Şîfreyekê li tora xwe bike';

  @override
  String get secGuideOutdatedTitle => 'Şîfrekirinê nû bike';

  @override
  String get secGuidePublicTitle => 'Li ser tora giştî ewle bimîne';

  @override
  String get secGuideRouterTitle => 'Mîhenga modemê rast bike';

  @override
  String get secGuideRouterLogin =>
      'Rûpela rêveberiyê ya modema xwe veke (bişkoka jêrîn). Agahiyên têketinê bi gelemperî li ser etîketa binê modemê ne.';

  @override
  String get secGuideOpen2 =>
      'Di mîhenga ewlehiya bêtêl (Wi-Fi) de WPA2-Kesane an WPA3 hilbijêre û şîfreyeke herî kêm 12 tîpî diyar bike.';

  @override
  String get secGuideReconnect =>
      'Tomar bike. Cîhazên te bi şîfreya nû ji nû ve girê didin; paşê li vir dîsa kontrol bike.';

  @override
  String get secGuideOutdated2 =>
      'Cureyê ewlehiyê ji WEP an WPA biguherîne WPA2-Kesane (AES) an WPA3.';

  @override
  String get secGuideOutdated3 =>
      'Heke vebijarkek wiha tune be dibe ku modem pir kevn be; ji operatorê xwe yekî nûtir bixwaze.';

  @override
  String get secGuidePublic1 =>
      'Bankeyî, dayîn û guhertina şîfreyê ji daneyên mobîl an toreke ku tu pê bawer dikî re bihêle.';

  @override
  String get secGuidePublic2 =>
      'Li ser malperên ku di barika navnîşanê de nîşana kilîtê tune ne şîfre nenivîse.';

  @override
  String get secGuidePublic3 =>
      'Bila telefona te bi xwe bi vê torê ve girênede: di mîhengên Wi-Fi de ji bo wê \"Girêdana otomatîk\" bigire.';

  @override
  String get secGuideRouter2 =>
      'Mîhenga ku kontrola ewlehiyê nîşan da biguherîne (mînak WPS bigire). Kîjan e, di navenda ewlehiyê de tê nivîsîn.';

  @override
  String get secGuideDoneRecheck => 'Min kir — dîsa kontrol bike';

  @override
  String get secGuideOpenSecurity => 'Hemû kontrolên ewlehiyê bibîne';

  @override
  String get statusWhatToDoCta => 'Ez dikarim çi bikim?';

  @override
  String get secGuideGotIt => 'Min fêm kir';

  @override
  String get secGuideThisIsHome => 'Ev tora min a malê ye';

  @override
  String get ispEvidenceSpread => 'Herî kêm / navîn / herî zêde';

  @override
  String get ispEvidenceEvening => 'Êvar (19:00–24:00)';

  @override
  String get ispEvidenceDaytime => 'Rojê ya mayî';

  @override
  String ispEvidenceTestsCount(int count) {
    return '$count pîvan';
  }

  @override
  String get ispEvidenceServer =>
      'Servera pîvanê: Cloudflare (speed.cloudflare.com), bi sepana Torcav. Ev ne pîvaneke fermî ye.';

  @override
  String get ispEvidenceNextStepsHeader => 'Tu dikarî çi bikî';

  @override
  String get ispEvidenceStepIsp =>
      'Bi vê raporê serî li xizmeta xerîdar a operatorê xwe bide û hejmareke tomarê bistîne.';

  @override
  String get ispEvidenceStepBtkTest =>
      'Ji heman navnîşanê bi sepana fermî ya Testa Lezê ya BTKê jî bipîve û encamê biparêze; heke dikarî, bi kabloyê bi modemê ve girêdayî.';

  @override
  String get ispEvidenceStepEscalate =>
      'Heke çareser nebe, tu dikarî ji BTKê re (bi rêya e-Devlet) gilî bikî û ji bo nakokiyên fatûreyê serî li Lijneya Hakem a Xerîdaran (Tüketici Hakem Heyeti) bidî.';

  @override
  String get ispEvidenceStepOfficialTest =>
      'Heke saziya ragihandinê ya welatê te testeke lezê ya fermî hebe, ji heman navnîşanê bi wê jî bipîve û encamê biparêze; heke dikarî, bi kabloyê bi modemê ve girêdayî.';

  @override
  String get ispEvidenceStepRegulator =>
      'Heke çareser nebe, tu dikarî serî li saziya ragihandinê an saziya parastina xerîdaran a welatê xwe bidî.';

  @override
  String get devicesIntroTitle => 'Bibîne kî bi Wi-Fi ya te ve girêdayî ye';

  @override
  String get devicesIntroBody =>
      'Torcav cîhazên ku li ser tora te bersiv didin rêz dike. Li ser wan tiştek nayê guhertin.';

  @override
  String get devicesIntroCta => 'Cîhazan bibîne';

  @override
  String devicesOnNetworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cîhaz girêdayî ne',
      zero: 'Cîhaz nehat dîtin',
    );
    return '$_temp0';
  }

  @override
  String get deviceThisPhone => 'Ev telefon';

  @override
  String get deviceRouter => 'Modem';

  @override
  String get securityCalmChecking => 'Tê kontrolkirin…';

  @override
  String get securityCalmSecure => 'Tora te parastî xuya dike';

  @override
  String get securityCalmAttention => 'Çend mijar hene ku hêjayî nihêrînê ne';

  @override
  String get securityCalmCritical =>
      'Pirsgirêkeke ewlehiyê heye ku divê were rastkirin';

  @override
  String securityCalmSummary(int score, int alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      alerts,
      locale: localeName,
      other: '$alerts hişyarî',
      zero: 'hişyarî tune',
    );
    return 'Puana ewlehiyê $score/100 · $_temp0';
  }

  @override
  String get reportsMaskIdentifiersTitle => 'Nasnameyên cîhazan veşêre';

  @override
  String get offerProbeTitle => 'Ez delîlan bixweber berhev bikim?';

  @override
  String get offerProbeBody =>
      'Rojê du caran, tenê li ser Wi-Fi dipîve; daneyên mobîl bi kar nayîne. Piştî çend rojan raporek çêdibe ku tu nîşanî operatorê bidî.';

  @override
  String get offerWatchTitle => 'Dema sepan girtî ye jî ez çavdêriyê bikim?';

  @override
  String get offerWatchBody =>
      'Torcav nêzîkî her 30 deqîqeyan kontrol dike ka înternet û DNS bersiv didin, û heke rawestin agahdarî dişîne. Android dikare ji bo baterî kontrolan dereng bixe.';

  @override
  String get offerTurnOn => 'Veke';

  @override
  String get measuredOnWifi => 'Wi-Fi';

  @override
  String measuredOnWifiNamed(String ssid) {
    return 'Wi-Fi · $ssid';
  }

  @override
  String get measuredOnMobile => 'Daneya mobîl';

  @override
  String measuredOnMobileNamed(String operator) {
    return 'Daneya mobîl · $operator';
  }

  @override
  String get measuredOnEthernet => 'Kablo';

  @override
  String get measuredOnUnknown => 'Girêdan nehatiye tomarkirin';

  @override
  String speedMeasuredOnMobileNote(String where) {
    return 'Bi $where hate pîvan — bi pakêta înterneta malê re nayê berhevkirin.';
  }

  @override
  String speedMeasuredOnOtherNote(String where) {
    return 'Li ser $where hate pîvan — ne tora te ya malê ye, bi pakêta te re nehat berhevkirin.';
  }

  @override
  String ispEvidenceMeasuredOn(String networks) {
    return 'Cihê pîvanê: $networks (Wi-Fi ya malê). Encamên daneya mobîl ne tê de ne.';
  }

  @override
  String ispEvidenceWifiLink(int dbm, int linkMbps) {
    return 'Wi-Fi di dema pîvanan de: sînyala navîn $dbm dBm, leza girêdanê $linkMbps Mbps.';
  }

  @override
  String get whatItDoesNotBullet4 =>
      'Malperên astengkirî venake: DNS nayê şîfrekirin û astengiyên operatorê wekî xwe dimînin. Ji bo navekî astengkirî gerok li şûna rûpela astengiyê piştî çend saniyeyan xeletiya \"nehat dîtin\" nîşan dide.';

  @override
  String get risksBullet8 =>
      'Cloudflare û Quad9 cihê te yê nêzîkî naşînin, ji ber vê yekê hin xizmet (axaftina vîdyoyî, weşan) dibe ku te bişînin pêşkêşkereke hinekî dûrtir; ev dikare çend deh ms zêde bike. Google û OpenDNS wê dişînin.';

  @override
  String get stabilizerLatencyRiseTitle => 'Derengî zêde bû';

  @override
  String stabilizerLatencyRiseBody(String latency, String baseline) {
    return 'Derengî $latency ms e; li vê torê bi gelemperî $baseline ms e. Ev bi gelemperî tê wê wateyê ku xet tije ye: daxistineke mezin, paşkeftek an cîhazên din ên li ser torê. Rawestandina wan derengiyê kêm dike.';
  }

  @override
  String get stabilizerHudOffline => 'girêdan tune';

  @override
  String get stabilizerHudNoResponse => 'bersiv tune';

  @override
  String get stabilizerNoNetwork => 'Girêdan tune';

  @override
  String get stabilizerNoResponse => 'Bersiv tune';

  @override
  String get stabilizerStoppedTitle => 'DNS-a bilez rawestiya';

  @override
  String get stabilizerStoppedPrivateDnsBody =>
      'DNS-a taybet hat vekirin. Android nikare herduyan bi hev re bimeşîne; DNS-a taybet jixwe çareserkereke şîfrekirî bi kar tîne.';

  @override
  String get stabilizerStoppedRevokedBody =>
      'VPN-eke din hat vekirin, an jî VPN di mîhengan de hat qutkirin.';

  @override
  String get stabilizerUnexpectedStopBody =>
      'DNS-a bilez bêyî ku tu wê bigirî rawestiya. Dibe ku telefon ji nû ve dest pê kiribe an Android sepan girtibe. Heke tu bixwazî dîsa veke.';

  @override
  String get stabilizerPrivateDnsTitle => 'DNS-a taybet vekirî ye';

  @override
  String stabilizerPrivateDnsBody(String name) {
    return 'DNS-a taybet ($name) vekirî ye. Android nikare DNS-a bilez bi wê re bimeşîne: tu sepan nikaribe navnîşanan bibîne. DNS-a taybet jixwe çareserkereke şîfrekirî bi kar tîne, ji ber vê yekê pêdiviya te bi DNS-a bilez tune. Heke tu dîsa jî bixwazî bi kar bînî, pêşî di mîhengên telefonê de DNS-a taybet bike \"Otomatîk\".';
  }

  @override
  String get stabilizerOtherVpnTitle => 'VPN-eke din vekirî ye';

  @override
  String get stabilizerOtherVpnBody =>
      'Android di heman demê de tenê yek VPN dimeşîne. Heke tu DNS-a bilez vekî, VPN-a niha vekirî (VPN-a kar, astengkerê reklaman…) tê qutkirin û parastin an gihîştina ku ew dide jî diçe.';

  @override
  String get stabilizerStartAnywayAction => 'Dîsa jî veke';

  @override
  String get stabilizerDnsUnreachableTitle => 'Pêşkêşkerên DNS nayên gihîştin';

  @override
  String get stabilizerDnsUnreachableBody =>
      'Tu pêşkêşkerê DNS bersiv neda. An tu ne girêdayî yî an jî ev tor pêşkêşkerên DNS ên derve asteng dike (hin torên otêl, dibistan û ofîsan wiha ne). Bi DNS-a bilez vekirî sepan nikaribûn navnîşanan bibînin, ji ber vê yekê ew nehat destpêkirin.';

  @override
  String get stabilizerDnsAllSlowTitle =>
      'Tu pêşkêşkerê DNS di bin 50 ms de nîne';

  @override
  String stabilizerDnsAllSlowBody(String label, String ms) {
    return 'Ya herî bilez $label e: $ms ms. Ev nîşan dide ku derengî ne ji DNS lê ji girêdanê bi xwe tê: sînyala Wi-Fi ya qels, xeteke tije an girêdana derve ya operatorê. DNS-a bilez nikare vê çareser bike. Nêzîkî modemê bûn, derbasbûna 5 GHz an kabloyê, an rawestandina daxistinên ku xetê tije dikin bêtir dibe alîkar.';
  }

  @override
  String stabilizerDnsAllSlowSystemFasterBody(String system, String best) {
    return 'Pêşkêşkerê DNS ê giştî yê herî bilez $best ms digire, lê DNS-a tora te bi xwe di $system ms de bersiv dide. Bi DNS-a bilez vekirî, lêgerîna navan hêdî dibe; wê girtî bihêle.';
  }

  @override
  String get stabilizerDnsSystemFasterTitle => 'DNS-a tora te jixwe bilez e';

  @override
  String stabilizerDnsSystemFasterBody(String system, String best) {
    return 'DNS-a tora te bi xwe di $system ms de bersiv dide, ya giştî ya herî bilez di $best ms de. Li vir DNS-a bilez lêgerîna navan bilez nake; ji bo DNS ne hewce ye ku tu wê vekî. Ji bo şopandina pînga zindî tu dîsa jî dikarî wê vekî.';
  }

  @override
  String get stabilizerRemeasureDns => 'Dîsa bipîve';

  @override
  String get stabilizerMeasuringDns => 'Pêşkêşkerên DNS têne pîvandin…';

  @override
  String get stabilizerSystemDnsLabel => 'DNS-a tora te';

  @override
  String get stabilizerSystemDnsHint =>
      'Ji bo berhevdanê; dema DNS-a bilez girtî be tê bikaranîn';

  @override
  String get stabilizerAutoDnsHint =>
      'Otomatîk: pêşkêşkerê herî bilez hildibijêre û dema yekî eşkere bileztir derkeve derbasî wî dibe.';

  @override
  String get privacyStunTitle => 'Testa kalîteya axaftinê (STUN)';

  @override
  String get privacyStunBody =>
      'Dema tu testa kalîteya axaftinê dest pê dikî, sepan çend pakêtên STUN ên biçûk dişîne stun.l.google.com û stun1.l.google.com. Ev pêşkêşker tenê navnîşana IP ya giştî û porta te dibînin — heman kontrola ku sepanên axaftinê dikin. Test tenê dema tu dest pê bikî dixebite.';

  @override
  String get failureVpnPermissionDenied =>
      'Destûra VPN nehat dayîn. DNS-a bilez tenê bi wê dixebite; dîsa veke û dema Android dipirse \"Baş e\" bitikîne.';

  @override
  String get failureStabilizerStart =>
      'DNS-a bilez dest pê nekir. Dîsa biceribîne; heke pirsgirêk bidome, telefonê ji nû ve dest pê bike.';

  @override
  String get failureCallHealth =>
      'Testa kalîteya axaftinê temam nebû. Girêdana xwe ya înternetê kontrol bike û dîsa biceribîne; hin tor pêşkêşkerên STUN ên ku ev test bi kar tîne asteng dikin.';

  @override
  String get speedStart => 'Dest pê bike';

  @override
  String get speedIdleHint =>
      'Derengî, dadanîn û hildakişîn di nêzîkî 20 çirkeyan de têne pîvandin.';

  @override
  String get speedAllFigures => 'Hemû pîvan û wateya wan';

  @override
  String get speedFindCauseCta => 'Sedemê bibîne û baştir bike';

  @override
  String get speedTestAgain => 'Dîsa bipîve';

  @override
  String get speedRibbonTitle => 'Lez di dema testê de';

  @override
  String speedRibbonPeak(String mbps) {
    return 'herî zêde $mbps Mbps';
  }

  @override
  String speedRibbonSemantics(String mbps) {
    return 'Xêza leza testê, herî zêde $mbps Mbps';
  }

  @override
  String get speedFailOfflineTitle => 'Înternet nehat gihîştin';

  @override
  String get speedFailOfflineBody =>
      'Servera pîvanê bersiv neda. Girêdana xwe kontrol bike û dîsa biceribîne. Tiştek nehat tomarkirin.';

  @override
  String get speedFailBusyTitle => 'Servera pîvanê niha mijûl e';

  @override
  String get speedFailBusyBody =>
      'Înterneta te dixebite, lê server test qebûl nekir. Piştî çend deqîqeyan dîsa biceribîne.';

  @override
  String get deleteEntryTooltip => 'Vê encamê jê bibe';

  @override
  String get activityFitTitle => 'Ev lez têra çi dike?';

  @override
  String get activityFitNote =>
      'Ji bo yek cîhazê ye; yên din ên li malê heman xetê parve dikin.';

  @override
  String get activityFitGood => 'Baş';

  @override
  String get activityFitLimited => 'Li ser sînor';

  @override
  String get activityFitPoor => 'Têrê nake';

  @override
  String get activityVideo4k => 'Fîlm û rêzefîlmên 4K';

  @override
  String get activityVideoCall => 'Axaftina bi vîdyo';

  @override
  String get activityGaming => 'Lîstikên serhêl';

  @override
  String get activityLargeFiles => 'Dakêşana dosyayên mezin';

  @override
  String get fitLimitDownload => 'Leza dadanînê kêm e';

  @override
  String get fitLimitUpload => 'Leza hildakişînê kêm e';

  @override
  String get fitLimitLatency => 'Dema xet tijî ye bersiv dereng tên';

  @override
  String get fitLimitStability => 'Girêdan ne aram e';

  @override
  String get categoryInternet => 'Înternet';

  @override
  String get primaryCauseNoInternetTitle => 'Înternet tune';

  @override
  String get primaryCauseNoInternetDesc =>
      'Telefon bi modemê ve girêdayî ye, lê ji derveyî modemê bersiv nayê. Pirsgirêk di modemê an di xeta operatorê de ye.';

  @override
  String get statusTitleNoInternet => 'Înternet nayê';

  @override
  String get statusCauseNoInternet =>
      'Tu bi modemê ve girêdayî yî, lê modem nagihîje înternetê.';

  @override
  String get fixGuideTitleNoInternet => 'Înternetê vegerîne';

  @override
  String get sdNoInternetWhatIs =>
      'Telefon li ser Wi-Fi ye, lê ti navnîşana li derveyî modemê bersiv neda.';

  @override
  String get sdNoInternetWhyItMatters =>
      'Heta ev baş nebe, ti mîhenga din cudahiyê çênake.';

  @override
  String get sdNoInternetHowToFix1 =>
      'Fîşa modemê bikişîne, 30 çirkeyan bisekine, dîsa pê ve bike. Amadebûna wê 2–3 deqîqe dikişîne.';

  @override
  String get sdNoInternetHowToFix2 =>
      'Li otêl, kafe an yurtê gerokê veke: dibe ku pêşî rûpeleke têketinê derkeve.';

  @override
  String get sdNoInternetHowToFix3 =>
      'Bi cîhazeke din biceribîne. Heke li wir dixebite, Wi-Fi ya vî telefonî bigire û veke.';

  @override
  String get sdNoInternetHowToFix4 =>
      'Heke ronahiya înternetê (an DSL/PON) ya modemê venakeve, xet xerab e: li operatorê xwe bigere.';

  @override
  String sdMetricDnsCurrent(int latency, String name, int best) {
    return 'DNS ya te $latency ms · ya herî zû $name $best ms';
  }

  @override
  String get oneTapTitle => 'Bipîve û baştir bike';

  @override
  String get oneTapStepMeasure => 'Sînyal, lez û DNS dipîve (nêzîkî 30 çirke)';

  @override
  String get oneTapStepCause => 'Sedema hêdîbûnê bi delîlê dibêje';

  @override
  String get oneTapStepFix =>
      'Ji te re dibêje li ser telefonê çi dibe, û bi yek destdanê dike';

  @override
  String get oneTapPreparing => 'Tê nihêrîn ka çi dikare bê kirin…';

  @override
  String get oneTapPlanTitle => 'Ya ku Torcav wê bike';

  @override
  String get oneTapDoneTitle => 'Hat kirin';

  @override
  String get oneTapApply => 'Bi kar bîne';

  @override
  String get oneTapApplying => 'Tê sepandin…';

  @override
  String get oneTapUndo => 'Vegerîne';

  @override
  String get oneTapScopeNote =>
      'Tenê ev telefon tê guhertin; dest nadin modema te. Dibe ku Android destûrê bixwaze. Her tişt dikare were vegerandin.';

  @override
  String get oneTapItemFailed =>
      'Nehat vekirin. Heke te destûr neda, dikarî dîsa biceribînî.';

  @override
  String get oneTapNothingToDo =>
      'Girêdana te baş e û li ser telefonê tiştek nemaye ku were kirin.';

  @override
  String get oneTapDnsTitle => 'Derbasî DNS-eke zûtir bibe';

  @override
  String oneTapDnsBody(int after, int before) {
    return 'Navnîşanên malperan di şûna $before ms de di $after ms de têne dîtin, rûpel zûtir dest bi vebûnê dikin. Ji bo vê VPN-eke herêmî li ser telefonê dixebite; tenê pirsên DNS jê derbas dibin.';
  }

  @override
  String get oneTapProbeTitle => 'Rojê du caran leza te bipîve';

  @override
  String get oneTapWatchTitle => 'Dema sepan girtî ye girêdanê bişopîne';

  @override
  String get oneTapYourStep => 'Gava ku ji te re maye';

  @override
  String get oneTapShowSteps => 'Gavan nîşan bide';

  @override
  String get playTitle => 'Lîstik û axaftin';

  @override
  String get playIntro =>
      'Sepana xwe hilbijêre û dest pê bike. Torcav girêdana te dipîve, Wi-Fi hişyar digire û heke bixwazî sepanên din radiwestîne.';

  @override
  String get playPickApp => 'Sepanê hilbijêre';

  @override
  String get playGames => 'Lîstik';

  @override
  String get playTalk => 'Axaftin û peyam';

  @override
  String get playOther => 'Sepanên din';

  @override
  String get playPauseTitle => 'Sepanên din rawestîne';

  @override
  String get playPauseBody =>
      'Heta ku tu biqedînî bê înternet dimînin. Telefon, SMS û sepanên peyamê yên belav (wek WhatsApp, Telegram, Signal) vekirî dimînin.';

  @override
  String get playOtherVpn =>
      'VPN\'ek din vekirî ye. Ji bo ku ew neyê girtin, sepanên din nayên rawestandin.';

  @override
  String get playKeepOpen => 'Yên ku vekirî dimînin hilbijêre';

  @override
  String get playKeepOpenHint =>
      'Telefon, SMS, sepanên peyamê yên belav û sepana ku te daye destpêkirin vekirî dimînin. Axaftinên di sepanên wek Instagram an Snapchat de û hin sepanên acîl têne rawestandin; heke pêwîst be li vir zêde bike.';

  @override
  String get playStart => 'Dest pê bike';

  @override
  String get playChecking => 'Girêdana te tê pîvandin, nêzîkî 10 çirke';

  @override
  String playRunningFor(String app) {
    return 'Ji bo $app vekirî ye';
  }

  @override
  String playPausedCount(String n) {
    return '$n sepan hatin rawestandin';
  }

  @override
  String get playNothingPaused => 'Tu sepan nehatiye rawestandin';

  @override
  String get playRadioAwake => 'Wi-Fi hişyar tê girtin';

  @override
  String get playRadioNeedsWindow =>
      'Ji bo ku Wi-Fi hişyar bimîne divê pencereya biçûk a pingê li ser ekranê bimîne';

  @override
  String get playNoWindow =>
      'Ev telefon nikare pencereya geryok nîşan bide. Dibe ku Wi-Fi dema lîstikê bikeve doxa teserûfê.';

  @override
  String get playFinish => 'Biqedîne';

  @override
  String get playWifiUnsteadyTitle => 'Wi-Fi ya te niha ne aram e';

  @override
  String get playWifiUnsteadyBody =>
      'Heta modema te jî dereng bersiv dide. Ya herî baş nêzîkbûna modemê ye.';

  @override
  String get playMoveTo5Ghz =>
      'Tu li ser tora 2,4 GHz yî. Heke tora 5 GHz ya modema te hebe, derbasî wê bibe.';

  @override
  String get playLineUnsteadyTitle => 'Xeta te niha ne aram e';

  @override
  String get playLineUnsteadyBody =>
      'Modema te zû bersiv dide, derengî piştî wê dest pê dike. Heke li malê daxistin an barkirineke mezin hebe, rawestîne.';

  @override
  String get playMobileUnsteadyTitle => 'Girêdana te ya mobîl niha ne aram e';

  @override
  String get playMobileUnsteadyBody =>
      'Here cihekî ku sînyal lê xurttir e an jî heke hebe Wi-Fi bi kar bîne.';

  @override
  String get playOfflineTitle => 'Nikare xwe bigihîne înternetê';

  @override
  String get playOfflineBody => 'Girêdana xwe kontrol bike û dîsa biceribîne.';

  @override
  String get playMobileBetter =>
      'Daneya te ya mobîl di heman demê de hat pîvandin û aramtir derket. Heke Wi-Fi bigirî, sepana te daneya mobîl bi kar tîne.';

  @override
  String get playOpenPanel => 'Mîhengên girêdanê';

  @override
  String get playStartAnyway => 'Dîsa jî dest pê bike';

  @override
  String playRadioGain(String before, String after) {
    return 'Dema Wi-Fi hişyar hat girtin, bersivên dereng ên modemê ji $before ms daketin $after ms.';
  }

  @override
  String get playRadioNoGain =>
      'Di pîvana dawî de hişyargirtina Wi-Fi ferqeke eşkere çênekir.';

  @override
  String get playStartFailed => 'Danişîn nikarî dest pê bike. Dîsa biceribîne.';

  @override
  String get playConsentDesc =>
      'Ji bo vê yekê VPN\'eke herêmî li ser telefona te vedibe û Android destûrê ji te dixwaze. Tenê sepanên rawestandî dikevin wê û girêdanên wan li wir têne redkirin.';

  @override
  String get playConsentPrivate =>
      'Lîstika te, sepanên ku tu vekirî dihêlî, axaftinên telefonê û SMS nakevin VPN\'ê. Tu trafîk nayê xwendin an ji pêşkêşkerekê re nayê şandin.';

  @override
  String get playConsentEffect =>
      'Daxistin û paşvekişandina sepanên rawestandî disekinin, agahdariyên wan dikarin dereng bên.';

  @override
  String get playConsentEnd =>
      'Dema tu biqedînî hemû dîsa girê didin. Heke ji bîr bikî, piştî ku ekran 10 deqe girtî bimîne danişîn bi xwe diqede.';

  @override
  String get playConsentAction => 'Bidomîne';

  @override
  String get playLastTitle => 'Danişîna dawî';

  @override
  String playLastLength(String app, String minutes) {
    return '$app · $minutes deq';
  }

  @override
  String playLastPing(String ms) {
    return 'Bi gelemperî $ms ms';
  }

  @override
  String playLastSpikes(String n) {
    return '$n pengav';
  }

  @override
  String get playReviewCalm => 'Girêdana te aram bû.';

  @override
  String get playReviewWifi =>
      'Piraniya pengavan ji Wi-Fi hatin. Nêzîkî modemê bibe an derbasî 5 GHz bibe.';

  @override
  String get playReviewLine =>
      'Wi-Fi ya te baş bû, pengav piştî modemê dest pê kirin. Sedema herî zêde daxistin û barkirina cîhazên din ên malê ye; heke bidome, ji operatora xwe bipirse.';

  @override
  String get playReviewMobile =>
      'Pengav ji girêdana mobîl hatin. Li cihekî ku sînyal xurt e an bi Wi-Fi biceribîne.';

  @override
  String get playReviewMixed =>
      'Çavkaniya pengavan ne yek e. Carek din nêzîkî modemê biceribîne.';

  @override
  String get playLimitsTitle => 'Çi dike, çi nikare bike';

  @override
  String get playCanRadio =>
      'Nahêle Wi-Fi di navbera paketan de bikeve doxa teserûfê.';

  @override
  String get playCanPause =>
      'Nahêle paşvekişandin û nûvekirinên vê telefonê xetê tijî bikin.';

  @override
  String get playCanTell => 'Dibêje ka pengav ji Wi-Fi an ji xetê hat.';

  @override
  String get playCannotDistance =>
      'Nikare dûrahiya pêşkêşkera lîstikê kurt bike; pinga te ya herî kêm wek xwe dimîne.';

  @override
  String get playCannotOthers =>
      'Nikare rê li cîhazên din ên malê bigire ku xetê bi kar neynin.';

  @override
  String get playDnsSection => 'DNS ya bilez û pîvana zindî';

  @override
  String get playHudSteady => 'Aram';

  @override
  String get playHudWifi => 'Wi-Fi dereng xist';

  @override
  String get playHudLine => 'Xetê dereng xist';

  @override
  String get playHudMobile => 'Mobîl dereng ma';

  @override
  String get playHudUnknown => 'Girêdan dereng ma';

  @override
  String playHudBack(String app) {
    return 'Vegere $app';
  }

  @override
  String playNotifPaused(String n) {
    return '$n sepan heta ku tu biqedînî bê înternet in';
  }

  @override
  String get playEndedTitle => 'Danişîn qediya';

  @override
  String get playEndedBody =>
      'Vekirî mabû, Torcav girt. Hemû sepan dîsa girêdayî ne.';

  @override
  String get playChannelName => 'Danişîna lîstik û axaftinê';

  @override
  String get playChannelDesc => 'Dema danişîn didome xuya dibe.';

  @override
  String get privacyPlayTitle => 'Danişîna lîstik û axaftinê';

  @override
  String get privacyPlayBody =>
      'Lîsteya sepanên sazkirî tenê li ser telefona te tê xwendin: da ku tu sepanekê hilbijêrî û diyar bibe ka kîjan têne rawestandin. Ji tu derê re nayê şandin. Rawestandin VPN\'eke herêmî ye ku tenê sepanên rawestandî dikevin wê; trafîka wan nayê xwendin an tomarkirin, tenê tê redkirin. Di dema danişînê de her çirke ping ji modema te re tê şandin û lêpirsîneke biçûk a cloudflare.com diçe pêşkêşkereke DNS ya giştî. Berî destpêkê heman lêpirsîn bi daneya mobîl jî nêzîkî 20 caran tê pirsîn.';

  @override
  String get playPhoneBusyTitle => 'Ev telefon niha înternetê pir bi kar tîne';

  @override
  String get playPhoneBusyBody =>
      'Sepanek di paşperdeyê de dadixe an bar dike. Heke sepanên din rawestînî, xet vala dibe.';

  @override
  String get statusTitleNotMeasured => 'Hîn nehatiye pîvan';

  @override
  String get statusCauseNotMeasured =>
      'Tu girêdayî yî, lê min hîn leza te nepîvaye. Piştî pîvanê dikarim bibêjim baş e yan na.';

  @override
  String get statusCauseHealthyNoSignal => 'Girêdana te niha baş xuya dike.';

  @override
  String get ruleSameNameTitle => 'Heman nav, amûrek din';

  @override
  String get ruleSameNameDesc =>
      'Xalek gihîştinê ya din bi hardwareke cuda navê vê torê bi kar tîne. Dubarekar an modema duyem wisa xuya dike; torek sexte jî dikare.';

  @override
  String get ruleSameNameRec =>
      'Heke dubarekar an modema te ya duyem tune be, berî nivîsandina şîfreyê kontrol bike tu bi kîjanê ve girêdayî yî.';

  @override
  String get rule_wifi_wpa3_transition_title => 'Moda têkel a WPA2/WPA3';

  @override
  String get rule_wifi_wpa3_transition_desc =>
      'Tor WPA3 pêşkêş dike lê hîn jî WPA2 dipejirîne; amûrek dikare ber bi rêbaza kevn ve were kişandin.';

  @override
  String get rule_wifi_wpa3_transition_rec =>
      'Gava hemû amûrên te WPA3 piştgirî dikin, modemê tenê bike WPA3.';

  @override
  String get securityNotCheckedTitle => 'Hîn nehatiye kontrolkirin';

  @override
  String get securityNotCheckedBody =>
      'Min torê te di skanê de nedît. Dema Wi-Fi girêdayî be û destûra cih û xizmeta cih vekirî bin, ez dikarim kontrol bikim.';

  @override
  String get auditConnectedNotTested =>
      'Tora te ya girêdayî nehat testkirin: di skanê de nehat dîtin. Divê Wi-Fi, destûra cih û xizmeta cih vekirî bin.';

  @override
  String get auditPartialClear =>
      'Testên din tiştek nedîtin, lê tora te bi xwe nehat testkirin.';

  @override
  String get dnsUndetermined => 'Nehat diyarkirin';

  @override
  String get dnsProtocolPrivate => 'Şîfrekirî (DNS ya Taybet a Android)';

  @override
  String get dnsProtocolPlain => 'Bê şîfre';

  @override
  String get dnssecValidating => 'Piştrast dike';

  @override
  String get dnssecNotValidating => 'Piştrast nake';

  @override
  String get dnsOwnerNetwork => 'Ya torê an operatorê te';

  @override
  String dnsOwnerPublic(String name) {
    return 'DNS ya giştî ($name)';
  }

  @override
  String get dnsInfoResolverTitle => 'Çareserkera DNS';

  @override
  String get dnsInfoResolverDesc =>
      'Pêşkêşkara ku lêpirsînên te bersiv dide, li gorî navnîşana ku ji derve tê dîtin. Ev ne testa rijandina VPN ye.';

  @override
  String get primaryCauseMobileSlowTitle => 'Girêdana mobîl hêdî ye';

  @override
  String get primaryCauseMobileSlowDesc =>
      'Ev bi daneya mobîl hat pîvan; tu eleqeya wê bi modem û xeta malê re tune.';

  @override
  String get statusTitleMobileSlow => 'Girêdana te ya mobîl hêdî ye';

  @override
  String get statusCauseMobileSlow =>
      'Min bi daneya mobîl pîva û lez kêm derket.';

  @override
  String get fixGuideTitleMobileSlow =>
      'Tiştên ku tu dikarî li ser daneya mobîl biceribînî';

  @override
  String get categoryMobile => 'Daneya mobîl';

  @override
  String get sdMobileSlowWhatIs =>
      'Leza ku telefona te bi daneya mobîl digire niha kêm e.';

  @override
  String get sdMobileSlowWhyItMatters =>
      'Leza mobîl li gorî cih, dem û qerebalixiya stasyonê pir diguhere.';

  @override
  String get sdMobileSlowHowToFix1 =>
      'Li nêzîkî pencereyê an li derve dîsa bipîve.';

  @override
  String get sdMobileSlowHowToFix2 =>
      'Moda balafirê veke û bigire da ku telefon ji nû ve girêbide.';

  @override
  String get sdMobileSlowHowToFix3 =>
      'Di mîhengên tora mobîl de kontrol bike ku 4G/5G vekirî ye.';

  @override
  String get sdMobileSlowHowToFix4 =>
      'Heke di demên cuda de jî hêdî bimîne, bi operatorê xwe re biaxive.';

  @override
  String get fixResultNotMeasured => 'Nikarîbûm dîsa bipîvim';

  @override
  String get fixResultNotMeasuredBody =>
      'Vê carê pirsgirêk nehat pîvan, lewma nikarim bibêjim çareser bûye yan na. Dema li ser heman torê bî dîsa biceribîne.';

  @override
  String get currentChannelBannerNoGain =>
      'Guhertina kanalê cudahiyeke diyar çênake';

  @override
  String get metricNewNetworks => 'Torên nû';

  @override
  String a11yNewNetworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'li nêzîk $count torên Wi-Fi yên nû',
      one: 'li nêzîk 1 tora Wi-Fi ya nû',
      zero: 'li nêzîk tora Wi-Fi ya nû tune',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceTitleFew => 'Torcav — pîvanên leza înternetê';

  @override
  String get ispEvidenceDisclaimerFew =>
      'Têbînî: ev pîvan li ser vê telefonê bi Torcav û bi Wi-Fi\'ya malê hatine girtin. Ewqas pîvanên kêm pirsgirêkê îsbat nakin; li roj û saetên cuda pîvanên din lazim in.';

  @override
  String get uploadNotMeasuredTitle => 'Barkirin nehat pîvan';

  @override
  String get uploadNotMeasuredBody =>
      'Gava barkirinê encam neda; ev nayê wê wateyê ku leza barkirinê sifir e. Dîsa bipîve.';

  @override
  String get latencyHighBodyMobile =>
      'Derengiyeke diyar. Gotûbêj û lîstik dibe ku giran bibin. Li cihekî sînyal baştir e dîsa biceribîne.';

  @override
  String get jitterUnstableBodyMobile =>
      'Guherîneke bilind; gotûbêj dibe ku qut bibin. Di daneya mobîl de sînyala qels an stasyona qerebalix dibe sedem.';

  @override
  String get downloadSlowBodyMobile =>
      'Pir sînorkirî. Leza mobîl li gorî cih û demê diguhere; li cihekî din dîsa bipîve.';

  @override
  String get loadedLatencyPoorBodyMobile =>
      'Dema xet tije ye derengî pir zêde dibe; di dema daxistineke mezin de gotûbêj dibe ku asê bimînin.';

  @override
  String get failureCallHealthNoReply =>
      'Servera ceribandinê qet bersiv neda, lewma kalîteya gotûbêjê nehat pîvan. Girêdana xwe kontrol bike; hin tor trafîka UDP ya vê ceribandinê asteng dikin.';

  @override
  String get callHealthNatUndetermined => 'Nehat diyarkirin';

  @override
  String get trustLevelUnchecked => 'Nehat kontrolkirin';

  @override
  String get trustHeadlineRouterClean =>
      'Modema te. Li ser deriyên kontrolkirî xizmeteke bi rîsk tune.';

  @override
  String get trustHeadlineRouterUnchecked =>
      'Modema te. Deriyên wê hê nehatine kontrolkirin.';

  @override
  String get trustHeadlineNoRiskyPorts =>
      'Li ser deriyên kontrolkirî xizmeteke bi rîsk tune.';

  @override
  String get trustHeadlinePortsUnchecked =>
      'Deriyên vê cîhazê hê nehatine kontrolkirin. Kartê veke û porta bişkîne.';

  @override
  String get trustHeadlineUnfamiliar =>
      'Ev cîhaz biyanî xuya dike; piştrast be ku ya te ye.';

  @override
  String get trustHeadlineMultipleIssues =>
      'Li ser vê cîhazê çend pirsgirêk xuya dikin.';

  @override
  String get trustHeadlineSomeWeakSignals =>
      'Çend nîşan hene ku divê bêne dîtin; lezgîn nîne.';

  @override
  String trustReasonExposure(String score) {
    return 'Pûana eşkerebûnê $score/100: li ser vê cîhazê çend qelsî.';
  }

  @override
  String get trustReasonUnfamiliar =>
      'Hilberîner an nav li cîhazên te yên din nade.';

  @override
  String get trustReasonUnfamiliarFix =>
      'Heke tu nas nakî, şîfreya Wi-Fi biguherîne û rûpela rêveberiya modemê kontrol bike.';

  @override
  String get healthHeadlinePartial =>
      'Yên pîvayî baş xuya dikin; hin qad hê nehatine pîvan.';

  @override
  String get healthActionMeasureRest =>
      'Ji bo valahiyan testa lezê û skankirina cîhazan bike; wê demê rapor temam dibe.';

  @override
  String get healthDialNotMeasured => 'nehat pîvan';

  @override
  String healthOverallIncomplete(int count) {
    return '$count/4 qad hatin pîvan';
  }

  @override
  String get failureScanNeedsLocalNetwork =>
      'Lêgerîna cîhazan tenê di Wi-Fi an tora kabloyî de dixebite. Dema daneya mobîl vekirî be, tora operatorê nayê lêgerîn.';

  @override
  String a11yTopologyGraph(int devices, int networks) {
    String _temp0 = intl.Intl.pluralLogic(
      devices,
      locale: localeName,
      other: '$devices cîhaz',
      one: '1 cîhaz',
      zero: 'cîhaz tune',
    );
    String _temp1 = intl.Intl.pluralLogic(
      networks,
      locale: localeName,
      other: 'li nêzîk $networks torên Wi-Fi',
      one: 'li nêzîk 1 tora Wi-Fi',
      zero: 'li nêzîk tora Wi-Fi tune',
    );
    return 'Nexşeya torê: $_temp0, $_temp1. Lîsteya cîhazan heman agahiyê wek nivîs dihewîne.';
  }

  @override
  String get reportShared => 'Rapor hat parvekirin';

  @override
  String get reportDisclaimerTitle => 'Hişyariya qanûnî';

  @override
  String get reportDisclaimerBody =>
      'Ev rapor encamên çavdêriya torên ku bikarhêner destûra wan heye dihewîne. Heke agahiyên cîhazên kesên din tê de hebin, berî parvekirinê erkên razîbûnê (GDPR/KVKK) binirxînin.';

  @override
  String get onboardingLocationBlocked =>
      'Android êdî paceya destûrê nîşan nade. Tu dikarî cihê ji mîhengên Torcav veke.';

  @override
  String eventsRetentionInfo(int days) {
    return 'Bûyer $days rojan têne parastin. Ji bo rakirinê ber bi çepê ve bikişîne.';
  }

  @override
  String daysCount(int count) {
    return '$count roj';
  }

  @override
  String get scanSourceAndroid => 'Skankirina Wi-Fi ya Android';

  @override
  String get scanProfileFast => 'Bilez';

  @override
  String get scanProfileBalanced => 'Hevseng';

  @override
  String get scanProfileThorough => 'Berfireh';

  @override
  String get evidenceDeepScan =>
      'Skankirina kûr (lêpirsîna çalak) ya ku te daye destpêkirin vekirî ye.';

  @override
  String evidenceWep(String bssid) {
    return 'Xala gihîştinê $bssid şîfrekirina WEP radigihîne.';
  }

  @override
  String get evidenceLegacyWpa =>
      'Xala gihîştinê li şûna WPA2/WPA3 WPA ya kevn radigihîne.';

  @override
  String get evidenceSaePsk =>
      'Xala gihîştinê hem SAE (WPA3) hem jî PSK (WPA2) radigihîne.';

  @override
  String get evidenceHiddenSsid => 'Tor bêyî nîşandana navê xwe weşanê dike.';

  @override
  String evidenceWeakRssi(String dbm) {
    return 'Sînyala pîvandî $dbm dBm ye, gelekî li jêr navbera pêşniyarkirî.';
  }

  @override
  String evidenceWps(String bssid) {
    return 'Xala gihîştinê $bssid piştgiriya WPS radigihîne.';
  }

  @override
  String get evidenceNoPmf =>
      'Skankirinê ji bo vê tora WPA2/WPA3 parastina çarçoveyên rêveberiyê (PMF) ragihand nekir.';

  @override
  String evidenceLureName(String ssid) {
    return 'Navê \"$ssid\" dişibihe şablonek ku pir caran ji bo teqlîda xalên giştî tê bikaranîn.';
  }

  @override
  String evidenceCrowdedChannel(int count, int channel) {
    return 'Li ser kanala $channel $count torên nêzîk hatin dîtin.';
  }

  @override
  String get evidenceNo5ghz =>
      'Di vê skankirinê de xala gihîştinê ya 5 GHz bi heman navî nehat dîtin.';

  @override
  String evidenceBaselineChanged(String items, String bssid) {
    return 'Ji dema ku te pê bawer kir guherî: $items. Xala gihîştinê: $bssid.';
  }

  @override
  String get evidenceDriftSecurity => 'şîfrekirin';

  @override
  String evidenceVulnerableHardware(String prefix) {
    return 'Hardwarê ku bi $prefix dest pê dike bi komeke modelan a bi qelsiyên naskirî re li hev tê.';
  }

  @override
  String evidenceNxdomain(String ips) {
    return 'Navekî domaînê yê tune çareser bû bo $ips. Dibe ku ev beralîkirina reklamê ya peydaker an rûpela têketinê be.';
  }

  @override
  String evidenceDnsNoAnswer(String domain) {
    return 'Ji bo $domain tu navnîşan venegeriya. Dibe ku tor asteng dike an DNS xerab e.';
  }

  @override
  String evidenceCaptivePortal(String code) {
    return 'Kontrola girêdanê li şûna 204 HTTP $code vegerand: rûpeleke têketinê trafîkê beralî dike.';
  }

  @override
  String evidenceGatewayChanged(String before, String now) {
    return 'Deriyê torê guherî: dema baweriyê $before, niha $now. Dibe ku modem hatibe guherandin, torek din be, an serverek DHCP ya sexte.';
  }

  @override
  String get evidenceDnsUnreachable => 'Di dema skankirinê de DNS bersiv neda.';

  @override
  String evidenceArp(String ip, String count) {
    return 'Deriyê torê $ip nasnameya çêkerê hardwarê bi $count navnîşanan re parve dike. Dibe ku jehrîkirina ARP be.';
  }

  @override
  String evidenceService(String service, String port) {
    return 'Xizmeta $service li ser porta $port guhdarî dike.';
  }

  @override
  String evidenceTwin(String confidence, String peer) {
    return 'Bawerî %$confidence. Bi xala gihîştinê $peer re hat berawirdkirin.';
  }

  @override
  String evidenceTwinSignals(String list) {
    return 'Nîşan: $list';
  }

  @override
  String evidenceTwinMitigations(String list) {
    return 'Yên ku sivik dikin: $list';
  }

  @override
  String get signalTierExcellent => 'Pir baş';

  @override
  String get signalTierGood => 'Baş';

  @override
  String get signalTierFair => 'Navîn';

  @override
  String get signalTierWeak => 'Qels';

  @override
  String get signalTierPoor => 'Pir qels';

  @override
  String get statusTitleSpeedLow => 'Leza te kêm e';

  @override
  String get statusCauseSpeedLow =>
      'Di pîvana dawî de lez kêm derket lê min sedem fêm nekir. Pîvaneke din dibe ku nîşan bide.';

  @override
  String statusCauseIspSlowPlan(int pct) {
    return 'Wi-Fi ya malê saxlem e. Ji operatorê te tenê %$pct ê pakêta te tê.';
  }

  @override
  String get statusCauseNotMeasuredStrong =>
      'Wi-Fi li vir bihêz e. Bêyî ku li xetê binêrim nikarim bibêjim baş e an xirab e.';

  @override
  String get statusMeasureCta => 'Bipîve, 20 saniye';

  @override
  String statusCauseHealthyPlan(int pct) {
    return '%$pct ê pakêta te tê. Tiştekî ku tu bikî tune.';
  }

  @override
  String get statusCauseHealthyPlanFull =>
      'Pakêta te bi tevahî tê. Tiştekî ku tu bikî tune.';

  @override
  String statusCauseHealthyMeasured(String mbps) {
    return 'Di pîvana dawî de $mbps Mbps hat. Tiştekî ku tu bikî tune.';
  }

  @override
  String get statusLoading => 'Li girêdana te dinêrim';

  @override
  String get statusStopCta => 'Dev jê berde';

  @override
  String get statusRunWifi => 'Ji modema te dipirsim';

  @override
  String get statusRunWifiBody => 'Pêşî li Wi-Fi dinêrim.';

  @override
  String get statusRunLine => 'Li xeta te dinêrim';

  @override
  String get statusRunLineBody => 'Niha rêya te ya înternetê dipîvim.';

  @override
  String get statusRunDownloadBody => 'Niha leza xeta te dipîvim.';

  @override
  String get statusRunUploadBody => 'Leza şandinê dipîvim.';

  @override
  String get statusRunLast => 'Nihêrîneke dawî';

  @override
  String get statusRunLastBody =>
      'Pirsên navnîşanan diceribînim, paşê encamê dibêjim.';

  @override
  String get legSolid => 'Saxlem';

  @override
  String get legSlow => 'Hêdî';

  @override
  String get legCut => 'Qut';

  @override
  String get legNotChecked => 'Nehat nêrîn';

  @override
  String get legHidden => 'Ne diyar e';

  @override
  String get legCrowded => 'Qerebalix';

  @override
  String get legNotConnected => 'Ne girêdayî ye';

  @override
  String get legHomeWifi => 'Wi-Fi ya malê';

  @override
  String get legMobileSignal => 'Sînyala mobîl';

  @override
  String get legProviderLine => 'Xeta operatorê';

  @override
  String get legLooking => 'Dinêrim';

  @override
  String get legNext => 'Di rêzê de';

  @override
  String get legMeasuring => 'Dipîvim';

  @override
  String get pathPhone => 'Telefon';

  @override
  String get pathTower => 'Bircê';

  @override
  String get pathInternet => 'Înternet';

  @override
  String pathSemantics(String wifi, String line) {
    return 'Girêdana telefonê bi torê re: $wifi. Xeta ber bi înternetê: $line.';
  }

  @override
  String get rawRouterAnswer => 'Bersiva modemê';

  @override
  String get rawSignal => 'Sînyal';

  @override
  String get rawLinkSpeed => 'Leza girêdanê';

  @override
  String get rawPing => 'Ping';

  @override
  String get rawDnsAnswer => 'Bersiva DNS';

  @override
  String get rawMobileNetwork => 'Tora mobîl';

  @override
  String get statusRowWifiSignal => 'Sînyala Wi-Fi';

  @override
  String get statusRowNoIssue => 'Pirsgirêk tune';

  @override
  String get statusRowSecure => 'Tora te şîfrekirî ye.';

  @override
  String get statusRowSpeedNotMeasured => 'Min ev girêdan hîn nepîvaye.';

  @override
  String get statusRowPreviousResult => 'Pîvana berê';

  @override
  String statusRowSpeedVsPlan(String plan, String when) {
    return 'Pakêta te $plan Mbps e · $when';
  }

  @override
  String get solveTitle => 'Çi bû?';

  @override
  String get solveSlowTitle => 'Înternet hêdî ye';

  @override
  String get solveSlowBody =>
      'Ez dipîvim û dibêjim ka pirsgirêk di Wi-Fi de ye an di xetê de ye. 20 saniye.';

  @override
  String get solveRoomTitle => 'Li odeyekê nakişîne';

  @override
  String get solveRoomBody =>
      'Dema tu li malê digerî ez sînyalê li nexşeyê datînim';

  @override
  String get solveLagTitle => 'Di lîstik û axaftinê de asê dimîne';

  @override
  String get solveLagBody => 'Ez dikarim sepanên din ên vê telefonê rawestînim';

  @override
  String get solveStrangerTitle => 'Gelo di tora min de biyanî heye?';

  @override
  String get solveStrangerBody =>
      'Cîhazên girêdayî nîşan didim, yên nenas vediqetînim';

  @override
  String get solveProviderTitle => 'Ez ê bi operatorê re biaxivim';

  @override
  String get solveProviderBody => 'Pîvanên te dikim raporeke ku were şandin';

  @override
  String get solveGuestTitle => 'Ez ê Wi-Fi bidim mêvan';

  @override
  String get solveGuestBody => 'Kodekê amade dikim, dema bişopîne tê girêdan';

  @override
  String get solveToolsTitle => 'Amûrên pîvanê';

  @override
  String get solveSignalGraphNeedsWifi =>
      'Ji bo grafîka sînyalê pêşî bi Wi-Fi yekê ve girêde.';

  @override
  String get toolSpeedHistory => 'Testa lezê û dîrok';

  @override
  String get toolRawData => 'Daneyên xav';

  @override
  String get toolChannels => 'Kanal';

  @override
  String get toolSignalGraph => 'Grafîka sînyalê';

  @override
  String get toolDnsTest => 'Testa DNS';

  @override
  String get toolNetworkMap => 'Nexşeya torê';

  @override
  String devicesUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cîhazan nas nakim',
    );
    return '$_temp0';
  }

  @override
  String devicesScannedOn(String ssid, String ago) {
    return '$ssid, hat şopandin: $ago';
  }

  @override
  String devicesScannedAgo(String ago) {
    return 'Hat şopandin: $ago';
  }

  @override
  String get devicesStillLooking => 'Hîn digerim, lîste dikare dirêj bibe.';

  @override
  String get devicesLooking => 'Li cîhazan digerim';

  @override
  String get devicesCouldNotLook => 'Min nekarî li cîhazan binêrim';

  @override
  String get devicesRescan => 'Dîsa bişopîne';

  @override
  String get devicesKnownTitle => 'Yên tu nas dikî';

  @override
  String get devicesStrangerAdvice =>
      'Heke yek hebe ku tu hîn nas nakî, şîfreya Wi-Fi li modemê biguherîne. Yê ku şîfreyê nizane nikare dîsa girêbide.';

  @override
  String get deviceAskCta => 'Ev çi ye?';

  @override
  String deviceAskTitle(String name) {
    return '$name çi ye?';
  }

  @override
  String get deviceAskBody => 'Hilbijêre, êdî napirsim.';

  @override
  String get deviceAskOther => 'Ez bi xwe binivîsim';

  @override
  String get deviceChangeKind => 'Cureyê wê biguherîne';

  @override
  String deviceSavedAs(String kind) {
    return 'Wekî $kind hat tomarkirin';
  }

  @override
  String get deviceFindShort => 'Bibîne';

  @override
  String get deviceFindTitle => 'Bibîne ka kîjan e';

  @override
  String get deviceFindBody =>
      'Wi-Fi ya cîhaza ku tu jê guman dikî bigire, paşê dîsa bişopîne. Ya ku winda dibe ew e.';

  @override
  String get deviceFindCta => 'Min girt, dîsa bişopîne';

  @override
  String deviceFindGone(String ip) {
    return '$ip êdî bersiv nade. Bi îhtîmaleke mezin cîhaza ku te girt ew bû.';
  }

  @override
  String deviceFindStill(String ip) {
    return '$ip hîn girêdayî ye. Bi cîhazeke din biceribîne.';
  }

  @override
  String get deviceNeedsLook => 'Deriyekî wê vekirî ye, bitikîne û binêre';

  @override
  String get devicePortsTitle => 'Kontrola deriyên vekirî';

  @override
  String get devicePortsBody =>
      'Li xizmetên ku cîhaz li torê vekirî dihêle dinêre. Tiştekî li cîhazê naguherîne.';

  @override
  String get deviceTypeComputer => 'Komputer';

  @override
  String get deviceTypePrinter => 'Çaper';

  @override
  String get deviceTypeSmartHome => 'Mala jîr';

  @override
  String get guideStepsTitle => 'Van biceribîne';

  @override
  String guidePatternAll(int count) {
    return 'Ji $count pîvanên dawî yek jî nêzî pakêta te nebû';
  }

  @override
  String guidePatternSome(int count, int short) {
    return 'Ji $count pîvanên dawî $short bi eşkereyî di bin pakêta te de bûn';
  }

  @override
  String guidePatternBody(String best, String median) {
    return 'Herî bilind $best, navîn $median Mbps.';
  }

  @override
  String guidePlanLine(String plan) {
    return 'Pakêta te: $plan Mbps';
  }

  @override
  String guidePlanBarsSemantics(String values, String plan) {
    return 'Pîvan ji kevn ber bi nû: $values Mbps. Pakêt: $plan Mbps.';
  }

  @override
  String get onboardingTourOperationsLabel => 'Çareser bike';

  @override
  String get onboardingTourOperationsDesc =>
      'Pirsgirêka xwe hilbijêre, em ê yên mayî bibêjin';

  @override
  String get onboardingTourDiscoveryDesc => 'Kî bi Wi-Fi ya te ve girêdayî ye';

  @override
  String statusRowMeasured(String when) {
    return 'Hat pîvan: $when';
  }

  @override
  String get legWifi => 'Wi-Fi';

  @override
  String get deviceNameless => 'Cîhaza bênav';

  @override
  String get providerNoPlanTitle => 'Leza pakêta te çend e?';

  @override
  String get providerNoPlanBody =>
      'Li ser fatûreya te an di sepana operatorê te de dinivîse. Pîvanên te bi wê re didim ber hev.';

  @override
  String get providerNoTestsTitle => 'Divê ez pêşî bipîvim';

  @override
  String get providerNoTestsBody =>
      'Dema ku bi Wi-Fi ya malê ve girêdayî yî çend caran bipîve. Raporê ez amade dikim.';

  @override
  String get providerUnderTitle => 'Tu leza ku pereyê wê didî nastînî';

  @override
  String get providerBelowTitle => 'Tu hinekî di bin pakêta xwe de yî';

  @override
  String get providerGoodTitle => 'Tu leza ku pereyê wê didî distînî';

  @override
  String providerAverageBody(String average, String plan) {
    return 'Navîniya pîvanên te $average Mbps e, pakêta te $plan Mbps e.';
  }

  @override
  String get providerTestsRow => 'Hejmara pîvanan';

  @override
  String providerMoreTests(int target) {
    return '$target pîvan bêtir qanih dikin. Di rojên cuda de, êvarê jî bipîve.';
  }

  @override
  String get providerShare => 'Raporê bişîne';

  @override
  String get providerMeasure => 'Niha bipîve';

  @override
  String get providerMeasureAgain => 'Careke din bipîve';

  @override
  String get dataRetentionBody =>
      'Şopandin, pîvan û hişyarî piştî vê demê ji telefonê tên jêbirin.';

  @override
  String get scanTargetLabel => 'Tora ku bê şopandin';

  @override
  String get dnsTestAgain => 'Dîsa test bike';

  @override
  String get dnsFastest => 'herî bilez';

  @override
  String get channelStay => 'Ne hewce ye kanala xwe biguherînî';

  @override
  String channelSwitch(int channel) {
    return 'Modema xwe bibe ser kanala $channel';
  }

  @override
  String channelSwitchWhy(int channel, String rating) {
    return 'Kanala $channel bi awayekî diyar aramtir e ($rating/10)';
  }

  @override
  String channelQuietest(int channel) {
    return 'Kanala herî aram a vê bandê: $channel';
  }

  @override
  String get channelsMore => 'Hemû kanal û hûrgulî';

  @override
  String get reportsScanSection => 'Şopandina Wi-Fi ya dawî';

  @override
  String get walkStartTitle => 'Dest bi meşê bike';

  @override
  String get walkStartBody => 'Telefonê li pêşiya xwe bigire, hêdî here.';

  @override
  String get walkSweepTitle => 'Bikeve odeyên din jî';

  @override
  String get walkWeakTitle => 'Li vir sînyal qels e';

  @override
  String get walkWeakBody =>
      'Hinekî li dora wê bigere, da ku bibînim li ku diqede.';

  @override
  String get walkEnoughTitle => 'Te têra xwe geriya';

  @override
  String get walkEnoughBody => 'Tu dikarî biqedînî an jî bidomînî.';

  @override
  String get walkPausedTitle => 'Tomarkirin rawestiya';

  @override
  String get walkOtherAccessPoint =>
      'Telefon derbasî weşaneke din a malê bû. Dema vegere ya yekem, tomarkirin didome.';

  @override
  String get walkWaitingTitle => 'Li benda sînyalê ye';

  @override
  String get walkWaitingBody =>
      'Çend gavan bavêje, tomarkirin bixweber didome.';

  @override
  String get walkNoSignalTitle => 'Li vir hema bêje sînyal tune';

  @override
  String get walkNoSignalBody => 'Min tomar kir. Bidomîne.';

  @override
  String get walkSignalHere => 'Sînyala li vir';

  @override
  String walkRecorded(int count) {
    return '$count cih hatin tomarkirin';
  }

  @override
  String get walkMapEmpty => 'Dema tu dimeşî, nexşe li vir tê xêzkirin.';

  @override
  String get walkFinish => 'Biqedîne';

  @override
  String get walkDone => 'Temam';

  @override
  String get walkLeaveTooltip => 'Ji meşê derkeve';

  @override
  String get walkDiscard => 'Jê bibe û derkeve';

  @override
  String get walkKeepGoing => 'Bidomîne';

  @override
  String walkSpotTitle(String level) {
    return 'Sînyala li vir: $level';
  }

  @override
  String get heatmapTutorialTitle => 'Nexşeya sînyalê ya malê derxe';

  @override
  String get heatmapNewSurveyDialogTitle => 'Meşa nû';

  @override
  String get heatmapNewSurveyHint =>
      'Dema ku dimeşî sînyal bixweber tê tomarkirin.';

  @override
  String get surveyComplete => 'Meş qediya';

  @override
  String get heatmapTutorialStep1 =>
      'Li “Dest bi meşê bike” bixe. Dema ku dimeşî sînyal bixweber tê tomarkirin.';

  @override
  String get heatmapTutorialStep2 =>
      'Bikeve her odeyê; ji korîdor û quncikan jî derbas bibe.';

  @override
  String get discardSurveyTooltip => 'Vê meşê jê bibe';

  @override
  String get placementTooShort => 'Ji bo biryarê meşeke kurt';

  @override
  String get placementTooShortDetail =>
      'Bikeve çend odeyên din, paşê biqedîne.';

  @override
  String get mapFitTooltip => 'Tevahiya nexşeyê nîşan bide';
}
