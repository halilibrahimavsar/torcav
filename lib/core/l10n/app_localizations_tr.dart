// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get deviceTypeRouterGateway => 'Yönlendirici / ağ geçidi';

  @override
  String get deviceTypeAccessPoint => 'Erişim noktası';

  @override
  String get deviceTypeDesktop => 'Masaüstü';

  @override
  String get deviceTypeLaptop => 'Dizüstü';

  @override
  String get deviceTypeMobileDevice => 'Telefon';

  @override
  String get deviceTypeTablet => 'Tablet';

  @override
  String get deviceTypeSmartTV => 'Televizyon';

  @override
  String get deviceTypeNASStorage => 'NAS / depolama';

  @override
  String get deviceTypeGameConsole => 'Oyun konsolu';

  @override
  String get deviceTypeIPCamera => 'IP Kamera';

  @override
  String get deviceTypeSmartSpeaker => 'Akıllı hoparlör';

  @override
  String get deviceTypeServer => 'Sunucu';

  @override
  String get deviceTypeUnknown => 'Bilinmiyor';

  @override
  String get notificationOpenAction => 'Bildirimi aç';

  @override
  String get quickScan => 'Hızlı tarama';

  @override
  String get deepScan => 'Derin tarama';

  @override
  String get scanModesTitle => 'Tarama modları';

  @override
  String get scanModesInfo =>
      'Hızlı tarama yayınları dinler. Derin tarama aktif olarak ağları sorgular.';

  @override
  String get readyToScan => 'Taramaya hazır';

  @override
  String get noSignalsDetected => 'Sinyal tespit edilmedi';

  @override
  String get compareWithPreviousScan => 'Önceki tarama ile karşılaştır';

  @override
  String networksCount(int count) {
    return '$count ağ';
  }

  @override
  String filteredNetworksCount(int count, int total) {
    return '$total ağdan $count tanesi';
  }

  @override
  String get securityAlertsTooltip => 'Güvenlik uyarılarını görüntüle';

  @override
  String get livePulse => 'Ölçümler';

  @override
  String get networkLogs => 'Ağ günlükleri';

  @override
  String get ipLabel => 'IP';

  @override
  String get gatewayLabel => 'Ağ geçidi';

  @override
  String get noSnapshotAvailable =>
      'Henüz tarama yok. Önce Çevredeki ağlar\'ı aç.';

  @override
  String get scanComparisonTitle => 'Tarama karşılaştırma';

  @override
  String get comparisonNeedsTwoScans =>
      'Karşılaştırma için en az 2 tarama gereklidir.\n\nDeğişiklikleri görmek için başka bir tarama yap.';

  @override
  String get noChangesDetected =>
      'Son iki tarama arasında değişiklik tespit edilmedi.';

  @override
  String newNetworksCountLabel(int count) {
    return 'YENİ ($count)';
  }

  @override
  String goneNetworksCountLabel(int count) {
    return 'GİDEN ($count)';
  }

  @override
  String changedNetworksCountLabel(int count) {
    return 'DEĞİŞEN ($count)';
  }

  @override
  String get hiddenLabel => '[Gizli]';

  @override
  String channelLabel(int channel) {
    return 'K$channel';
  }

  @override
  String get securityLabel => 'Güvenlik';

  @override
  String get initiatingSpectrumScan => 'Çevredeki ağlara bakıyorum...';

  @override
  String get broadcastingProbeRequests =>
      'Yerel sinyal ortamı analiz ediliyor...';

  @override
  String get noRadiosInRange => 'Menzilde radyo bulunamadı';

  @override
  String get noNetworksMatchFilter => 'Filtreye uygun ağ bulunamadı';

  @override
  String get searchSsidBssidVendor => 'Ağ ara';

  @override
  String sortPrefix(String option) {
    return 'Sırala: $option';
  }

  @override
  String get bandAll => 'Tüm bantlar';

  @override
  String get sortSignal => 'Sinyal';

  @override
  String get sortName => 'İsim';

  @override
  String get sortChannel => 'Kanal';

  @override
  String get sortSecurity => 'Güvenlik';

  @override
  String get sortByTitle => 'Sırala';

  @override
  String recommendationTip(String channels, String band) {
    return '$band bandında en uygun kanallar: $channels';
  }

  @override
  String get channelInterferenceTitle => 'Kanal girişimi';

  @override
  String get networksLabel => 'Ağlar';

  @override
  String openCount(int count) {
    return '$count AÇIK';
  }

  @override
  String get interfaceLabel => 'Arayüz';

  @override
  String bandwidthLabel(int width) {
    return '$width MHz';
  }

  @override
  String get wifiStandardLegacy => 'Wi-Fi (eski)';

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
  String get deviceTypeWorkstation => 'İş İstasyonu';

  @override
  String get deviceTypePrinterIoT => 'Yazıcı ya da akıllı ev cihazı';

  @override
  String get vendorAndroidRestricted => 'Android cihazı (kısıtlı)';

  @override
  String get vendorAndroidLimited => 'Bilinmiyor (Android kısıtlı)';

  @override
  String frequencyLabel(int freq) {
    return '$freq MHz';
  }

  @override
  String get reportsTitle => 'Raporlar';

  @override
  String get saveReportDialog => 'Raporu kaydet';

  @override
  String get errorLabel => 'Hata';

  @override
  String get savePdfReportDialog => 'PDF raporu kaydet';

  @override
  String get scanning => 'Taranıyor...';

  @override
  String get intelligenceReportTitle => 'Tarama özeti';

  @override
  String get discoveredEndpointsTitle => 'Bulunan cihazlar';

  @override
  String newDeviceFound(String ip) {
    return '1 yeni cihaz: $ip';
  }

  @override
  String newDevicesFound(int count) {
    return 'Ağında $count yeni cihaz bulundu';
  }

  @override
  String get targetSubnet => 'Hedef IP / alt ağ';

  @override
  String get scanAllCaps => 'Tara';

  @override
  String get refreshScanTooltip => 'Taramayı yenile';

  @override
  String get band24Ghz => '2,4 GHz';

  @override
  String get band5Ghz => '5 GHz';

  @override
  String get band6Ghz => '6 GHz';

  @override
  String get no24GhzChannels => '2,4 GHz kanalı bulunamadı.';

  @override
  String get no5GhzChannels => '5 GHz kanalı bulunamadı.';

  @override
  String get no6GhzChannels => '6 GHz kanalı bulunamadı.';

  @override
  String get analyzing => 'Analiz ediliyor...';

  @override
  String get runScanFirst =>
      'Ağ haritasını oluşturmak için önce bir tarama yap';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get thisDevice => 'Bu cihaz';

  @override
  String get gatewayDevice => 'Ağ geçidi';

  @override
  String get pingAction => 'Gecikmeyi test et';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get appearance => 'Görünüm';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get theme => 'Tema';

  @override
  String get settingsDefaultScanPasses => 'Varsayılan tarama geçişi';

  @override
  String get settingsMonitoringInterval => 'İzleme aralığı';

  @override
  String get settingsBackendPreference => 'Backend tercihi';

  @override
  String get settingsIncludeHidden => 'Gizli ağları dahil et';

  @override
  String get settingsStrictSafety => 'Sıkı güvenlik modu';

  @override
  String get settingsStrictSafetyDesc => 'Tehlikeli işlemleri kısıtla';

  @override
  String get settingsAiClassification => 'AI cihaz sınıflandırma';

  @override
  String get settingsAiClassificationDesc =>
      'Yerel AI destekli cihaz tespiti ve tanımlamayı etkinleştirir.';

  @override
  String get aiBadgeLabel => 'AI';

  @override
  String get darkTheme => 'Koyu';

  @override
  String get lightTheme => 'Açık';

  @override
  String get exportJson => 'JSON olarak gönder';

  @override
  String get exportHtml => 'Web sayfası olarak gönder (HTML)';

  @override
  String get exportPdf => 'PDF olarak gönder';

  @override
  String get printPdf => 'Yazdır';

  @override
  String get navWifi => 'Wi-Fi';

  @override
  String get backendLabel => 'Yöntem';

  @override
  String get defenseTitle => 'Güvenlik';

  @override
  String get knownNetworks => 'Bilinen ağlar';

  @override
  String get noIdentifiedNetworks => 'Laboratuvar arşivinde tanımlanmış ağ yok';

  @override
  String get securityTimeline => 'Güvenlik zaman çizelgesi';

  @override
  String get noSecurityEvents => 'Kayıtlı güvenlik olayı yok';

  @override
  String get dnsSecurityTitle => 'DNS güvenliği';

  @override
  String get dnsPerformanceBenchmark => 'Hangisi daha hızlı?';

  @override
  String dnsResultLatency(int ms) {
    return '$ms ms';
  }

  @override
  String get osNetworkDevice => 'Ağ cihazı (TTL≈255)';

  @override
  String get osWindows => 'Windows (TTL≈128)';

  @override
  String get osLinuxMacOS => 'Linux / macOS (TTL≈64)';

  @override
  String get osUnknown => 'Bilinmeyen işletim sistemi';

  @override
  String get osDetectedLabel => 'İşletim sistemi';

  @override
  String get hostnameLookupAction => 'Hostname sorgula';

  @override
  String get osDetectAction => 'İşletim sistemi tespit et';

  @override
  String get latencyLabel => 'Gecikme';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String logIdLabel(String id) {
    return 'GÜNLÜK_KİMLİĞİ: $id';
  }

  @override
  String targetLabel(String target) {
    return 'HEDEF: $target';
  }

  @override
  String get dnsStatusInconsistent => 'Tutarsız';

  @override
  String get notAvailableCaps => 'Yok';

  @override
  String get evilTwinSignalOuiMismatch =>
      'İki erişim noktası farklı donanım üreticilerinden geliyor (MAC önekleri eşleşmiyor).';

  @override
  String get evilTwinSignalSecurityDowngrade =>
      'Çift farklı şifreleme sunuyor — tipik bir sürüm düşürme saldırısı (örneğin gerçek ağ = WPA3, sahte = WPA2 veya Açık).';

  @override
  String get evilTwinSignalSameBandChannelDrift =>
      'Her ikisi de aynı frekans bandında ancak çok farklı kanallarda yayın yapıyor — gerçek radyolar nadiren bu kadar uzağa sıçrar.';

  @override
  String get evilTwinSignalChannelWidthMismatch =>
      'Farklı kanal genişlikleri kullanıyorlar (örneğin 80 MHz\'e karşı 20 MHz). Ucuz sahte donanımlar genellikle kopyaladıkları cihazdan daha dar çalışır.';

  @override
  String get evilTwinSignalWpsToggleMismatch =>
      'WPS bir erişim noktasında etkin, diğerinde değil.';

  @override
  String get evilTwinSignalPmfToggleMismatch =>
      'Korumalı Yönetim Çerçeveleri (802.11w) bir tarafta etkin, diğerinde değil.';

  @override
  String get evilTwinSignalHiddenVsVisible =>
      'Bir erişim noktası gizli, diğeri adını açıkça yayınlıyor.';

  @override
  String get evilTwinSignalSharedMldMac =>
      'Her ikisi de aynı Wi-Fi 7 çoklu bağlantı MAC\'ini paylaşıyor — bunlar kelimenin tam anlamıyla aynı fiziksel erişim noktasıdır.';

  @override
  String get evilTwinSignalBssidProximity =>
      'MAC adresleri yalnızca son hanelerde farklılık gösteriyor — üreticiler bu kalıbı aynı yönlendiricideki radyolar için kullanır.';

  @override
  String get evilTwinSignalCrossBandSibling =>
      'Farklı Wi-Fi bantlarında (2.4 / 5 / 6 GHz) bulunuyorlar ancak aynı üreticiyi ve güvenliği paylaşıyorlar — klasik çift bantlı yönlendirici kalıbı.';

  @override
  String get evilTwinSignalKnownMeshVendor =>
      'Her iki MAC adresi de bilinen bir mesh yönlendirici ailesine aittir (Eero, Google Nest, Asus AiMesh, Netgear Orbi, TP-Link Deco veya Linksys Velop). Mesh düğümleri aynı Wi-Fi adını bilerek paylaşır.';

  @override
  String get evilTwinSafeHeadline =>
      'Farklı bantlarda aynı yönlendirici gibi görünüyor';

  @override
  String get evilTwinSafeWhatIs =>
      'Çoğu ev yönlendiricisi aynı Wi-Fi adını (SSID) 2,4 GHz, 5 GHz ve bazen 6 GHz üzerinden yayınlar. Telefonun bunları tek bir cihaz olsalar bile ayrı erişim noktaları olarak görür. Mesh sistemleri de aynı şekilde çalışır — her düğüm paylaşılan tek bir ad kullanır.';

  @override
  String get evilTwinSafeWhyItMatters =>
      'Bu eşleşme normaldir ve beklenen bir durumdur — işlem yapılmasına gerek yoktur. Bunu burada yalnızca kontrol ettiğimizi ve elediğimizi bilmen için gösteriyoruz.';

  @override
  String get evilTwinSafeAction =>
      'Yapılacak bir şey yok. Bu aynı yönlendirici veya mesh sisteminin bir parçası.';

  @override
  String get evilTwinSafePhrase =>
      'Bu çifti kontrol ettik ve normal bir çift bantlı yönlendirici veya mesh kalıbıyla eşleşiyor — bir saldırı değil.';

  @override
  String get evilTwinNoPatternHeadline => 'Evil-twin kalıbı tespit edilmedi';

  @override
  String get evilTwinNoPatternAction =>
      'Acil bir durum yok. Ortamında bir şeylerin değiştiğinden şüpheleniyorsan taramayı tekrar çalıştır.';

  @override
  String get evilTwinNoPatternPhrase =>
      'Bu adı paylaşan erişim noktaları arasında bazı küçük farklılıklar var, ancak bir saldırı gibi görünecek kadar değil.';

  @override
  String get evilTwinWhatIs =>
      'Bir \"evil twin\", gerçek bir ağın adını kopyalayan sahte bir Wi-Fi ağıdır — genellikle evin veya iş yerindeki ağ veya popüler bir kafe erişim noktasıdır. Amaç, telefonunun gerçek olan yerine saldırganın yönlendiricisine bağlanmasını sağlamaktır.';

  @override
  String get evilTwinWhyItMatters =>
      'Cihazın saldırganın Wi-Fi ağına bağlandığında, şifrelenmemiş trafiği okuyabilir veya kurcalayabilir, sahte giriş sayfaları sunabilir, seni benzer görünümlü web sitelerine yönlendirebilir veya HTTPS\'yi düzgün kullanmayan uygulamalara yazılan şifreleri ele geçirebilirler. Bankacılık, e-posta ve mesajlaşma olağan hedeflerdir.';

  @override
  String get evilTwinHighHeadline =>
      'Güçlü evil-twin kalıbı — bu ağı güvenilmez olarak kabul et';

  @override
  String get evilTwinMediumHeadline =>
      'Şüpheli twin kalıbı — bağlanmadan önce doğrula';

  @override
  String get evilTwinLowHeadline => 'Zayıf twin sinyali — buna dikkat et';

  @override
  String evilTwinHighPhrase(int pct) {
    return 'Güven: %$pct. Bu adı kullanan iki erişim noktası arasında birden fazla güçlü uyumsuzluk var. Bu, bir saldırganın bir Wi-Fi\'yi taklit ederken oluşturduğu kalıptır.';
  }

  @override
  String evilTwinMediumPhrase(int pct) {
    return 'Güven: %$pct. Bu adı paylaşan erişim noktaları arasında birkaç ayrıntı örtüşmüyor. İyi niyetli olabilir, ancak güvenmeden önce doğrula.';
  }

  @override
  String evilTwinLowPhrase(int pct) {
    return 'Güven: %$pct. Birkaç küçük uyumsuzluk fark edildi. Büyük olasılıkla iyi niyetli — tekrar kontrol edebilmen için işaretlendi.';
  }

  @override
  String get evilTwinActionPasswords =>
      'Bu Wi-Fi\'ye bağlıyken şifre, ödeme ayrıntıları veya iki faktörlü kodlar girme.';

  @override
  String get evilTwinActionCheckMac =>
      'Evdeysen, yönlendiricinin altında yazan gerçek MAC\'i (BSSID) kontrol et ve bu ağ için gösterilen BSSID\'lerle karşılaştır.';

  @override
  String get evilTwinActionForgetNetwork =>
      'Telefonunun Wi-Fi ayarlarından ağı unut ve yalnızca doğruladığın BSSID\'ye manuel olarak tekrar bağlan.';

  @override
  String get evilTwinActionSecurityDowngrade =>
      'İki erişim noktasından biri diğerinden daha zayıf şifreleme kullanıyor. Her zaman daha güçlü olanı seç (WPA3 > WPA2 > Açık).';

  @override
  String get evilTwinActionDisconnectNow =>
      'Şimdi bu Wi-Fi bağlantısını kes ve hangi BSSID\'nin gerçek olduğunu doğrulayana kadar mobil veriye geç.';

  @override
  String get evilTwinActionHardwareVendor =>
      'İki yönlendirici farklı donanım üreticilerinden geliyor — gerçek yönlendiricin aniden üretici değiştirmemelidir.';

  @override
  String get ipAddrLabel => 'IP adresi';

  @override
  String get macValLabel => 'MAC değeri';

  @override
  String get mnfrLabel => 'Satıcı';

  @override
  String get hiddenNetwork => 'Gizli Ağ';

  @override
  String get signalGraph => 'Sinyal grafiği';

  @override
  String get riskFactors => 'Risk faktörleri';

  @override
  String get vulnerabilities => 'Zafiyetler';

  @override
  String get bssId => 'BSSID';

  @override
  String get channel => 'Kanal';

  @override
  String get security => 'Güvenlik';

  @override
  String get signal => 'Sinyal';

  @override
  String recommendationLabel(String text) {
    return 'ÖNERİ: $text';
  }

  @override
  String get noVulnerabilities => 'Hiçbir zafiyet tespit edilmedi.';

  @override
  String get securityScoreTitle => 'Güvenlik puanı';

  @override
  String get securityScoreDesc =>
      'Güvenlik puanı (0-100) bu ağın ne kadar iyi korunduğunu gösterir. Yüksek puan daha iyidir. Şifreleme türü, WPS durumu ve diğer güvenlik özellikleri dikkate alınır.';

  @override
  String get networkSecurity => 'Ağ Güvenliği';

  @override
  String get portScanCommonPorts => 'Yaygın kapılar';

  @override
  String get portScanCustomRange => 'Aralık';

  @override
  String get portScanAllPorts => 'Hepsi';

  @override
  String get portScanFullScanWarning =>
      '65.535 kapının hepsine bakmak uzun sürer.';

  @override
  String get portScanStartPort => 'Başlangıç portu';

  @override
  String get portScanEndPort => 'Bitiş portu';

  @override
  String get portScanTooManyPorts =>
      '1000\'den fazla kapıya bakmak yavaş olabilir.';

  @override
  String get portScanSearching =>
      'Açık portlar aranıyor. Bu işlem biraz zaman alabilir...';

  @override
  String portScanProbing(int port) {
    return 'Port $port taranıyor...';
  }

  @override
  String portScanFoundCount(int count) {
    return 'Şu ana kadar $count açık servis bulundu.';
  }

  @override
  String get capabilitiesLabel => 'Özellikler';

  @override
  String get wifi7MldLabel => 'Wi-Fi 7 MLD';

  @override
  String get tagWpa3Desc =>
      'WPA3 en yeni Wi-Fi güvenlik standardıdır — yüksek düzeyde güvenlidir.';

  @override
  String get tagWpa2Desc =>
      'WPA2 güçlü bir güvenlik standardıdır — günlük kullanım için güvenlidir.';

  @override
  String get tagWpaDesc =>
      'WPA, bilinen zayıflıkları olan eski bir güvenlik standardıdır.';

  @override
  String get tagWpsDesc =>
      'WPS (Wi-Fi Korumalı Kurulum) açık. Modem PIN yöntemine izin veriyorsa PIN deneme yanılmayla bulunabilir; düğmeyle WPS çok daha az açıktır.';

  @override
  String get tagPmfDesc =>
      'Korumalı Yönetim Çerçeveleri (PMF/MFP), kimlik doğrulama saldırılarına karşı koruma sağlar.';

  @override
  String get tagEssDesc =>
      'ESS (Genişletilmiş Servis Seti), bunun standart bir erişim noktası ağı olduğu anlamına gelir.';

  @override
  String get tagCcmpDesc =>
      'CCMP (AES), WPA2/WPA3 ile kullanılan güçlü bir şifreleme yöntemidir.';

  @override
  String get tagTkipDesc =>
      'TKIP, eski ve daha zayıf bir şifreleme yöntemidir. CCMP/AES tercih edilir.';

  @override
  String get tagUnknownDesc => 'Beacon karelerinden gelen ağ özelliği bayrağı.';

  @override
  String get activeNodeRecon => 'Cihazlar aranıyor…';

  @override
  String get interrogatingSubnet =>
      'Ağındaki her adrese kimin olduğu soruluyor.';

  @override
  String get nodesLabel => 'Düğümler';

  @override
  String get riskAvgLabel => 'Risk ort.';

  @override
  String get servicesLabel => 'Servisler';

  @override
  String get openPortsLabel => 'Açık portlar';

  @override
  String get subnetLabel => 'Alt Ağ';

  @override
  String get cidrTargetLabel => 'CIDR hedefi';

  @override
  String portsCountLabel(int count) {
    return '$count PORT';
  }

  @override
  String get riskLabel => 'Risk';

  @override
  String get searchLanPlaceholder =>
      'IP, ana bilgisayar adı veya satıcıya göre ara...';

  @override
  String get hasVulnerabilitiesLabel => 'Zafiyetleri olanlar';

  @override
  String get securityStatusSecure => 'Güvenli';

  @override
  String get securityStatusModerate => 'Orta derece';

  @override
  String get securityStatusAtRisk => 'Risk altında';

  @override
  String get securityStatusCritical => 'Kritik';

  @override
  String get securitySummarySecure =>
      'Bağlantın iyi görünüyor! Bu ağ güçlü şifreleme kullanıyor ve yaygın saldırılara karşı iyi korunuyor.';

  @override
  String get securitySummaryModerate =>
      'Bu ağın makul bir güvenliği var ancak bazı potansiyel zayıf noktaları bulunuyor. Günlük kullanım için güvenlidir, ancak hassas işlemlerden kaçın.';

  @override
  String get securitySummaryAtRisk =>
      'Bu ağda verilerini riske atan güvenlik sorunları var. Bağlıyken şifre veya kişisel bilgilerini girmekten kaçın.';

  @override
  String get securitySummaryCritical =>
      'Uyarı: Bu ağ güvenli değil. Yakındakiler hangi sitelere bağlandığını ve HTTPS olmayan içeriği görebilir. Bir VPN kullan veya ağ değiştir.';

  @override
  String get riskFactorNoEncryption => 'Şifreleme kullanılmıyor';

  @override
  String get riskFactorDeprecatedEncryption =>
      'Kullanımdan kaldırılmış şifreleme (WEP)';

  @override
  String get riskFactorLegacyWpa => 'Eski WPA kullanımda';

  @override
  String get riskFactorHiddenSsid => 'Gizli SSID davranışı';

  @override
  String get riskFactorWeakSignal => 'Zayıf sinyal ortamı';

  @override
  String get riskFactorWpsEnabled => 'WPS PIN saldırı yüzeyi açık';

  @override
  String get riskFactorPmfNotEnforced =>
      'PMF zorunlu değil — deauth yanıltması mümkün';

  @override
  String get refresh => 'Yenile';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get waitingForData => 'Veri bekleniyor...';

  @override
  String signalMonitoringTitle(String ssid) {
    return 'Sinyal: $ssid';
  }

  @override
  String get heatmapTooltip => 'Isı haritası';

  @override
  String get signalCaps => 'Sinyal';

  @override
  String get channelCaps => 'Kanal';

  @override
  String get frequencyCaps => 'Frekans';

  @override
  String bandChannels(String band) {
    return '$band kanalları';
  }

  @override
  String get recommendedChannel => 'Önerilen kanal';

  @override
  String get riskFactorFingerprintDrift =>
      'SSID parmak izi kayması tespit edildi';

  @override
  String get riskFactorHoneypotPattern =>
      'SSID bilinen tuzak (honeypot) desenleriyle eşleşiyor';

  @override
  String get riskFactorNo5Ghz => '5 GHz bandı tespit edilemedi';

  @override
  String get riskFactorKnownVulnerability => 'Bilinen donanım güvenlik açığı';

  @override
  String get riskFactorEvilTwinCandidate =>
      'Bu SSID\'yi paylaşan Evil Twin adayı';

  @override
  String get riskFactorChannelCongested => 'Kanalda yoğun sıkışıklık var';

  @override
  String get historyCaps => 'Geçmiş';

  @override
  String get consistentlyBestChannel => 'Sürekli en iyi kanal';

  @override
  String get avgScore => 'Ort. skor';

  @override
  String get channelBondingTitle => 'Kanal birleştirme';

  @override
  String get channelBondingDesc =>
      'Kanal birleştirme, bant genişliğini artırmak için 2 veya daha fazla bitişik kanalı birleştirir (40 MHz = 2×, 80 MHz = 4×, 160 MHz = 8×). Daha geniş kanallar daha yüksek hızlar sağlar ancak daha fazla komşu ağla çakışabilir.';

  @override
  String get qualityExcellent => 'Mükemmel';

  @override
  String get qualityVeryGood => 'Çok iyi';

  @override
  String get qualityGood => 'İyi';

  @override
  String get qualityFair => 'Orta';

  @override
  String get qualityCongested => 'Yoğun';

  @override
  String channelBondingHeader(int count) {
    return 'KANAL BİRLEŞTİRME ($count AP)';
  }

  @override
  String get hiddenSsidLabel => '[Gizli]';

  @override
  String get noHistoryPlaceholder =>
      'Henüz geçmiş yok.\nKanal derecelendirmeleri bu ekranı her açtığında kaydedilir.';

  @override
  String historySummaryInfo(int sessions, int samples) {
    return '$sessions oturum · $samples örnek · yüksek = daha az yoğun';
  }

  @override
  String get scanReportTitle => 'Torcav Wi-Fi tarama raporu';

  @override
  String get reportTime => 'Zaman';

  @override
  String get ssidHeader => 'SSID';

  @override
  String get bssidHeader => 'BSSID';

  @override
  String get dbmHeader => 'dBm';

  @override
  String get channelHeader => 'CH';

  @override
  String get navDashboard => 'Durum';

  @override
  String get navDiscovery => 'Cihazlar';

  @override
  String get navOperations => 'Çöz';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get ssid => 'SSID';

  @override
  String get channelInterferenceDescription =>
      'Wi-Fi kanalları radyo istasyonları gibidir. Birçok ağ aynı kanalı paylaştığında birbirlerini yavaşlatırlar - herkesin aynı anda konuşması gibi. Daha az kalabalık bir kanala geçmek hızını ve güvenilirliğini artırabilir.';

  @override
  String securityEventType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'rogueApSuspected': 'Şüpheli AP Tespiti',
      'deauthBurstDetected': 'Deauth Patlaması Tespiti',
      'captivePortalDetected': 'Captive Portal Tespiti',
      'evilTwinDetected': 'Evil Twin Tespiti',
      'deauthAttackSuspected': 'Şüpheli Deauth Saldırısı',
      'encryptionDowngraded': 'Şifreleme Düzeyi Düşürüldü',
      'unsupportedOperation': 'Desteklenmeyen İşlem',
      'arpSpoofingDetected': 'ARP Spoofing Tespiti',
      'dnsHijackingDetected': 'DNS Hijacking Tespiti',
      'other': '$type',
    });
    return '$_temp0';
  }

  @override
  String get historyAllBands => 'Tümü';

  @override
  String get historyBestChannel => 'En iyi kanal';

  @override
  String get historyAvgRating => 'Ort. puan';

  @override
  String get historySessions => 'Oturumlar';

  @override
  String get historyLineChart => 'Çizgi grafik';

  @override
  String get historyHeatmap => 'Isı haritası';

  @override
  String get historyNoDataForFilter => 'Seçili filtre için veri yok.';

  @override
  String get historyChannelRatings => 'Kanal puanları';

  @override
  String get dnsSecurityTest => 'DNS güvenlik testi';

  @override
  String get dnsSecure => 'DNS\'inde sorun görmedim';

  @override
  String get dnsWarning => 'DNS\'inde bakılması gereken bir şey var';

  @override
  String get dnsHijacked => 'DNS cevapların değiştiriliyor';

  @override
  String dnsLastCheck(String hour, String minute) {
    return 'Son kontrol: $hour:$minute';
  }

  @override
  String get dnsTestNow => 'Testi başlat';

  @override
  String get dnsTesting => 'Test ediliyor...';

  @override
  String get dnsCurrentDns => 'Mevcut DNS';

  @override
  String get dnsIspProvider => 'Çözücü';

  @override
  String get jitterLabel => 'Jitter';

  @override
  String get evilTwinAlertTitle => 'Sahte erişim noktası tespit edildi';

  @override
  String get evilTwinAlertBody =>
      'Bir ağ, bilinen bir erişim noktasını taklit ediyor. Tanımadığın ağlara bağlanma.';

  @override
  String get wpsWarningTitle => 'WPS açık';

  @override
  String get wpsWarningBody =>
      'Yakında WPS\'i açık ağlar var. PIN yöntemi açıksa parola aşılabilir; kendi modeminse ayarlardan kapat.';

  @override
  String get speedTestHistory => 'Test geçmişi';

  @override
  String get noSpeedTestHistory =>
      'Henüz kayıtlı test yok. İlk testi yukarıdan başlat.';

  @override
  String get vulnLabTitle => 'Güvenlik laboratuvarı';

  @override
  String get vulnLabSubtitle => 'Bağlı ağında güvenlik testleri yap';

  @override
  String get vulnLabRunAll => 'Tüm testleri çalıştır';

  @override
  String get vulnLabRunning => 'Taranıyor...';

  @override
  String get vulnLabNoNetwork =>
      'Test edecek tarama yok. Wi-Fi ve konum iznini açıp yakındaki ağları tarayınca burada test edebilirsin.';

  @override
  String get vulnLabAllClear =>
      'Tüm testler geçti. Bu ağda herhangi bir zafiyet bulunmadı.';

  @override
  String vulnLabFoundCount(int count) {
    return '$count sorun bulundu';
  }

  @override
  String get trustNetwork => 'Ağa güven';

  @override
  String get untrustNetwork => 'Güveni kaldır';

  @override
  String get trustedBaselineBadge => 'Güvenilen tabanlar';

  @override
  String get dnsProtocol => 'Protokol';

  @override
  String get dnsSsec => 'DNSSEC';

  @override
  String get dnsDohLabel => 'DoH';

  @override
  String get dnsDotLabel => 'DoT';

  @override
  String get dnsReachable => 'Erişilebilir';

  @override
  String get dnsBlocked => 'Engelli';

  @override
  String get dnsEncryptedBlocked =>
      'Bu ağ şifreli DNS\'i engelliyor — sorguların düz metin olarak iletiliyor.';

  @override
  String get dnsInfoHijackingTitle => 'DNS ele geçirme (hijacking)';

  @override
  String get dnsInfoHijackingDesc =>
      'Ağ sağlayıcının veya kötü niyetli bir aktörün DNS sorgularını sahte sunuculara yönlendirmesidir. Bu, etkinliğini izlemelerine veya belirli web sitelerini engellemelerine olanak tanır.';

  @override
  String get dnsInfoEncryptedTitle => 'Şifreli DNS (DoH/DoT)';

  @override
  String get dnsInfoEncryptedDesc =>
      'HTTPS üzerinden DNS (DoH) ve TLS üzerinden DNS (DoT), sorgularını şifreli bir katmana sarar. Bu, isteklerinin yerel izleyiciler ve ağ yöneticileri tarafından okunamaz hale gelmesini sağlar.';

  @override
  String get dnsInfoDnssecTitle => 'DNSSEC';

  @override
  String get dnsInfoDnssecDesc =>
      'DNS Güvenlik Uzantıları, sorgularına kriptografik imzalar ekler. Bu, bir sunucunun sana meşru siteler için sahte IP adresleri gönderdiği \'spoofing\' saldırılarını önler.';

  @override
  String get dnsInfoResolverDriftTitle => 'DNS çözücü kayması';

  @override
  String get dnsInfoResolverDriftDesc =>
      'DNS isteklerinin yapılandırılanlardan farklı sağlayıcılar tarafından işlendiği tespit edildiğinde ortaya çıkar; bu durum şeffaf proxy kullanımı veya yönlendirme değişikliklerinden kaynaklanabilir.';

  @override
  String get netInfoSsidTitle => 'SSID (ağ adı)';

  @override
  String get netInfoSsidDesc =>
      'Wi-Fi ağının genel adıdır. Yaygın olsa da, saldırganlar tarafından seni sahte bir erişim noktasına bağlamak için taklit edilebilir.';

  @override
  String get netInfoBssidTitle => 'BSSID (donanım adresi)';

  @override
  String get netInfoBssidDesc =>
      'Kablosuz yönlendiricinin benzersiz donanım adresidir (MAC). Meşru donanıma bağlı olduğunu ve bir yazılım kopyasına bağlı olmadığını doğrulamak için kullanışlıdır.';

  @override
  String get netInfoGatewayTitle => 'Varsayılan ağ geçidi';

  @override
  String get netInfoGatewayDesc =>
      'Yönlendiricinin yerel IP adresidir. Tüm trafiğin bu noktadan geçer. Bu adres beklenmedik şekilde değişirse, bir Ortadaki Adam (MitM) saldırısına işaret edebilir.';

  @override
  String get dnsReadyStatus => 'DNS\'in sağlam mı?';

  @override
  String get dnsIdleDescription =>
      'Site adlarını kimin çözdüğüne, cevapların değiştirilip değiştirilmediğine ve hangisinin hızlı olduğuna bakar.';

  @override
  String get netSecInfoTitle => 'Ağ güvenliği modülü';

  @override
  String get netSecInfoDesc =>
      'Kötü İkiz (Evil Twin) saldırılarına ve sahte ağlara karşı koruma sağlamak için bağlı ağların bütünlüğünü izler ve güvenilir profillerini yönetir.';

  @override
  String get aboutSpectrumTitle => 'Kanal nedir?';

  @override
  String get aboutSpectrumWhatHeader => 'Nedir?';

  @override
  String get aboutSpectrumWhatBody =>
      'Wi-Fi cihazları, radyo spektrumunun \"kanal\" denilen dilimleri üzerinden konuşur. 2,4 GHz bandında üst üste binmeyen yalnızca 3 kanal vardır (1, 6, 11) ve bu band en kalabalık olanıdır. 5 GHz bandında çok daha fazla kanal bulunur ve parazit azdır. En yeni 6 GHz bandı (Wi-Fi 6E/7) ise çoğu evde neredeyse boştur.';

  @override
  String get aboutSpectrumWhyHeader => 'Ne işe yarar?';

  @override
  String get aboutSpectrumWhyBody =>
      'Birden fazla ağ aynı kanalı paylaşırsa sırayla konuşmak zorunda kalır ve hız düşer (Aynı Kanal Paraziti). 2,4 GHz\'de yan kanallar bile birbirinin üzerine biner ve cızırtı oluşturur (Komşu Kanal Paraziti). Sessiz bir kanal seçmek; hızı, gecikmeyi ve bağlantı kararlılığını doğrudan iyileştirir.';

  @override
  String get aboutSpectrumHowHeader => 'Nasıl yapılır?';

  @override
  String get aboutSpectrumHowBody =>
      'Bu ekran çevredeki tüm Wi-Fi ağlarını tarar; her kanalı rakip ağ sayısına, sinyal güçlerine ve komşu kanallarla örtüşmeye göre 0-10 arasında puanlar. Yeşil işaretli (≥8) bir kanal seç: şu an en az kalabalık olan budur. Geçmiş sekmesi, o kanalın zaman içinde temiz kalıp kalmadığını gösterir.';

  @override
  String get bandSpectrumTitle => 'Kanalların sakinliği';

  @override
  String get bandSpectrumInfoTitle => 'Kanal spektrumu';

  @override
  String get bandSpectrumInfoBody =>
      'Her bar bir kanaldır. Yüksek ve yeşil barlar sessiz; kısa kırmızı barlar kalabalık demektir. Bara dokunarak puanı (0-10) görebilirsin. Aynı kanalı paylaşan her ağ puandan 2 düşer (Aynı Kanal Paraziti); 2,4 GHz\'de komşu kanallardaki ağlar daha az puan düşürür (Komşu Kanal Paraziti). Yakın ve güçlü ağlar, uzak ve zayıf ağlardan daha fazla cezalandırılır.';

  @override
  String get consistentChannelInfoTitle => 'Tutarlı en iyi kanal';

  @override
  String get consistentChannelInfoBody =>
      'Anlık tarama yanıltıcı olabilir: şu an sessiz olan bir kanal birazdan kalabalıklaşabilir. Geçmiş tüm taramalarını her kanal için ortalayıp en yüksek skorla istikrarlı kalan kanalı öne çıkarırız. Anlık öneriden farklıysa, geçmişte istikrarlı olan kanal genellikle uzun vadede daha güvenli seçimdir.';

  @override
  String get dfsBadgeLabel => 'DFS';

  @override
  String get dfsBadgeTooltip =>
      'DFS — meteoroloji/askeri radarla paylaşılır; yönlendiricin bu kanaldan kısa süreliğine ayrılabilir';

  @override
  String get dfsInfoTitle => 'DFS nedir?';

  @override
  String get dfsInfoBody =>
      'DFS (Dynamic Frequency Selection — Dinamik Frekans Seçimi) kanalları, 5 GHz bandının 52-64 ve 100-144 arasındaki kanallarıdır. Bu kanallar yasal olarak hava durumu ve askeri radarlarla paylaşılır. Wi-Fi, bu radarlara öncelik vermek zorundadır: yönlendiricin bir radar darbesi algılarsa kanaldan en az 60 saniye boyunca ayrılmak zorundadır — bu süre boyunca cihazların kısa süreliğine bağlantısı kopar ve başka bir kanala geçer. DFS kanalları genelde daha az kalabalık olduğu için yüksek puan alır; ancak havalimanı, liman veya meteoroloji istasyonu yakınlarında istikrarsız olabilir. Bu riski yansıtmak için skordan 0.5 puan düşürürüz. Yakında radar kaynağı yoksa kullanılabilir; aksi takdirde tercih etmemekte fayda vardır.';

  @override
  String get howToChangeChannelTitle => 'Wi-Fi kanalımı nasıl değiştiririm?';

  @override
  String get guideConnectedTo => 'Bağlı olduğun ağ';

  @override
  String get guideRouterVendor => 'Yönlendirici markası';

  @override
  String get guideRouterUnknown => 'Tanınmadı — genel kılavuz gösteriliyor';

  @override
  String get guideStep1 => 'Adım 1 · Yönetim panelini aç';

  @override
  String get guideStep1Body =>
      'Aşağıdaki AÇ butonuna dokun — varsayılan tarayıcın yönlendiricinin yönetim sayfasında açılır. (Tercih edersen adresi kopyalayıp tarayıcıya elle yapıştırabilirsin.) Adresin çalışması için bu Wi-Fi\'a bağlı olmalısın; sadece mobil veriyle erişemezsin.';

  @override
  String get guideOpenInBrowser => 'Aç';

  @override
  String get guideOpenFailedMessage =>
      'Tarayıcı otomatik açılamadı — adresi kopyalayıp elle yapıştırabilirsin.';

  @override
  String get guideCredentialsHeader => 'Kullanıcı adı ve şifre';

  @override
  String get guideCredentialsBody =>
      'Yönetim sayfası giriş istediğinde:\n\n1. Yönlendiricinin altına veya arkasına bak — orada genellikle Wi-Fi şifresinin yanında YÖNETİM giriş bilgileri de yazar. Yönetim girişi \"Yönetim şifresi\", \"Web şifresi\", \"Modem şifresi\", \"Admin password\" veya \"Web password\" olarak etiketlenir. Bu, Wi-Fi şifresiyle AYNI DEĞİLDİR.\n\n2. Etiket yoksa şu fabrika varsayılanlarını dene:\n   • admin / admin\n   • admin / password\n   • admin / 1234\n   • root / admin\n   • Kullanıcı adı boş / şifre admin\n\n3. Yönlendiriciyi internet sağlayıcın kurduysa (Türk Telekom, TurkNet, Vodafone, Superonline, vb.) yönetim şifresi genellikle cihazın seri numarasının son 6-8 karakteridir; bu da etikette yazar. Birçok sağlayıcı her cihaza özel rastgele şifre basar.\n\n4. Hiçbiri olmuyorsa: birisi daha önce şifreyi değiştirmiş demektir. Yönlendiricinin arkasındaki RESET deliğine 10-15 saniye basılı tutarak fabrika ayarlarına dönebilirsin — ancak bu Wi-Fi adını ve şifresini de sıfırlar; tekrar baştan kurman gerekir.\n\n5. Bazı yeni yönlendiriciler web yönetim panelini bir telefon uygulamasıyla değiştirir (örn. TP-Link Tether, ASUS Router, Mi WiFi, Huawei AI Life). Web sayfası seni uygulamayı yüklemeye yönlendiriyorsa uygulamayı kurup oradan devam et.';

  @override
  String get guideCopyAddress => 'Kopyala';

  @override
  String get guideAddressCopied => 'Adres kopyalandı — tarayıcında aç';

  @override
  String get guideStep2 => 'Adım 2 · Wi-Fi / Kablosuz menüsünü bul';

  @override
  String get guideStep2Body =>
      'Giriş yaptıktan sonra Wi-Fi, Kablosuz, Wireless veya Ağ Ayarları adlı menüyü ara. Markalara göre isim değişebilir — aşağıda senin yönlendiricinin markasına göre yol verilmiştir:';

  @override
  String get guideStep3 => 'Adım 3 · Kanalı ayarla ve uygula';

  @override
  String get guideStep3Body =>
      'Kanal seçeneğini bul (Channel, Kanal veya Wireless Channel olarak yazabilir). Otomatik (Auto) olan değeri önceki ekranda önerilen kanal numarasına çevir. Yönlendiricin 2,4 GHz ile 5 GHz için ayrı seçenek gösteriyorsa her bandın kendi önerilen kanalını ayarla. Kaydet/Uygula\'ya bas. Yönlendirici Wi-Fi yayınını kısa bir an yeniden başlatacak.';

  @override
  String get guideMenuPathLabel => 'Menü yolu';

  @override
  String get guideGenericMenuPath =>
      'Wireless / Kablosuz → Temel / Gelişmiş Ayarlar → Kanal';

  @override
  String get channelWidthHeader => 'Kanal genişliği — 20 / 40 / 80 / 160 MHz';

  @override
  String get channelWidthBody =>
      'Kanal genişliği bir otoyolun şerit sayısı gibidir:\n• 20 MHz = 1 şerit. Yavaş ama trafiğe karşı dayanıklı. Kalabalık 2,4 GHz için en uygunu.\n• 40 MHz = 2 şerit. İki kat veri akışı, ama yan kanallarla daha çok çakışır.\n• 80 MHz = 4 şerit. Hızlı — yalnızca 5 GHz/6 GHz\'de kullanılabilir.\n• 160 MHz = 8 şerit. En yüksek hız, ama 5 GHz bandının yarısını kaplar; ancak komşu yoksa anlamlı.\n\nGenel kural: 2,4 GHz\'de 20 MHz; 5 GHz\'de 80 MHz; varsa 6 GHz\'de 160 MHz.';

  @override
  String get guideRisksHeader => 'Kanalı değiştirmek güvenli mi?';

  @override
  String get guideRisksBody =>
      'Genellikle evet. Modem radyoyu yeniden başlatırken bağlantı kısa bir süre kesilir ve cihazlar kendiliğinden geri bağlanır; ağ adın ve şifren değişmez. 2,4 GHz\'de 1, 6 ya da 11\'i seç. 5 GHz\'de 52–144 arası radar kanallarıdır: modem radar algılarsa dakikalarca yayın yapmayabilir. Bazı kanallar ülkene veya eski cihazlarına uygun olmayabilir. Sonrasında bir şey kötüleşirse aynı menüden Otomatik (Auto) ayarına dön.';

  @override
  String get guideNoConnection =>
      'Bir Wi-Fi ağına bağlı değilsin — yönetim adresini ve markaya özel kılavuzu görmek için önce bağlan.';

  @override
  String get currentChannelLabel => 'Şimdi';

  @override
  String currentChannelBannerYouAreOn(String channel) {
    return 'Şu an $channel';
  }

  @override
  String get currentChannelBannerOptimal => 'Buradaki en sakin kanal zaten bu';

  @override
  String get spectrumOverlapTitle => 'Kim hangi kanalda?';

  @override
  String get spectrumOverlapInfoTitle => 'Ağ Çakışması';

  @override
  String get spectrumOverlapInfoBody =>
      'Her renkli şekil bir Wi-Fi ağıdır. X eksenindeki konumu merkez frekansını, genişliği kanal genişliğini (20/40/80/160 MHz), yüksekliği ise sinyal gücünü temsil eder (üst = güçlü, alt = zayıf). Şekillerin üst üste bindiği yerlerde, o ağlar aynı yayın süresini paylaşır ve birbirini yavaşlatır. Dikey bir dilim ki içinde hiç şekil olmasın (veya sadece zayıf olanlar altta kalsın) — orası sessiz bir kanaldır. Bir şekle dokunarak hangi ağ olduğunu görebilirsin.';

  @override
  String get spectrumOverlapEmptyHint => 'Bu bandda görünür ağ yok';

  @override
  String get channelDrilldownHeader => 'Bu kanaldaki ağlar';

  @override
  String get channelDrilldownEmpty => 'Burada yayın yapan ağ yok';

  @override
  String get hiddenSsidPlaceholder => '<gizli ağ>';

  @override
  String scanComparisonImproved(String delta) {
    return 'Son taramaya göre $delta puan iyileşti';
  }

  @override
  String scanComparisonWorsened(String delta) {
    return 'Son taramaya göre $delta puan kötüleşti';
  }

  @override
  String get scanComparisonStable => 'Son taramadan beri sabit';

  @override
  String get countryAllowlistHeader => 'Bölge';

  @override
  String get channelIllegalBadge => 'İzinsiz';

  @override
  String get channelIllegalTooltip =>
      'Seçilen bölgede bu kanal Wi-Fi için yasal değil.';

  @override
  String get regionUS => 'Amerika Birleşik Devletleri';

  @override
  String get regionEU => 'Avrupa / Türkiye';

  @override
  String get regionJP => 'Japonya';

  @override
  String get regionWorld => 'Dünya (en geniş)';

  @override
  String get hourlyHeatmapTitle => 'Saate göre en iyi kanal';

  @override
  String get hourlyHeatmapInsufficient =>
      'Yeterli geçmiş yok. Bu ekranı günün farklı saatlerinde aç ki desen oluşsun.';

  @override
  String get afcInfoTitle => '6 GHz güç sınıfları (AFC)';

  @override
  String get afcInfoBody =>
      '6 GHz Wi-Fi üç güç sınıfına ayrılır:\n\n• LPI (Düşük Güç İç Mekan) — Ev yönlendiricileri için varsayılan. 30 dBm EIRP\'ye kadar, yalnızca iç mekanda yasal. Konum koordinasyonu gerekmez.\n\n• Standard Power (SP) — Dış mekan + yüksek güçlü iç mekan. 36 dBm\'e kadar. AFC (Otomatik Frekans Koordinasyonu) gerektirir: yönlendirici resmi bir veritabanına GPS konumunu gönderir, hangi kanalların yerleşik kullanıcılardan (uydu uplink, sabit mikrodalga linkleri) boş olduğu söylenir.\n\n• VLP (Çok Düşük Güç) — Mobil/taşınabilir kullanım, 14 dBm\'e kadar. Koordinasyon gerekmez ama menzil çok kısa; çoğunlukla AR/VR gözlüklerinde ve dizüstülerde.\n\nÇoğu ev ağı yalnızca LPI görür; dış mekanda güçlü 6 GHz sinyali görüyorsan büyük olasılıkla SP\'dir ve AFC ile koordine edilmiştir.';

  @override
  String get advancedTopicsHeader => 'İleri konular';

  @override
  String get advancedMeshTitle => 'Mesh ve dolaşım (roaming)';

  @override
  String get advancedMeshBody =>
      'Mesh ağda (Google Nest, Eero, TP-Link Deco vb.) kanalı manuel seçmezsin — kontrolör her düğüm için bir kanal seçer ve komşular değişince yeniden dengeler. Bazı kontrolörlerde düğüm bazında kanal geçersiz kılma var; ama otomatik mod genelde en iyisidir, çünkü sistem mesh düğümleri arasındaki çakışmayı da ölçer. Yine de elle ayarlamak istersen, ana düğümün ön-uç (istemciye bakan) radyosunu önerilen kanala al; arka-uç (düğümler arası) radyo otomatik kalsın.';

  @override
  String get advancedBandSteeringTitle => 'Band steering & tek SSID vs ikisi';

  @override
  String get advancedBandSteeringBody =>
      'Modern yönlendiriciler band-steering sunar: tek SSID hem 2,4 hem 5 GHz için, yönlendirici uygun cihazları 5 GHz\'e iter. Artıları: basit, cihazlar otomatik geçiş yapar. Eksileri: bazı IoT cihazlar (akıllı priz, kamera) sadece 2,4 GHz görür; yönlendirici steering sırasında o bandı gizlerse bağlantı kuramaz. Geçici çözüm: SSID\'leri ayır (örn. \"EvWiFi\" 5 GHz\'de, \"EvWiFi-IoT\" 2,4 GHz\'de), kurulumdan sonra istersen birleştir.';

  @override
  String get advancedWmmTitle => 'WMM / QoS';

  @override
  String get advancedWmmBody =>
      'WMM (Wi-Fi Multimedia) trafiği 4 sınıfa ayırır: ses, video, normal, arka plan. Wi-Fi 4+ sertifikası için zorunludur ve daima açık kalmalı. Kapatırsan hızın 802.11g seviyesine (~54 Mbps) düşer. Kanal seçimi WMM\'i etkilemez ama temiz bir kanal 4 sınıfı da aynı anda iyileştirir.';

  @override
  String get dfsCacWarning =>
      '⚠ DFS kanalı: yönlendiricin bu kanala geçtiğinde 60 saniye sessizce dinleme yapması gerekir (Kanal Uygunluk Kontrolü — CAC). O sürede Wi-Fi yayını kesilir.';

  @override
  String get densityTrendStable => 'Yoğunluk sabit';

  @override
  String densityTrendVolatile(String delta) {
    return 'Değişken bölge · son 1 saatte yoğunluk $delta ağ kadar dalgalandı';
  }

  @override
  String get routerGroupsHeader => 'Yakındaki Router\'lar (çift band)';

  @override
  String get routerGroupsInfoBody =>
      'Aynı router\'ın aynı SSID\'i birden fazla bandda yayınladığı (ör. 2,4 GHz CH 6 ve 5 GHz CH 36) durumlarda iki radyoyu yan yana karşılaştırabilmen için burada gruplayıp listeleriz. Bir band chip\'ine dokunarak o sekmeye geç.';

  @override
  String crossBandSiblingHint(String band, String channel, String rating) {
    return 'Aynı router $band CH $channel\'de · $rating/10';
  }

  @override
  String get connectedChannelGuideLabel => 'Sen';

  @override
  String get unstableChannelTooltip =>
      'Bu kanalın puanı son oturumlarda 1.5 puandan fazla dalgalandı';

  @override
  String get historyHeatmapInfoTitle => 'Isı haritası nedir?';

  @override
  String get historyHeatmapInfoBody =>
      'Her satır bir kanal, her sütun ise bir tarama yaptığın andır. Hücre rengi o anda kanalın aldığı puanı gösterir: kırmızı (kötü) → sarı (orta) → yeşil (mükemmel). Boş hücreler, o taramada kanalın görünmediği anlamına gelir. Tamamen yeşil satırları kolla — bunlar zamanla temiz kalan kanallardır.';

  @override
  String get clearChannelHistoryTitle => 'Kanal geçmişini temizle';

  @override
  String get clearChannelHistoryConfirmBody =>
      'Tüm kanal puanı kayıtları silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get deleteAllLabel => 'Tümünü Sil';

  @override
  String get dualBandSiblingLabel => 'Aynı router';

  @override
  String dualBandSiblingBanner(String band, String channel) {
    return 'Modeminin $band yayını: $channel';
  }

  @override
  String get speedDoctorTagline => 'İnternet neden yavaş?';

  @override
  String get evilTwinDetailTitle => 'Evil Twin detayı';

  @override
  String get pingStabilizerTitle => 'Hızlı DNS ve ping izleme';

  @override
  String get pingStabilizerToggleHint => 'Kapalı';

  @override
  String get pingStabilizerDrawerLabel => 'Hızlı DNS ve ping';

  @override
  String get onboardingLocationEnable => 'Konum iznini etkinleştir';

  @override
  String get onboardingLocationGranted => 'Konum izni verildi';

  @override
  String get onboardingAcceptAllHint =>
      'Devam etmek için lütfen yukarıdaki tüm şartları onayla';

  @override
  String get onboardingDoneBody =>
      'Torcav kendi ağına bakar, üzerinde hiçbir şeyi değiştirmez. Sonuçların bu telefonda kalır: hesap yok, bulut yok, analitik yok. Başlattığın testler yalnız gizlilik politikasında adı geçen servislere bağlanır (örneğin hız testi sunucusu).';

  @override
  String get onboardingAcceptPrefix => 'Okudum ve kabul ediyorum: ';

  @override
  String get onboardingTosLink => 'Kullanım koşulları';

  @override
  String get onboardingAcceptAnd => ' ve ';

  @override
  String get onboardingPrivacyLink => 'Gizlilik politikası';

  @override
  String get onboardingConfirmPermission =>
      'Analiz edeceğim ağları tarama yetkim olduğunu onaylıyorum.';

  @override
  String get onboardingConfirmAge =>
      '13 yaşında veya daha büyük olduğumu onaylıyorum.';

  @override
  String get appTitle => 'Torcav';

  @override
  String get resetToInferred => 'Kendiliğinden seçilene dön';

  @override
  String get securityAlertsTitle => 'Güvenlik uyarıları';

  @override
  String get markAllRead => 'Tümünü okundu yap';

  @override
  String get clearAll => 'Tümünü temizle';

  @override
  String get allSystemsClear => 'Yeni uyarı yok';

  @override
  String get heuristicDetectionNote =>
      'Sezgisel tespit — doğrulanmış bir saldırı değildir. Kalabalık ortamlarda yanlış pozitif görülebilir.';

  @override
  String get markAsRead => 'Okundu yap';

  @override
  String get eventTypeRogueAp => 'Sahte AP';

  @override
  String get eventTypeEvilTwin => 'Evil Twin';

  @override
  String get eventTypeDeauthAttack => 'Deauth saldırısı';

  @override
  String get eventTypeEncryptionWeakened => 'Şifreleme zayıfladı';

  @override
  String get eventTypeDeauthBurst => 'Deauth Patlaması';

  @override
  String get eventTypeCaptivePortal => 'Captive portal';

  @override
  String get eventTypeUnsupported => 'Desteklenmiyor';

  @override
  String get eventTypeArpSpoofing => 'ARP spoofing';

  @override
  String get eventTypeDnsHijacking => 'DNS hijacking';

  @override
  String deepScanSuppressed(String context) {
    return 'Derin tarama bastırıldı — $context bir ağa bağlısın. Geçersiz kılmak için Ayarlar\'dan güvenlik korumasını kapat.';
  }

  @override
  String get securityAssessmentFailed => 'Güvenlik değerlendirmesi başarısız';

  @override
  String get retryAnalytics => 'Analizi yeniden dene';

  @override
  String get publicContextLabel => 'herkese açık';

  @override
  String get guestContextLabel => 'misafir';

  @override
  String get clearScanHistoryTitle => 'Tarama geçmişini temizle';

  @override
  String get clearScanHistoryBody =>
      'Tüm LAN tarama kayıtları silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get cancelLabel => 'İptal';

  @override
  String get networkAuditConsentTitle => 'Ağındaki cihazları bul';

  @override
  String get networkAuditConsentDesc =>
      'Torcav, hangi cihazların cevap verdiğini görmek için yerel ağındaki adreslere kısaca dokunur. Bazı modemler ya da güvenlik araçları bu trafiği fark edebilir.';

  @override
  String get consentScanNodes => 'Wi-Fi\'ında cevap veren cihazları listeler';

  @override
  String get consentFingerprint =>
      'Her cihazın türünü kendisi hakkında paylaştıklarından tahmin eder';

  @override
  String get consentIdentifyVulns =>
      'Açık olmaması gereken servisleri olan cihazları gösterir';

  @override
  String get consentConfirmAuth =>
      'Yalnız senin olan ya da kontrol etme iznin olan ağları tara';

  @override
  String get iUnderstand => 'Anladım';

  @override
  String get iosLanDiscoveryLimited =>
      'iOS: LAN keşfi sınırlıdır. mDNS taraması ve ARP tablosu erişimi işletim sistemi tarafından kısıtlanabilir.';

  @override
  String get androidLanVendorLimited =>
      'Android LAN MAC erişimini sınırlar. Üretici adı genelde yalnızca router/gateway için görünebilir; diğer cihazlar mümkün olduğunda IP, hostname ve servis bilgileriyle tanımlanır.';

  @override
  String get vendorUnavailableAndroid =>
      'Üretici bilgisi yok: Android bu cihazın LAN MAC adresini uygulamalara açmıyor.';

  @override
  String speedDoctorDataCostKnown(int megabytes) {
    return 'Yaklaşık $megabytes MB veri kullanır.';
  }

  @override
  String speedDoctorDataCostUnknown(int megabytes) {
    return 'Veri kullanır: 100 Mbps\'lik bir hatta yaklaşık $megabytes MB.';
  }

  @override
  String get evidenceLabel => 'Kanıtlar';

  @override
  String get runAgain => 'Tekrar çalıştır';

  @override
  String get aboutSpeedDoctorTitle => 'Bu ölçüm hakkında';

  @override
  String get sdAboutWhatTitle => 'Nedir?';

  @override
  String get sdAboutWhatBody =>
      'Ayrı ekranlardaki rakamları karşılaştırmana gerek kalmadan, sizinle internet arasındaki olası darboğazı bulan tek dokunuşluk bir teşhistir.';

  @override
  String get sdAboutHowTitle => 'Nasıl çalışır?';

  @override
  String get sdAboutHowBody =>
      'Beş kısa sorgu uçtan uca çalıştırılır ve sonuçlar yayınlanmış eşik değerlerle karşılaştırılır:';

  @override
  String get sdAboutHowBullet1 =>
      'Sinyal — bağlı erişim noktasından RSSI değerini okur.';

  @override
  String get sdAboutHowBullet2 =>
      'Kanal — kanalını komşu erişim noktalarına göre puanlar.';

  @override
  String get sdAboutHowBullet3 =>
      'Hız — Cloudflare\'a karşı gerçek bir indirme/yükleme testi yapar.';

  @override
  String get sdAboutHowBullet4 =>
      'Bufferbloat — yük altında gecikmeyi ölçer (Waveform A–F).';

  @override
  String get sdAboutHowBullet5 =>
      'DNS — genel çözücüleri mevcut olanla karşılaştırır.';

  @override
  String get sdAboutCategoriesTitle => 'Kategoriler ne anlama geliyor?';

  @override
  String get sdAboutCategoriesBullet1 =>
      'Zayıf Sinyal — Wi-Fi bağlantısı mesafe/duvarlar nedeniyle daha yavaş modlara zorlanıyor.';

  @override
  String get sdAboutCategoriesBullet2 =>
      'Kalabalık Kanal — aynı kanaldaki komşu ağlar bant genişliğini tüketiyor.';

  @override
  String get sdAboutCategoriesBullet3 =>
      'Bufferbloat — bağlantı tam yüklendiğinde gecikme artar; aramalar ve oyunlar etkilenir.';

  @override
  String get sdAboutCategoriesBullet4 =>
      'Yavaş İSS — Wi-Fi iyi ancak paketin / üst yapın sınırda.';

  @override
  String get sdAboutCategoriesBullet5 =>
      'Yavaş DNS — isim sorgulamaları çok uzun sürdüğü için sayfa yüklemeleri yavaş hissettiriyor.';

  @override
  String get sdAboutEstimateTitle => 'Hızlanma tahmini hakkında';

  @override
  String get sdAboutEstimateBody =>
      'Her bulgu muhafazakar bir öngörülen kazanç gösterir — düzeltmeyi uyguladıktan sonra gerçekçi olarak bekleyebileceğin kazanç. Bu bir garanti değil, alt sınırdır ve test koşullarına bağlıdır.';

  @override
  String get diagnosisFailed => 'Teşhis başarısız oldu';

  @override
  String get settingsIncludeHiddenDesc =>
      'Gizli SSID\'leri aktif olarak sorgular. Varsayılan olarak kapalıdır — yalnızca sahibi olduğun ağlarda etkinleştir.';

  @override
  String get autoScanLabel => 'Otomatik tarama';

  @override
  String autoScanDesc(int seconds) {
    return 'Taramayı her $seconds saniyede bir otomatik olarak tekrarla';
  }

  @override
  String get deepScanLabel => 'Derin tarama';

  @override
  String get deepScanDesc =>
      'Banner yakalama + zafiyet analizi. Sadece test etme yetkin olan ağlarda etkinleştir.';

  @override
  String get restrictDeepScanPublicLabel =>
      'Halka açık Wi-Fi\'da derin taramayı kısıtla';

  @override
  String get restrictDeepScanPublicDesc =>
      'Halka açık veya misafir ağlara bağlıyken aktif sorgulamayı durdurur. Önerilir — sahibi olmadığın ağlarda yapılan aktif taramalar temel yasal risk oluşturur.';

  @override
  String get backgroundMonitoringLabel => 'Uygulama kapalıyken izle';

  @override
  String get backgroundMonitoringDesc =>
      'Yaklaşık 30 dakikada bir bakar, internet kesilirse bildirim gönderir. Android pil için geciktirebilir.';

  @override
  String get portScanTimeoutLabel => 'Port tarama zaman aşımı';

  @override
  String get privacyAndDataLabel => 'Verilerin';

  @override
  String get dataRetentionLabel => 'Geçmişi sakla';

  @override
  String get replayOnboardingLabel => 'Tanıtımı yeniden göster';

  @override
  String get wipeAllDataLabel => 'Bütün verilerimi sil';

  @override
  String get legalDisclaimerBody =>
      'Bu uygulama ağ gözlemi ve yetkili LAN keşfi gerçekleştirir. Aktif sorgulama yalnızca servis tanımlama ve güvenlik değerlendirmesi ile sınırlıdır. Brute-force kimlik doğrulama, paket enjeksiyonu, ARP zehirlemesi veya kimlik bilgisi toplama işlemleri yapılmaz.\n\nBu uygulamanın sahibi olmadığınız veya test etme yetkiniz olmayan ağlarda kullanılması yürürlükteki yasaları (TCK 243/244, AB Direktifi 2013/40, CFAA) ihlal edebilir. Yasal kullanımın sağlanmasından tamamen kullanıcı sorumludur.';

  @override
  String get enableDeepScanTitle => 'Derin tarama açılsın mı?';

  @override
  String get enableDeepScanBody =>
      'Derin tarama, banner yakalama ve servis zafiyet analizi gerçekleştirir. Bu mod sadece sahibi olduğun veya açıkça yetkilendirildiğin ağlarda kullanılmalıdır.\n\nYetkisiz ağlarda devam etmek yürürlükteki yasaları ihlal edebilir.';

  @override
  String get wifiScanPermissionTitle => 'Wi-Fi tarama izni';

  @override
  String get wifiScanPermissionDesc =>
      'Yakındaki Wi-Fi ağlarını keşfetmek ve sinyal gücünü analiz etmek için Torcav\'ın Konum iznine ihtiyacı var. Bu, Wi-Fi taraması için bir Android sistem gereksinimidir.';

  @override
  String get consentScanSsids => 'Yakındaki Wi-Fi SSID\'lerini tara';

  @override
  String get consentAnalyzeSignal => 'Sinyal kalitesini ve paraziti analiz et';

  @override
  String get consentNoTracking => 'Torcav konumunu asla izlemez veya paylaşmaz';

  @override
  String get continueLabel => 'Devam';

  @override
  String get clearWifiHistoryBody =>
      'Kayıtlı tüm Wi-Fi tarama oturumları silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get cachedResultsWarning =>
      'Bu liste biraz eski. Android sık taramaya izin vermiyor; 30 saniye sonra yenile.';

  @override
  String get enableDeepScanBodyWifi =>
      'Derin Tarama, banner yakalama ve zafiyet analizi gerçekleştirir. Sadece tarama yetkin olan ağlarda kullan. Yetkisiz kullanım TCK 243/244 ve benzeri yasaları ihlal edebilir.';

  @override
  String get iAmAuthorized => 'Yetkiliyim';

  @override
  String get iosWifiScanLimited =>
      'iOS: Wi-Fi tarama sonuçları Apple API\'leri ile sınırlıdır. Aktif tarama tetikleme ve bazı ağ ayrıntıları kullanılamaz.';

  @override
  String get allCategoriesLabel => 'Tüm kategoriler (tek paket)';

  @override
  String get autoLabel => 'Otomatik';

  @override
  String get dismissLabel => 'Kapat';

  @override
  String get applyLabel => 'Uygula';

  @override
  String get openSettingsLabel => 'Ayarları aç';

  @override
  String get privacyPolicyTitle => 'Gizlilik politikası';

  @override
  String get encryptionAndConfigTitle => 'Şifreleme ve yapılandırma';

  @override
  String get environmentScanTitle => 'Ortam taraması';

  @override
  String get dnsTestFailedTitle => 'DNS testi başarısız';

  @override
  String get dnsTestFailedDesc =>
      'DNS test sunucularına ulaşılamadı. Bağlantını kontrol et.';

  @override
  String get dnsHijackingDetectedTitle => 'DNS ele geçirme tespit edildi';

  @override
  String get dnsHijackingDetectedDesc =>
      'DNS yanıtları beklenmedik bir sunucuya yönlendiriliyor. Bu durum aradaki adam (man-in-the-middle) saldırısına veya servis sağlayıcı müdahalesine işaret edebilir.';

  @override
  String get dnsConfigWarningTitle => 'DNS yapılandırma uyarısı';

  @override
  String get dnsConfigWarningDesc =>
      'DNS yapılandırmasında gizliliği veya güvenliği etkileyebilecek potansiyel sorunlar var.';

  @override
  String get noIssuesDetected => 'Sorun tespit edilmedi';

  @override
  String get retryInternetConnection => 'İnternete bağlandığında tekrar dene.';

  @override
  String get dnsHijackingRecommendation =>
      'Derhal bir VPN kullanmaya başla. DNS sorgularına müdahale ediliyor.';

  @override
  String get dnsConfigRecommendation =>
      'DNS ayarlarını gözden geçir ve gizlilik odaklı bir DNS sağlayıcısına geçmeyi düşün.';

  @override
  String openNetworksNearbyTitle(int count) {
    return 'Yakında $count açık ağ var';
  }

  @override
  String openNetworksNearbyDesc(int count) {
    return 'Menzilde $count şifrelenmemiş ağ tespit edildi. Açık ağlar kolayca dinlenebilir.';
  }

  @override
  String wpsEnabledNearbyTitle(int count) {
    return 'Yakında WPS\'i açık $count ağ var';
  }

  @override
  String wpsEnabledNearbyDesc(int count) {
    return 'Yakındaki $count ağda WPS açık. Modem PIN yöntemine izin veriyorsa PIN tahmin edilip parola aşılabilir.';
  }

  @override
  String get wpsRecommendation =>
      'Yönlendiricinde WPSi devre dışı bırak. Eğer bunlar senin ağın değilse, yakındaki erişim noktalarının daha az güvenli olabileceğini unutma.';

  @override
  String get renderingErrorTitle => 'Görselleştirme hatası';

  @override
  String get renderingErrorBody =>
      'Bu ekran çizilirken bir sorun oluştu. Lütfen uygulamayı yeniden başlat.';

  @override
  String get dbHealedNotice =>
      'Bir depolama sorununu gidermek için bazı verilerin sıfırlandı. Güvendiğin ağları yeniden ayarlaman gerekebilir.';

  @override
  String get pingStabilizerConsentTitle => 'Hızlı DNS\'i aç';

  @override
  String get pingStabilizerConsentDesc =>
      'Telefonunda yerel bir VPN bağlantısı kurulur. Sistemin DNS sorguları bu bağlantı üzerinden seçtiğin DNS sunucusuna gider; Torcav da gecikmeyi küçük DNS sorgularıyla ölçer. Oyun ya da görüşme trafiğini hızlandırmaz veya öne almaz.';

  @override
  String get pingStabilizerConsentRouting =>
      'DNS sorguların seçtiğin sunucuya (ör. Cloudflare 1.1.1.1) gider; o sunucu hangi adları sorduğunu ve IP adresini görür. Torcav\'ın kendi sunucusu yoktur, hiçbir şey kaydedilmez.';

  @override
  String get pingStabilizerConsentDns =>
      'Tünele yalnızca DNS sorguları girer; web, oyun ve görüşme trafiği tünele girmez ve normal yolundan gider.';

  @override
  String get pingStabilizerConsentControl =>
      'Tüneli istediğin an bu ekrandan veya bildirimden durdurabilirsin.';

  @override
  String get pingStabilizerConsentAction => 'Başlat';

  @override
  String get appTitleLong => 'Torcav Wi-Fi analizörü';

  @override
  String get tosTitle => 'Kullanım koşulları';

  @override
  String get tosAcceptanceTitle => '1. kabul';

  @override
  String get tosAcceptanceBody =>
      'Torcav\'a erişerek veya onu kullanarak bu Koşullara bağlı olmayı kabul edersiniz. Kabul etmiyorsanız Uygulamayı kullanmayı derhal bırakmalısınız.';

  @override
  String get tosAuthorizedTestingTitle => '2. yalnızca yetkili test';

  @override
  String get tosAuthorizedTestingBody =>
      'Uygulamayı yalnızca sahibi olduğunuz veya test etmek için açık, yazılı yetki aldığınız ağları ve cihazları analiz etmek için kullanacağınızı beyan ve taahhüt edersiniz. Ağlara yetkisiz erişim kesinlikle yasaktır ve bulunduğunuz ülkede yasa dışı olabilir.';

  @override
  String get tosDisclaimerTitle => '3. garanti reddi';

  @override
  String get tosDisclaimerBody =>
      'Uygulama \"olduğu gibi\" ve \"mevcut haliyle\" sunulur. Uygulamanın tüm güvenlik zafiyetlerini tespit edeceğini veya sonuçlarının %100 doğru olduğunu garanti etmiyoruz. Kullanım riski size aittir.';

  @override
  String get tosLiabilityTitle => '4. sorumluluğun sınırlandırılması';

  @override
  String get tosLiabilityBody =>
      'Geliştiriciler, Uygulamanın kullanımından veya kullanılamamasından doğan hiçbir zarardan (veri veya kâr kaybı ya da iş kesintisi dahil ancak bunlarla sınırlı olmamak üzere) hiçbir durumda sorumlu tutulamaz.';

  @override
  String get tosModificationsTitle => '5. değişiklikler';

  @override
  String get tosModificationsBody =>
      'Bu koşulları herhangi bir zamanda değiştirme hakkımız saklıdır. Değişikliklerden sonra Uygulamayı kullanmaya devam etmeniz yeni koşulları kabul ettiğiniz anlamına gelir.';

  @override
  String get tosLastUpdated => 'Son Güncelleme: Nisan 2026';

  @override
  String get legalNoticeTitle => 'Yasal uyarı';

  @override
  String get legalNoticeBody =>
      'Bu uygulama bir güvenlik denetim aracıdır. Bu yazılımın izinsiz ağlara erişmek veya onları izlemek için kötüye kullanılması kesinlikle yasaktır.';

  @override
  String get privacyTitle => 'Gizlilik politikası';

  @override
  String get privacyIntro =>
      'Torcav \"Varsayılan Olarak Gizlilik\" ilkesi üzerine inşa edilmiştir. Neredeyse her bayt cihazınızda kalır — hesap yok, bulut senkronizasyonu yok, analiz yok, reklam yok. Birkaç özellik genel teknik uç noktalara (Cloudflare, Google\'ın captive-portal sorgusu, genel DNS çözücüleri, Google\'ın STUN sunucuları) bağlanır — bunlar yalnızca IP\'nizi görür, asla herhangi bir Torcav dahili kimliğini görmez. Kaydedilen her kaydı tek bir dokunuşla silebilirsiniz.';

  @override
  String get privacyViewFullGithub => 'Tüm politikayı GitHub\'da görüntüle';

  @override
  String get privacyFullPolicyDesc =>
      'Aşağıdaki kart listesi bir özettir. Kanonik, KVKK + GDPR formatındaki politika github.io adresinde barındırılmaktadır.';

  @override
  String get privacyResponsibleTitle => 'Kim sorumlu';

  @override
  String get privacyIndividualDev => 'Bireysel geliştirici';

  @override
  String privacyDevBody(String email) {
    return 'Torcav, kayıtlı bir şirket değil, bireysel bir geliştirici (Halil İbrahim Avşar) tarafından işletilmektedir. Veri sorumlusuna doğrudan $email adresinden ulaşabilirsiniz.';
  }

  @override
  String get privacyDataCollectionTitle => 'Veri toplama ve kullanım';

  @override
  String get privacyWifiAnalysisTitle => 'Wi-Fi ve Ağ Analizi';

  @override
  String get privacyWifiAnalysisBody =>
      'Yakındaki SSID/BSSID/RSSI meta verileri ve güvenlik bayrakları (WPA2/WPA3/WPS/PMF) işletim sistemi tarama API\'sinden okunur. Bu veriler yerel bir SQLite veritabanında şifrelenmiş olarak saklanır. Asla sunucuya yüklenmez.';

  @override
  String get privacyLanInventoryTitle => 'LAN cihaz envanteri';

  @override
  String get privacyLanInventoryBody =>
      'Bir LAN taraması çalıştırdığınızda uygulama, aynı ağdaki cihazlar için IP/MAC/ana bilgisayar adı/üretici/açık portları toplar. Bu, üçüncü taraf cihazları içerebilir — dışa aktarmalar için anonimleştirme varsayılan olarak açıktır.';

  @override
  String get privacyLocationTitle => 'Konum izni (yalnızca Wi-Fi)';

  @override
  String get privacyLocationBody =>
      'Android, Wi-Fi taramasını etkinleştirmek için konum izni gerektirir. Torcav bunu kesinlikle bunun için kullanır — GPS koordinatlarını okumayız ve hareketi izlemeyiz. Uygulama kapalıyken konum kullanılmaz.';

  @override
  String get privacySensorsTitle => 'Sensörler ve Isı Haritası';

  @override
  String get privacySensorsBody =>
      'Sinyal haritasında evde nasıl yürüdüğünü izlemek için hareket sensörleri ve pusula kullanılır. Kamera ve GPS kullanılmaz.';

  @override
  String get privacyAiTitle => 'AI / yerel sınıflandırma';

  @override
  String get privacyAiBody =>
      'Cihaz tipi tanımlama, yerel bir ONNX modeli kullanır. Hiçbir tescilli veya satıcı verisi cihazdan ayrılmaz.';

  @override
  String get privacyExternalEndpointsTitle => 'Dış uç noktalar';

  @override
  String get privacyCloudflareTitle => 'Cloudflare hız testi';

  @override
  String get privacyCloudflareBody =>
      '“Ölç ve iyileştir” ve hız testi sayfası speed.cloudflare.com\'a karşı 10 saniye indirme + 10 saniye yükleme yapar; harcanan veri hattınızın hızıyla orantılıdır (100 Mbps\'de yaklaşık 250 MB, gigabit bir hatta bunun birkaç katı). Cloudflare IP\'nizi görür — hiçbir Torcav kimliği veya telemetrisi eklenmez.';

  @override
  String get privacyDnsProbesTitle => 'Genel DNS sorguları';

  @override
  String get privacyDnsProbesBody =>
      'DNS karşılaştırması için 1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS ve AdGuard\'a google.com sorulur (kullanıcı kimliği yok). DNS testi ayrıca şu adları çözümleyiciye sorar: google.com ve cloudflare.com, whoami.akamai.net (hangi çözücünün yanıt verdiği), bilerek hatalı imzalanmış dnssec-failed.org (DNSSEC testi) ve var olmayan rastgele bir ad (ele geçirme testi). Arka plan kontrolü 1.1.1.1\'e yalnız modemin DNS\'i yanıt vermediğinde sorar. Hızlı DNS açıkken sorguların seçtiğin sunucuya gider; gecikme cloudflare.com sorgularıyla ölçülür.';

  @override
  String get privacyCaptivePortalTitle => 'Captive portal sorgusu';

  @override
  String get privacyCaptivePortalBody =>
      'connectivitycheck.gstatic.com, captive portal\'ları tespit etmek için düz bir istek alır — Android\'in kendisinin çalıştırdığı sorgunun aynısı. Arka plan izleme açıksa uygulama, Wi-Fi\'ın internete ulaşıp ulaşmadığını görmek için bunu yaklaşık 30 dakikada bir tekrarlar.';

  @override
  String get privacyBreachCheckTitle =>
      'Parola sızıntı kontrolü (Have I Been Pwned)';

  @override
  String get privacyBreachCheckBody =>
      'Sızıntı kontrolü api.pwnedpasswords.com\'u k-anonimlik ile sorgular: parola bu cihazda SHA-1 özetine çevrilir ve özetin yalnızca ilk 5 karakteri gönderilir. Parolanın tamamı veya tam özeti telefondan asla çıkmaz; hiçbir şey kaydedilmez.';

  @override
  String get privacyNoTrackersTitle => 'Analiz yok, izleyici yok, reklam yok';

  @override
  String get privacyNoTrackersBody =>
      'v1.0\'da sıfır analiz SDK\'sı, sıfır reklam kimliği, sıfır kilitlenme raporlama hizmeti vardır. Uygulama başlangıcında merkeze bildirim yapmayız.';

  @override
  String get privacyRetentionTitle => 'Saklama ve silme';

  @override
  String get privacyConfigRetentionTitle => 'Yapılandırılabilir saklama';

  @override
  String get privacyConfigRetentionBody =>
      'Ayarlar → Gizlilik, tarama geçmişi, hız testleri (teşhis kayıtları dahil) ve güvenlik olayları için saklama pencereleri (7-365 gün) ayarlamanıza olanak tanır. Varsayılan değer 30 gündür. Eski kayıtlar otomatik olarak budanır.';

  @override
  String get privacyWipeLocalDataTitle => 'Tüm yerel verileri temizle';

  @override
  String get privacyWipeLocalDataBody =>
      'Ayarlar → Gizlilik\'te tek bir dokunuşla tüm kayıtlı verileri temizler: taramalar, cihazlar, güvenlik olayları, ısı haritası oturumları, LAN geçmişi, dışa aktarmalar. Geri alınamaz.';

  @override
  String get privacyRightsTitle => 'Haklarınız';

  @override
  String get privacyKvkkGdprTitle => 'KVKK (Türkiye) + GDPR (AB/AEA)';

  @override
  String privacyRightsBody(String email) {
    return 'Verilerinize erişim, düzeltme, silme veya taşınabilirlik talebinde bulunabilirsiniz. Silme işlemi için uygulama içi Tümünü Sil düğmesi en hızlı yoldur. Diğer talepler için $email adresine e-posta gönderin — 30 gün içinde yanıt veririz.';
  }

  @override
  String get privacyChildrenTitle => 'Çocukların gizliliği';

  @override
  String get privacyChildrenBody =>
      'Torcav 13 yaşın altındaki kullanıcılara yönelik değildir ve kullanıcının taranan ağın sorumluluğunu alacak kadar büyük olduğunu varsayar.';

  @override
  String get privacyAuthorisedUseTitle => 'Yalnızca yetkili kullanım';

  @override
  String get privacyAuthorisedUseBody =>
      'Torcav\'ı sahibi olduğunuz veya açıkça tarama yetkiniz olan ağlarda kullanın. Sahibi olmadığınız ağlarda aktif LAN keşfi ve port tarama yapmak Türk, AB ve ABD yasalarını ihlal edebilir.';

  @override
  String get privacyContactLabel => 'İletişim';

  @override
  String get privacyEffectiveDate =>
      'Yürürlük tarihi: 30.12.2026 • versiyon 1.0';

  @override
  String get hardeningTitle => 'Yönlendirici güçlendirme';

  @override
  String get hardeningMarkDone => 'Tamamlandı işaretle';

  @override
  String get hardeningOpenAdmin => 'Yönetici panelini aç';

  @override
  String get hardeningStepsTitle => 'İşlem adımları';

  @override
  String get hardeningMenuHintsTitle => 'Yaygın menü isimleri';

  @override
  String get hardeningCriticalBadge => 'Kritik';

  @override
  String get hardeningChangeAdminPasswordTitle =>
      'Yönlendirici yönetici şifresini değiştir';

  @override
  String get hardeningChangeAdminPasswordBody =>
      'Varsayılan yönetici kimlik bilgileri (admin/admin, admin/password) herkese açık olarak belgelenmiştir. Wi-Fi ağındaki herhangi biri yönetici panelini açabilir ve ayarları değiştirebilir — DNS\'i ele geçirebilir, trafiği yönlendirebilir, seni dışarıda bırakabilir.';

  @override
  String get hardeningChangeAdminPasswordStep1 =>
      'Bu sayfanın üst kısmındaki büyük YÖNETİCİ PANELİNİ AÇ düğmesine dokun. Tarayıcın yönlendirici giriş sayfasını açacaktır.';

  @override
  String get hardeningChangeAdminPasswordStep2 =>
      'Giriş yap. Değiştirmediysen kullanıcı adı olarak \"admin\" ve şifre olarak \"admin\" veya \"password\" dene.';

  @override
  String get hardeningChangeAdminPasswordStep3 =>
      '\"Administration\", \"System\", \"Maintenance\" veya \"Account\" adında bir menü bul.';

  @override
  String get hardeningChangeAdminPasswordStep4 =>
      'Bu menünün içinde \"Login password\", \"Admin password\" veya \"Change password\" ara.';

  @override
  String get hardeningChangeAdminPasswordStep5 =>
      'YENİ bir şifre seç — en az 12 karakter, büyük harf, küçük harf, rakam ve sembol karıştır.';

  @override
  String get hardeningChangeAdminPasswordStep6 =>
      'Kaydet / Uygula. Yönlendirici yaklaşık 30 saniyeliğine yeniden başlayabilir.';

  @override
  String get hardeningChangeAdminPasswordStep7 =>
      'Yeni şifreyi güvenli bir yere not et.';

  @override
  String get hardeningChangeAdminPasswordStep8 =>
      'Kaydedildikten sonra, buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningUseWpa3OrWpa2AesTitle =>
      'WPA3 kullan, WPA2-AES\'e geri dön';

  @override
  String get hardeningUseWpa3OrWpa2AesBody =>
      'WPA3 modern Wi-Fi şifreleme standardıdır. WPA/TKIP ve WEP dakikalar içinde kırılabilir.';

  @override
  String get hardeningDisableWpsTitle => 'WPS\'i devre dışı bırak';

  @override
  String get hardeningDisableWpsBody =>
      'WPS\'in PIN yöntemi açıksa bir saldırgan PIN\'i deneyerek parolana ulaşabilir. Kapat.';

  @override
  String get hardeningEnablePmfTitle => 'PMF / 802.11w\'yi etkinleştir';

  @override
  String get hardeningEnablePmfBody =>
      'Korumalı Yönetim Çerçeveleri (PMF), saldırganların cihazlarını çevrimdışı bırakmasını engeller.';

  @override
  String get hardeningEnableGuestNetworkTitle => 'Bir misafir ağı etkinleştir';

  @override
  String get hardeningEnableGuestNetworkBody =>
      'Ziyaretçiler ve IoT cihazları için ikinci bir SSID, özel ağını güvende tutar.';

  @override
  String get hardeningDisableRemoteAdminTitle =>
      'Uzaktan / WAN tarafı yönetimi devre dışı bırak';

  @override
  String get hardeningDisableRemoteAdminBody =>
      'Yönetici paneline internetten ulaşılabiliyorsa, herkes varsayılan şifreleri deneyebilir.';

  @override
  String get hardeningUpdateFirmwareTitle =>
      'Aygıt yazılımını (Firmware) güncelle';

  @override
  String get hardeningUpdateFirmwareBody =>
      'Çoğu ev yönlendiricisinin, üreticilerin sessizce yamaladığı bilinen güvenlik açıkları vardır.';

  @override
  String get hardeningStrongPassphraseTitle =>
      'Güçlü bir Wi-Fi parolası kullan';

  @override
  String get hardeningStrongPassphraseBody =>
      '12+ karakter, büyük/küçük harf karışık, başka bir servisten asla tekrar kullanılmamış.';

  @override
  String gatewayCopyError(String ip) {
    return 'Tarayıcı otomatik olarak açılamadı. Ağ geçidi IP\'si $ip kopyalandı — tarayıcının adres çubuğuna yapıştır.';
  }

  @override
  String gatewayCopied(String ip) {
    return 'Ağ geçidi IP\'si $ip panoya kopyalandı.';
  }

  @override
  String get hardeningConnectWifiHint =>
      'İlerlemeyi yönlendirici bazında takip etmek için ev Wi-Fi ağına bağlan. Kontrol listesi bağlantı olmadan da çalışır.';

  @override
  String get progressLabel => 'İlerleme';

  @override
  String get tapToCopy => 'kopyalamak için dokun';

  @override
  String get hardeningOpenAdminDesc =>
      'Tarayıcıda yönlendirici giriş sayfanı aç';

  @override
  String get hardeningConnectWifiRequired => 'Önce Wi-Fi\'ye bağlan';

  @override
  String get hardeningGatewayHintDisconnected =>
      'Bağlandıktan sonra ağ geçidi IP\'si yukarıda görünür ve düğme tarayıcını başlatır.';

  @override
  String get hardeningGatewayHintConnected =>
      'Açılmıyor mu? Kopyalamak için yukarıdaki ağ geçidi IP\'sine dokun, ardından tarayıcının adres çubuğuna (Chrome, Firefox vb.) yapıştır.';

  @override
  String get whyThisMattersLabel => 'Bu neden önemli';

  @override
  String get markAsTodoLabel => 'Yapılacak olarak işaretle';

  @override
  String get vpnRecommendation =>
      'Bilinmeyen veya güvenilmeyen ağlara bağlanırken güvenilir bir VPN kullan.';

  @override
  String get exportLocalDataTitle => 'Telefondaki bütün kayıtlar';

  @override
  String get exportLocalDataDesc =>
      'Bu cihazdaki verilerin, senin elinde. Bir kategori seç; JSON olarak paylaş veya kaydet.';

  @override
  String get exportCategoryLabel => 'Kategori';

  @override
  String get exportFormatLabel => 'Biçim';

  @override
  String get jsonExportLabel => 'JSON — eksiksiz, makine tarafından okunabilir';

  @override
  String get csvExportLabel => 'CSV — Excel/Sheets ile açılır';

  @override
  String get csvSingleCategoryOnlyLabel => 'CSV — yalnızca tek kategori';

  @override
  String get htmlExportLabel => 'HTML — tarayıcıda görüntülenebilir';

  @override
  String get anonymizeIdentifiersLabel => 'Tanımlayıcıları anonimleştir';

  @override
  String get anonymizeIdentifiersDesc =>
      'BSSID/MAC\'in son 3 oktetini maskele, SSID ve hostname\'i gizle.';

  @override
  String get noIdentifiersToMaskDesc =>
      'Bu kategoride maskelenecek tanımlayıcı yok.';

  @override
  String get exportingLabel => 'Dışa aktarılıyor…';

  @override
  String exportAsLabel(String format) {
    return '$format OLARAK AKTAR';
  }

  @override
  String get exportPrivacyNote =>
      'Sen paylaşana kadar cihazında kalır. Hiçbir sunucuya gönderilmez.';

  @override
  String get categoryWifiScanHistory => 'Wi-Fi tarama geçmişi';

  @override
  String get categorySpeedTestResults => 'Hız testi sonuçları';

  @override
  String get categorySecurityEvents => 'Güvenlik olayları';

  @override
  String get categoryKnownAndTrustedNetworks => 'Bilinen + güvenilen ağlar';

  @override
  String get categoryChannelRatingsHistory => 'Kanal puanı geçmişi';

  @override
  String get categoryHeatmapSessions => 'Isı haritası oturumları';

  @override
  String get categoryLanScanLatest => 'LAN taraması (en son)';

  @override
  String get categoryDeviceLabelOverrides => 'Cihaz etiketi değişiklikleri';

  @override
  String get categoryPinnedNetworks => 'Sabitlenmiş ağlar';

  @override
  String get categoryScoreHistory => 'Güvenlik puanı geçmişi';

  @override
  String get categoryNetworkContextOverrides => 'Ağ bağlamı değişiklikleri';

  @override
  String get categoryRouterHardeningProgress =>
      'Router sıkılaştırma ilerlemesi';

  @override
  String get macRandomizedLabel => 'MAC rastgeleleştirilmiş';

  @override
  String get notificationsBlockedTitle => 'Bildirimler engelli';

  @override
  String get notificationsBlockedDesc =>
      'Canlı ping göstergesi bildirim panelinde yaşar. Bildirimler olmadan oyun sırasında ping\'i göremezsin. MIUI/Xiaomi\'de ayrıca \"Kilit ekranında göster\" ve \"Kayan bildirimler\"i etkinleştir.';

  @override
  String get liveLatencyLabel => 'Canlı gecikme';

  @override
  String get latencyStatLabel => 'Gecikme';

  @override
  String get jitterStatLabel => 'Jitter';

  @override
  String get lossStatLabel => 'Kayıp';

  @override
  String baselineLatencyLabel(String ms) {
    return 'Taban (tünel öncesi): $ms ms';
  }

  @override
  String jitterThresholdLabel(String ms) {
    return 'Jitter alarm eşiği: $ms ms';
  }

  @override
  String get dnsLabel => 'DNS';

  @override
  String get notNowLabel => 'Şimdi değil';

  @override
  String get newNetworkLabel => '+ Yeni';

  @override
  String get goneNetworkLabel => 'Kayıp';

  @override
  String get hiddenNetworkLabel => '[Gizli]';

  @override
  String get randomizedMacDetectedLabel => 'Rastgele MAC tespit edildi';

  @override
  String get howPingStabilizerWorksTitle => 'Hızlı DNS nasıl çalışır';

  @override
  String get stabilizerExplainerSubtitle =>
      'Cihaz üstünde çalışır; yalnızca DNS\'i değiştirir ve bağlantını izler.';

  @override
  String get whatItDoesTitle => 'Ne Yapar';

  @override
  String get whatItDoesBullet1 =>
      'Telefonunda yerel bir VPN bağlantısı kurar. Bu bağlantıya yalnızca sistemin DNS sorguları girer; diğer trafik girmez ve hiçbir trafik Torcav\'ın bir sunucusundan geçmez.';

  @override
  String get whatItDoesBullet2 =>
      'DNS sorgularını seçtiğin sunucuya gönderir. Otomatik seçim açıkken (varsayılan) sunucuları düzenli ölçer ve belirgin biçimde daha hızlısı çıkarsa ona geçer.';

  @override
  String get whatItDoesBullet3 =>
      'Gecikmeyi, jitter\'ı ve paket kaybını izler; bir sorun birkaç saniyeden uzun sürerse seni uyarır ve ne yapabileceğini söyler. Sorun geçince uyarı kendiliğinden kalkar.';

  @override
  String get whatItDoesBullet4 =>
      'Jitter, ardışık ölçümler arasındaki gecikme değişiminin yumuşatılmış ortalamasıdır (görüşme uygulamalarının kullandığı RFC 3550 yöntemi). Ölçüm, seçili DNS sunucusuna gönderilen küçük sorgularla yapılır; bir oyun sunucusuna olan gecikmen farklı olabilir.';

  @override
  String get whatItDoesNotTitle => 'Ne Yapmaz';

  @override
  String get whatItDoesNotBullet1 =>
      'Servis sağlayıcının (İSS) oyun sunucusuna olan fiziksel yolunu kısaltamaz — hiçbir uygulama bunu yapamaz.';

  @override
  String get whatItDoesNotBullet2 =>
      'ExitLag veya WTFast gibi ücretli VPN/relay servislerinin yerini tutmaz (onlar kendi sunucuları üzerinden yönlendirme yapar; bu ise yereldir).';

  @override
  String get whatItDoesNotBullet3 =>
      'Diğer uygulamaların trafiğini önceliklendirmez veya işaretlemez (QoS yok): oyun ve görüşme paketleri eskisi gibi iletilir.';

  @override
  String get risksAndThingsToKnowTitle => 'Riskler ve Bilinmesi Gerekenler';

  @override
  String get risksBullet1 =>
      'Tünel aktifken Android\'de anahtar simgesi görünür — bu normaldir ve sistem gereksinimidir.';

  @override
  String get risksBullet2 =>
      'Android aynı anda tek VPN çalıştırır. Başka bir VPN açıksa (iş VPN\'i, reklam engelleyici vb.) Torcav seni önce uyarır; yine de başlatırsan o VPN kapanır. Sonradan başka bir VPN açılırsa Hızlı DNS kapanır.';

  @override
  String get risksBullet3 =>
      'Tünel çalışırken bildirim panelinde kalıcı bir bildirim (güncel ping + Durdur butonu) kalır — bu senin oyun içi panelindir; kapatma.';

  @override
  String get risksBullet4 =>
      'Xiaomi/MIUI, OnePlus/OxygenOS ve benzeri arayüzlerde, Torcav\'ı Ayarlar → Bildirimler ve Ayarlar → Pil → Kısıtlama yok altında izin vermen gerekebilir; aksi takdirde sistem bildirimi gizleyebilir.';

  @override
  String get risksBullet5 =>
      'Otomatik geçiş, tünel açıkken sorgularını yanıtlayan sunucuyu değiştirir. Hızlı DNS durunca telefon kendi DNS ayarına döner.';

  @override
  String get risksBullet6 =>
      'Çalışırken saniyede bir küçük DNS sorgusu gönderir (saatte yaklaşık 0,6 MB); ekran kapalıyken ve görüşme yokken bu 10 saniyede bire iner. Mobil veride pili bir miktar daha hızlı tüketebilir; işin bitince kapat.';

  @override
  String bssidLabel(String bssid) {
    return 'BSSID: $bssid';
  }

  @override
  String gatewayWithIpLabel(String gateway) {
    return 'AĞ GEÇİDİ: $gateway';
  }

  @override
  String get trustedBadge => 'Güvenilir';

  @override
  String get identifiedBadge => 'Tanımlandı';

  @override
  String authEstablishedLabel(String date) {
    return 'YETKİLİ BAĞLANTI: $date';
  }

  @override
  String get revokeTrustTooltip => 'Güveni geri al';

  @override
  String get apsLabel => 'Erişim noktaları';

  @override
  String get openLabel => 'Açık';

  @override
  String get wpsLabel => 'WPS';

  @override
  String get wepLabel => 'WEP';

  @override
  String get publicWifiLabel => 'Halka açık Wi-Fi';

  @override
  String get guestNetworkLabel => 'Misafir ağı';

  @override
  String get publicWifiDesc =>
      'Açık veya güvenilmeyen ağ — trafiğin izlenebileceğini varsay.';

  @override
  String get guestNetworkDesc =>
      'Misafir segmentindesin. Varsayılan olarak güvenilmez kabul et.';

  @override
  String get tipVpnTitle => 'VPN kullan';

  @override
  String get tipVpnBody =>
      'Hassas bir şey göndermeden önce trafiği güvendiğin bir VPN\'den tünelle. Çoğu kullanıcı için işletim sisteminin yerleşik VPN\'i yeterlidir.';

  @override
  String get tipHttpsTitle => 'HTTPS\'i doğrula';

  @override
  String get tipHttpsBody =>
      'Kimlik bilgilerini yalnızca kilitli asma kilit görünen sitelere gir. Sertifika uyarılarını reddet — saldırganlar TLS\'i böyle soyar.';

  @override
  String get tipSensitiveTitle => 'Hassas işlemleri ertele';

  @override
  String get tipSensitiveBody =>
      'Güvendiğin bir ağa dönene kadar bankacılık, ödeme, parola sıfırlama ve hesap girişlerinden kaçın.';

  @override
  String get tipDnsTitle => 'DNS sağlığını kontrol et';

  @override
  String get tipDnsBody =>
      'Halka açık erişim noktaları DNS\'i ele geçirebilir. Yanıtların değiştirilmediğini doğrulamak için bu ekrandan bir DNS testi çalıştır.';

  @override
  String evilTwinPrefix(String confidence) {
    return 'KÖTÜ İKİZ · $confidence';
  }

  @override
  String get whatIsEvilTwinTitle => 'Bu nedir?';

  @override
  String get whyItMattersTitle => 'Neden önemli?';

  @override
  String get whatWeObservedTitle => 'Neler gözlemledik?';

  @override
  String get whatLookedLegitimateTitle => 'Neler meşru görünüyor?';

  @override
  String get whatYouShouldDoTitle => 'Neler yapmalısın?';

  @override
  String get hardeningUseWpa3OrWpa2AesStep1 =>
      'Üstteki düğmeyi kullanarak yönetici panelini aç.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep2 =>
      'Kablosuz (Wireless) bölümünü bul: \"Wireless\", \"Wi-Fi\" veya \"WLAN\".';

  @override
  String get hardeningUseWpa3OrWpa2AesStep3 =>
      'Bir güvenlik veya şifreleme ayarı ara — genellikle \"Security mode\", \"Authentication\" veya \"Encryption\" olarak adlandırılır.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep4 =>
      'Şu sırayla en güçlü seçeneği belirle: WPA3-Personal > WPA2/WPA3 mixed > WPA2-Personal (AES). \"WPA-PSK\", \"TKIP\", \"WEP\" veya \"Open\" etiketli olanlardan kaçın — bunlar güvensizdir.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep5 =>
      'WPA3-Personal ayarlarsan ve eski bir cihaz (akıllı ampul, yazıcı, eski telefon) çalışmayı durdurursa, \"WPA2/WPA3 mixed\" seçeneğine geç — bu, eski donanımların bağlanmasına izin verirken yeni cihazların hala WPA3 kullanmasını sağlar.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep6 =>
      'Ayrı 2,4 GHz ve 5 GHz ayarların varsa, HER İKİ bandı da değiştir.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep7 =>
      'Kaydet / Uygula. Cihazlarının bağlantısı kısa bir süreliğine kesilebilir — birkaç saniye içinde yeniden bağlanacaklardır.';

  @override
  String get hardeningUseWpa3OrWpa2AesStep8 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningDisableWpsStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningDisableWpsStep2 =>
      'Kablosuz (Wireless) veya Wi-Fi bölümünü bul.';

  @override
  String get hardeningDisableWpsStep3 =>
      '\"WPS\", \"Easy Setup\", \"Quick Connect\" adında bir alt menü veya Kablosuz Ayarlarında WPS etiketli bir sekme ara.';

  @override
  String get hardeningDisableWpsStep4 =>
      'WPS anahtarını OFF / Disabled (Kapalı) konumuna getir.';

  @override
  String get hardeningDisableWpsStep5 =>
      'Bazı yönlendiricilerin üzerinde fiziksel bir WPS düğmesi de bulunur — bu da çalışmayı durduracaktır ki amaç da budur.';

  @override
  String get hardeningDisableWpsStep6 => 'Kaydet / Uygula.';

  @override
  String get hardeningDisableWpsStep7 =>
      'Şu andan itibaren, yeni bir cihaz bağladığında sadece normal şekilde Wi-Fi şifresini yaz. Ekstra 10 saniye sürer, ciddi bir saldırı yolunu ortadan kaldırır.';

  @override
  String get hardeningDisableWpsStep8 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningEnablePmfStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningEnablePmfStep2 =>
      'Kablosuz (Wireless) / Wi-Fi bölümüne git.';

  @override
  String get hardeningEnablePmfStep3 =>
      '\"Advanced\" veya \"Wireless Security\" altında \"PMF\", \"802.11w\" veya \"Management Frame Protection\" adlı bir ayar ara.';

  @override
  String get hardeningEnablePmfStep4 =>
      'Tüm cihazların yeni ise (son ~5 yıl) \"Required\" (Gerekli) olarak ayarla. Eski cihazlar ağı görmemeye başlarsa, bunu \"Optional / Capable\" (İsteğe Bağlı) olarak değiştir — bu yine de yardımcı olur, sadece daha az kısıtlayıcıdır.';

  @override
  String get hardeningEnablePmfStep5 =>
      'Bu ayarı hiçbir yerde bulamıyorsan, yönlendiricin bunu WPA3 moduna entegre etmiş olabilir (bu nedenle yukarıdaki 2. adımı tamamlamak zaten kapsar). Bu durumda, buradaki TAMAMLANDI İŞARETLE\'ye de dokun.';

  @override
  String get hardeningEnablePmfStep6 => 'Kaydet / Uygula.';

  @override
  String get hardeningEnablePmfStep7 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningEnableGuestNetworkStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningEnableGuestNetworkStep2 =>
      '\"Guest Network\", \"Guest Wi-Fi\" veya \"Multi-SSID\" adında bir menü bul.';

  @override
  String get hardeningEnableGuestNetworkStep3 =>
      'Etkinleştir. Ana Wi-Fi ağından farklı bir isim ver — örneğin, ana ağın \"Ev\" ise misafir ağına \"Ev-Misafir\" de.';

  @override
  String get hardeningEnableGuestNetworkStep4 =>
      'Bir şifre belirle. Ana şifrenden daha basit olabilir (misafirler yazacaktır), ancak yine de 10+ karakter olmalıdır.';

  @override
  String get hardeningEnableGuestNetworkStep5 =>
      '\"Client Isolation\", \"AP Isolation\" veya \"Guest network isolation\" adında bir ayar ara. Açık (ON) duruma getir. Bu, misafir cihazların birbirleriyle veya özel ağınla konuşmasını engeller.';

  @override
  String get hardeningEnableGuestNetworkStep6 =>
      'IoT cihazlarını (akıllı prizler, kameralar, robot süpürge, akıllı TV vb.) misafir ağına taşı — onları yeni şifreyle bağla.';

  @override
  String get hardeningEnableGuestNetworkStep7 => 'Kaydet / Uygula.';

  @override
  String get hardeningEnableGuestNetworkStep8 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningDisableRemoteAdminStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningDisableRemoteAdminStep2 =>
      '\"Administration\", \"System Tools\" veya \"Security\" bölümüne git.';

  @override
  String get hardeningDisableRemoteAdminStep3 =>
      '\"Remote Management\", \"Web Access from WAN\" veya \"Remote admin\" adlı bir ayar bul.';

  @override
  String get hardeningDisableRemoteAdminStep4 =>
      'Bunu OFF / Disabled (Kapalı) konumuna getir.';

  @override
  String get hardeningDisableRemoteAdminStep5 =>
      'Buradayken, \"Cloud / Remote App access\" ayarını da kontrol et (bazı markalarda bu vardır — TP-Link Tether, Asus Router app, Mi Wi-Fi). Bu uygulamayı aktif olarak kullanmıyorsan, onu da kapat.';

  @override
  String get hardeningDisableRemoteAdminStep6 => 'Kaydet / Uygula.';

  @override
  String get hardeningDisableRemoteAdminStep7 =>
      'Yönlendiricini hala evinin içinden yönetebilirsin — sadece uzaktan / genel internet yolu kapatılmıştır.';

  @override
  String get hardeningDisableRemoteAdminStep8 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningUpdateFirmwareStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningUpdateFirmwareStep2 =>
      '\"Firmware Update\", \"System Update\", \"Online Upgrade\" veya \"Maintenance\" adında bir menü bul.';

  @override
  String get hardeningUpdateFirmwareStep3 =>
      '\"Check for update\" veya \"Online check\" seçeneğine dokun. Yönlendirici üretici sunucusunda daha yeni bir sürüm arayacaktır.';

  @override
  String get hardeningUpdateFirmwareStep4 =>
      'Bir güncelleme teklif edilirse kur. Yönlendirici 2-5 dakika boyunca yeniden başlayacaktır — güncelleme sırasında cihazın FİŞİNİ ÇEKMEYİN, aksi takdirde cihaz kullanılamaz hale gelebilir.';

  @override
  String get hardeningUpdateFirmwareStep5 =>
      'Cihaz geri geldikten sonra aynı menüye git ve \"Auto update\" veya \"Automatic upgrade\" ara. Varsa ON (Açık) konumuna getir.';

  @override
  String get hardeningUpdateFirmwareStep6 =>
      'Bazı eski yönlendiricilerde çevrimiçi güncelleme bulunmaz. Bu durumda cihaz etiketinden yönlendirici modelini not et, üretici web sitesinde ara, en son aygıt yazılımı dosyasını indir ve aynı menüdeki \"Manual upload\" seçeneğini kullan.';

  @override
  String get hardeningUpdateFirmwareStep7 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get hardeningStrongPassphraseStep1 => 'Yönetici panelini aç.';

  @override
  String get hardeningStrongPassphraseStep2 =>
      '\"Wireless\", \"Wi-Fi\" veya \"WLAN\" bölümüne git.';

  @override
  String get hardeningStrongPassphraseStep3 =>
      'Şifre alanını bul — \"Wireless password\", \"Pre-Shared Key (PSK)\", \"Wireless Key\" veya sadece \"Password\" olarak etiketlenmiştir.';

  @override
  String get hardeningStrongPassphraseStep4 =>
      'YENİ bir parola ile değiştir: en az 12 karakter; büyük harf, küçük harf, rakam ve sembol karışımı olmalıdır. Sözlük kelimelerinden ve kişisel bilgilerden (doğum günleri, evcil hayvan adları) kaçın.';

  @override
  String get hardeningStrongPassphraseStep5 =>
      'İyi bir taktik: birbiriyle ilgisiz üç kelime artı bir sayı seç, örn. \"dogru-at-batarya-9\". Uzun parolaları kırmak, kısa ama karmaşık olanları kırmaktan daha zordur.';

  @override
  String get hardeningStrongPassphraseStep6 =>
      'Ayrı 2,4 GHz ve 5 GHz ağların varsa, HER İKİSİNİ de değiştir.';

  @override
  String get hardeningStrongPassphraseStep7 =>
      'Kaydet / Uygula. Her cihazın bağlantısı kesilecektir — her birine yeni şifreyi tekrar gir.';

  @override
  String get hardeningStrongPassphraseStep8 =>
      'Şifreyi bir yere not et (şifre yöneticisi, ziyaretçiler için buzdolabı notu, vb. hangisi sana uyuyorsa).';

  @override
  String get hardeningStrongPassphraseStep9 =>
      'Buraya geri dön ve TAMAMLANDI İŞARETLE\'ye dokun.';

  @override
  String get severity_critical => 'Kritik';

  @override
  String get severity_high => 'Yüksek';

  @override
  String get severity_medium => 'Orta';

  @override
  String get severity_low => 'Düşük';

  @override
  String get severity_info => 'Bilgi';

  @override
  String get rule_scan_deep_scan_active_title => 'Derin tarama etkin';

  @override
  String get rule_scan_deep_scan_active_desc =>
      'Derin tarama etkinleştirildi, daha kapsamlı ağ testleri yapılıyor.';

  @override
  String get rule_scan_deep_scan_active_rec =>
      'Yalnızca sahibi olduğun veya tarama iznin olan ağlarda kullan.';

  @override
  String get rule_wifi_open_network_title => 'Açık ağ tespit edildi';

  @override
  String get rule_wifi_open_network_desc =>
      'Şifreleme yok. Yakındakiler hangi sitelere bağlandığını görebilir ve HTTPS ile korunmayan içeriği okuyabilir.';

  @override
  String get rule_wifi_open_network_rec =>
      'Hassas aktivitelerden kaçın. Güvenilir bir VPN veya farklı bir ağ tercih et.';

  @override
  String get rule_wifi_wep_title => 'WEP şifreleme tespit edildi';

  @override
  String get rule_wifi_wep_desc =>
      'WEP artık güvenli değil ve kısa sürede kırılabilir.';

  @override
  String get rule_wifi_wep_rec =>
      'Erişim noktasını derhal WPA2 veya WPA3 olarak yeniden yapılandır.';

  @override
  String get rule_wifi_legacy_wpa_title => 'Eski WPA şifreleme';

  @override
  String get rule_wifi_legacy_wpa_desc =>
      'WPA/TKIP eski bir teknolojidir ve modern saldırı tekniklerine karşı zayıftır.';

  @override
  String get rule_wifi_legacy_wpa_rec =>
      'Erişim noktasını ve istemcileri WPA2/WPA3\'e yükselt.';

  @override
  String get rule_wifi_hidden_ssid_title => 'Gizli SSID';

  @override
  String get rule_wifi_hidden_ssid_desc =>
      'Gizli SSID\'ler hala keşfedilebilir durumdadır ve uyumluluk sorunlarına yol açabilir.';

  @override
  String get rule_wifi_hidden_ssid_rec =>
      'Gizli SSID tek başına bir koruma değildir. Güçlü şifrelemeye odaklan.';

  @override
  String get rule_wifi_very_weak_signal_title => 'Çok zayıf sinyal';

  @override
  String get rule_wifi_very_weak_signal_desc =>
      'Zayıf sinyal kararsız bağlantılara ve sahte erişim noktası saldırılarına karşı duyarlılığa işaret edebilir.';

  @override
  String get rule_wifi_very_weak_signal_rec =>
      'Erişim noktasına yaklaş veya BSSID tutarlılığını doğrula.';

  @override
  String get rule_wifi_wps_enabled_title => 'WPS etkin';

  @override
  String get rule_wifi_wps_enabled_desc =>
      'WPS açık. Modem WPS PIN yöntemine izin veriyorsa PIN tahmin edilip parola aşılabilir; düğmeyle WPS çok daha az açıktır. Tarama hangi yöntemin açık olduğunu göremez.';

  @override
  String get rule_wifi_wps_enabled_rec =>
      'Modem ayarlarından WPS\'i kapat; yeni cihazları parolayla bağlamak yeterli.';

  @override
  String get rule_wifi_pmf_not_enforced_title => 'PMF zorunlu değil';

  @override
  String get rule_wifi_pmf_not_enforced_desc =>
      'Bu erişim noktası Korumalı Yönetim Çerçevelerini (PMF / 802.11w) zorunlu kılmıyor, bu da bağlantı kesme saldırılarına izin verebilir.';

  @override
  String get rule_wifi_pmf_not_enforced_rec =>
      'Yönlendirici ayarlarından PMF\'yi etkinleştir (genellikle \'802.11w\' veya \'Yönetim Çerçevesi Koruması\' olarak adlandırılır).';

  @override
  String get rule_wifi_suspicious_sibling_ap_title => 'Şüpheli kardeş AP';

  @override
  String get rule_wifi_suspicious_sibling_ap_desc =>
      'Yakındaki bir erişim noktası bu ağın adını çok daha zayıf şifrelemeyle ya da şifresiz kullanıyor. Taklit ağlar böyle görünür.';

  @override
  String get rule_wifi_suspicious_sibling_ap_rec =>
      'Parola girmeden önce hangisine bağlı olduğunu kontrol et.';

  @override
  String get rule_wifi_suspicious_ssid_title => 'Şüpheli SSID';

  @override
  String get rule_wifi_suspicious_ssid_desc =>
      'Bu SSID, saldırganlar tarafından kullanıcıları kandırmak için kullanılan yaygın \'bal küpü\' (honeypot) desenleriyle eşleşiyor (örn. \'Free WiFi\').';

  @override
  String get rule_wifi_suspicious_ssid_rec =>
      'Bağlanmadan önce ağın doğruluğunu işletme yetkilisiyle teyit et. Bağlanman gerekiyorsa mutlaka VPN kullan.';

  @override
  String get rule_wifi_high_channel_congestion_title =>
      'Yüksek kanal yoğunluğu';

  @override
  String get rule_wifi_high_channel_congestion_desc =>
      'Bu kanaldaki aşırı yoğunluk performansı ve bağlantı güvenilirliğini düşürür.';

  @override
  String get rule_wifi_high_channel_congestion_rec =>
      'Ağ yöneticisinden daha az yoğun bir kanala geçmesini iste.';

  @override
  String get rule_wifi_only_24ghz_title => 'Yalnızca 2,4 GHz';

  @override
  String get rule_wifi_only_24ghz_desc =>
      'Bu ağ yalnızca kalabalık 2,4 GHz bandında yayın yapıyor. 5 GHz daha iyi performans sunar.';

  @override
  String get rule_wifi_only_24ghz_rec =>
      'Daha iyi performans için yönlendiricinde 5 GHz bandını etkinleştir.';

  @override
  String get rule_trusted_baseline_drift_title => 'Güvenilir temel hat sapması';

  @override
  String get rule_trusted_baseline_drift_desc =>
      'Bu erişim noktasının güvenlik ayarları, güvendiğin zamankinden daha zayıf.';

  @override
  String get rule_trusted_baseline_drift_rec =>
      'Modem ayarlarını kontrol et; değişikliği sen yapmadıysan ağa yeniden güvenme.';

  @override
  String get rule_hardware_vulnerability_title => 'Donanım zafiyeti';

  @override
  String get rule_hardware_vulnerability_desc =>
      'BSSID öneki bilinen zayıf bir donanım profiliyle eşleşyor.';

  @override
  String get rule_hardware_vulnerability_rec =>
      'Bu model için bilinen güvenlik açıklarını (CVE) gideren üretici aygıt yazılımı güncellemelerini kontrol et.';

  @override
  String get noLiveScanAvailable => 'Canlı tarama yok';

  @override
  String noLiveScanDesc(String ssid) {
    return 'Şu anda \"$ssid\" ağını içeren güncel bir Wi-Fi taraması yok; bu yüzden canlı sinyal dökümü gösterilemiyor. Keşif sekmesinden yeni bir Wi-Fi taraması çalıştır ve tüm kanıtı görmek için bu uyarıyı yeniden aç.';
  }

  @override
  String get networkLabel => 'Ağ';

  @override
  String get noActivityYet => 'Henüz etkinlik yok';

  @override
  String get runFirstScanDesc =>
      'Zaman çizelgesini doldurmak için ilk taramanı çalıştır.';

  @override
  String get networkContextTitle => 'Burası neresi?';

  @override
  String get networkContextHomeDesc =>
      'Senin ya da tanıdığın birinin modemi. Paket hızını yalnız burada karşılaştırırım.';

  @override
  String get networkContextPublicDesc =>
      'Kafe, otel, havaalanı. Güvenlik uyarıları burada daha sıkı.';

  @override
  String get networkContextGuestDesc => 'Birinin misafirler için açtığı ağ.';

  @override
  String get networkContextUnknownDesc => 'Karar vermeyi bana bırak.';

  @override
  String scanVia(String backend) {
    return '$backend ile tarama';
  }

  @override
  String get justNow => 'az önce';

  @override
  String minutesAgo(int count) {
    return '$count dk önce';
  }

  @override
  String hoursAgo(int count) {
    return '$count sa önce';
  }

  @override
  String daysAgo(int count) {
    return '$count gün önce';
  }

  @override
  String get rogueApSuspected => 'Sahte AP şüphesi';

  @override
  String get deauthActivity => 'Deauth etkinliği';

  @override
  String get captivePortal => 'Captive portal';

  @override
  String get evilTwinDetected => 'Evil twin tespit edildi';

  @override
  String get encryptionDowngrade => 'Şifreleme düşürme';

  @override
  String get unsupportedOp => 'Desteklenmeyen işlem';

  @override
  String get arpSpoofing => 'ARP spoofing';

  @override
  String get dnsHijacking => 'DNS hijacking';

  @override
  String signalStability(String stability) {
    return 'Sinyal oynaması ±$stability dB';
  }

  @override
  String get metricSignal => 'Sinyal';

  @override
  String get metricScoreTrend => 'Puan trendi';

  @override
  String get metricChannels => 'Kanallar';

  @override
  String get metricThreats => 'Tehditler';

  @override
  String get metricSpeed => 'Hız';

  @override
  String get severityCrit => 'Kritik';

  @override
  String get severityHighShort => 'Yüksek';

  @override
  String get severityMedShort => 'Orta';

  @override
  String get severityInfoShort => 'Bilgi';

  @override
  String get hardenRouterTitle => 'Router\'ı sıkılaştır';

  @override
  String get hardenRouterSubtitle => 'Güvenlik kontrol listesi';

  @override
  String get loadedLatencyLabel => 'Yük altında gecikme';

  @override
  String get clearHistoryTooltip => 'Tüm geçmişi temizle';

  @override
  String get whatIsThisSection => 'Bu nedir?';

  @override
  String get whyItMattersSection => 'Neden önemli?';

  @override
  String get rssiLabel => 'RSSI';

  @override
  String get capturedLabel => 'Kaydedildi';

  @override
  String get heatmapPermissionsTitle => 'Harita için konum izni';

  @override
  String get exportCsvLabel => 'Tablo olarak gönder (CSV)';

  @override
  String get setDeviceType => 'Cihaz türünü ayarla';

  @override
  String get resetToAiLabel => 'AI etiketine dön';

  @override
  String get gatewayCaps => 'Ağ geçidi';

  @override
  String get identifiedCaps => 'Tanımlandı';

  @override
  String get unknownMacRestricted => 'Bilinmeyen MAC (kısıtlı)';

  @override
  String get scanPortsCaps => 'Açık kapılara bak';

  @override
  String get noOpenPortsFound => 'Açık kapı bulmadım';

  @override
  String get criticalCaps => 'Kritik';

  @override
  String get wpsActiveCaps => 'WPS aktif';

  @override
  String get protectPdfTitle => 'PDF\'i parolayla koru';

  @override
  String get pdfLockedHint =>
      'İsteğe bağlı. Kilitli dosya: .torcav-pdf — tekrar açmak için Raporlar\'ı kullan.';

  @override
  String get pdfLockedLabel =>
      'Kilitli dosya: .torcav-pdf — tekrar açmak için Raporlar\'ı kullan.';

  @override
  String get pdfPasswordHint => 'Parola (düz PDF için boş bırak)';

  @override
  String get pdfPasswordWarning =>
      'Dikkat: bu hafif bir gizlemedir, banka düzeyi şifreleme değildir. Dosyayı sıradan sızıntılara (bulut küçük resimleri, posta kutusu önbelleği) karşı korur; ancak dosyaya sahip kararlı bir saldırgan zayıf bir parolayı kaba kuvvetle kırmayı deneyebilir. Uzun ve benzersiz bir parola cümlesi kullan.';

  @override
  String get openLockedReport => 'Kilitli raporu aç';

  @override
  String get unlockDialogBody =>
      'Bu dosyayı kilitlerken kullandığın parolayı gir.';

  @override
  String get unlockPasswordHint => 'Parola';

  @override
  String get unlockFailed =>
      'Parola yanlış veya bu dosya Torcav ile kilitlenmemiş.';

  @override
  String unlockedToast(String path) {
    return 'Rapor açıldı: $path';
  }

  @override
  String get understandEnable => 'Anladım — etkinleştir';

  @override
  String get categorySignal => 'Sinyal';

  @override
  String get categoryChannel => 'Kanal';

  @override
  String get categoryBufferbloat => 'Bufferbloat';

  @override
  String get categoryIsp => 'İSS bant genişliği';

  @override
  String get categoryDns => 'DNS';

  @override
  String get categoryHealthy => 'Sağlıklı';

  @override
  String get speedDoctorActionMoveCloser => 'Daha yakına taşı';

  @override
  String get speedDoctorActionAddMesh => 'Mesh düğümü ekle';

  @override
  String get speedDoctorActionSwitchTo5Ghz => '5 GHz\'e geç';

  @override
  String get speedDoctorActionChangeChannel => 'Kanalı değiştir';

  @override
  String get speedDoctorActionMoveTo5Ghz => '5 GHz\'e taşı';

  @override
  String get speedDoctorActionEnableQos => 'QoS / SQM etkinleştir';

  @override
  String get speedDoctorActionUpdateFirmware => 'Yazılımı güncelle';

  @override
  String get speedDoctorActionCallIsp => 'Servis sağlayıcıyı ara';

  @override
  String get speedDoctorActionRunWiredTest => 'Kablolu test yap';

  @override
  String get speedDoctorActionChangeDns => 'DNS değiştir';

  @override
  String get speedDoctorActionEnableDoh => 'DoH etkinleştir';

  @override
  String get waitingForHistory => 'Geçmiş veriler bekleniyor';

  @override
  String get noScanData => 'Tarama verisi yok';

  @override
  String get mbps => 'Mbps';

  @override
  String get primaryCauseWeakSignalTitle => 'Zayıf sinyal';

  @override
  String get primaryCauseWeakSignalDesc =>
      'Cihazın yönlendiriciden çok uzakta veya arada çok fazla duvar var. Daha yakına taşı veya bu alana bir mesh düğümü ekle.';

  @override
  String get primaryCauseCrowdedChannelTitle => 'Kalabalık kanal';

  @override
  String get primaryCauseCrowdedChannelDesc =>
      'Çevredeki birkaç erişim noktası kanalını paylaşıyor. Daha az kalabalık bir kanala veya 5/6 GHz\'e geçmek yardımcı olacaktır.';

  @override
  String get primaryCauseBufferbloatTitle => 'Bufferbloat';

  @override
  String get primaryCauseBufferbloatDesc =>
      'Bağlantı meşgul olduğunda gecikme artıyor. Trafik dalgalanmalarını yönetmek için yönlendiricinde QoS / SQM özelliğini etkinleştir.';

  @override
  String get primaryCauseIspSlowTitle => 'Hattın yavaş görünüyor';

  @override
  String get primaryCauseIspSlowDesc =>
      'Wi-Fi bağlantın sağlıklı görünüyor ama indirme hızı düşük. Darboğaz büyük olasılıkla hatta ya da operatörde.';

  @override
  String get primaryCauseSlowDnsTitle => 'Yavaş DNS';

  @override
  String get primaryCauseSlowDnsDesc =>
      'İsimlerin çözümlenmesi çok uzun sürüyor. DNS sağlayıcısını değiştirmek veya DoH/DoT özelliğini etkinleştirmek genellikle gecikmeyi ortadan kaldırır.';

  @override
  String get primaryCauseHealthyTitle => 'Ağ sağlıklı';

  @override
  String get primaryCauseHealthyDesc =>
      'Bağlantını yavaşlatan bir şey bulunmadı.';

  @override
  String get diagStepReadingSignal => 'Sinyal okunuyor';

  @override
  String get diagStepAnalysingChannels => 'Kanallar analiz ediliyor';

  @override
  String get diagStepMeasuringSpeed => 'Hız ölçülüyor';

  @override
  String get diagStepBenchmarkingDns => 'DNS kıyaslanıyor';

  @override
  String get hideDetails => 'Detayları gizle';

  @override
  String get whatIsThisHowToFix => 'Bu nedir? · Nasıl düzeltilir';

  @override
  String get reviewing => 'İnceleme';

  @override
  String get idle => 'Boşta';

  @override
  String get coverage => 'Kapsama';

  @override
  String get diagStepFinalizing => 'Teşhis tamamlanıyor';

  @override
  String get diagStopLabel => 'Durdur';

  @override
  String get diagLastRunTitle => 'Son teşhis';

  @override
  String get diagReportTitle => 'Torcav — teşhis raporu';

  @override
  String get diagReportNetwork => 'Ağ';

  @override
  String get diagReportPrimaryCause => 'Ana bulgu';

  @override
  String get diagReportActions => 'Önerilen adımlar';

  @override
  String get diagReportDns => 'DNS';

  @override
  String get diagReportDisclaimer =>
      'Not: Torcav uygulamasıyla, cihaz üzerinde ve Wi-Fi üzerinden ölçüldü. Ölçümler günün saatine ve ev içi koşullara göre değişir; kalıcı bir sorun için birden fazla teşhisin tekrarladığı bulgu anlamlıdır.';

  @override
  String get diagShareLabel => 'Teşhisi paylaş';

  @override
  String timeAgoMinutes(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String timeAgoHours(int hours) {
    return '$hours sa önce';
  }

  @override
  String timeAgoDays(int days) {
    return '$days gün önce';
  }

  @override
  String diagRemainingSeconds(int seconds) {
    return '~$seconds sn kaldı';
  }

  @override
  String get diagStepSkippedNoScan => 'atlandı — tarama verisi yok';

  @override
  String diagFindingSignal(int rssi) {
    return '$rssi dBm';
  }

  @override
  String diagFindingChannel(int channel, int count) {
    return 'K$channel · $count komşu';
  }

  @override
  String diagFindingChannelAged(int channel, int count, int minutes) {
    return 'K$channel · $count komşu · $minutes dk önce';
  }

  @override
  String diagFindingDns(String name, int ms) {
    return '$name · $ms ms';
  }

  @override
  String diagFindingLoadedLatency(int ms) {
    return 'yük altında $ms ms';
  }

  @override
  String get heatmapPageTitle => 'Sinyal haritası';

  @override
  String get heatmapHistoryTooltip => 'Önceki yürüyüşler';

  @override
  String get heatmapRestartSurvey => 'Yeniden yürü';

  @override
  String get heatmapRenameSurvey => 'Adını değiştir';

  @override
  String get heatmapShareHeatmap => 'Isı haritasını paylaş';

  @override
  String get heatmapRenameDialogTitle => 'Adını değiştir';

  @override
  String get heatmapSave => 'Kaydet';

  @override
  String get heatmapShareSubject => 'Torcav sinyal haritam';

  @override
  String get heatmapShareText =>
      'Torcav ile evimin Wi-Fi haritasını çıkardım ve ölü noktaları buldum! Senin internetin neden yavaş? Torcav\'ı indir ve keşfet: torcav.com';

  @override
  String get heatmapNoSurveyYetTitle =>
      'Evi gez, nerede çekmediğini göstereyim';

  @override
  String get heatmapNoSurveyYetBody =>
      'Telefonu elinde tut, odaları dolaş. Bitince zayıf yerleri haritada görür, ne yapabileceğini okursun.';

  @override
  String get heatmapStartSurvey => 'Yürüyüşe başla';

  @override
  String get heatmapSessionNameField => 'Adı';

  @override
  String get heatmapSavedSurveysTitle => 'Önceki yürüyüşler';

  @override
  String get heatmapNoSavedSurveys => 'Henüz kayıtlı yürüyüş yok.';

  @override
  String get heatmapDeleteSurveyTooltip => 'Bu yürüyüşü sil';

  @override
  String get howToFixSection => 'Nasıl düzeltilir';

  @override
  String get endSurveyDialogTitle => 'Yürüyüşten çıkılsın mı?';

  @override
  String get endSurveyDialogBody =>
      'Çıkarsan bu yürüyüş silinir. Saklamak için “Bitir”e dokun.';

  @override
  String get continueAction => 'Devam';

  @override
  String get autoSamplingDistance => 'Otomatik örnekleme mesafesi';

  @override
  String get clearHistoryAction => 'Geçmişi temizle';

  @override
  String get dataUsageWarningTitle => 'Mobil veri kullanılacak';

  @override
  String latencyExcellentTitle(String ms) {
    return 'Gecikme: $ms ms — Mükemmel';
  }

  @override
  String latencyGoodTitle(String ms) {
    return 'Gecikme: $ms ms — İyi';
  }

  @override
  String latencyAcceptableTitle(String ms) {
    return 'Gecikme: $ms ms — Kabul Edilebilir';
  }

  @override
  String latencyHighTitle(String ms) {
    return 'Gecikme: $ms ms — Yüksek';
  }

  @override
  String get latencyExcellentBody =>
      'Neredeyse anlık yanıt. Oyun, video görüşme ve gerçek zamanlı uygulamalar için ideal.';

  @override
  String get latencyGoodBody =>
      'Video görüşme ve akış için iyi. Çoğu uygulama duyarlı hissettiri.';

  @override
  String get latencyAcceptableBody =>
      'Tarama ve akış için uygun, ancak video görüşmelerinde hafif gecikmeler olabilir.';

  @override
  String get latencyHighBody =>
      'Belirgin gecikme. Görüşmeler ve oyunlar ağır hissedebilir. Modeme yaklaşıp tekrar dene.';

  @override
  String jitterStableTitle(String ms) {
    return 'Titreşim: $ms ms — Kararlı';
  }

  @override
  String jitterGoodTitle(String ms) {
    return 'Titreşim: $ms ms — İyi';
  }

  @override
  String jitterModerateTitle(String ms) {
    return 'Titreşim: $ms ms — Orta';
  }

  @override
  String jitterUnstableTitle(String ms) {
    return 'Titreşim: $ms ms — Kararsız';
  }

  @override
  String get jitterStableBody =>
      'Çok tutarlı bağlantı. Paketlerin minimum zamanlama farkıyla ulaşıyor.';

  @override
  String get jitterGoodBody =>
      'Görüşme ve akış için yeterince kararlı. Küçük dalgalanma normaldir.';

  @override
  String get jitterModerateBody =>
      'Bazı tutarsızlıklar tespit edildi. Anlık artışlarda sesli görüşmeler bozulabilir.';

  @override
  String get jitterUnstableBody =>
      'Yüksek dalgalanma — ses ve video görüşmeleri muhtemelen kopacak. Bunun nedeni parazit veya kalabalık kanal olabilir.';

  @override
  String downloadFastTitle(String mbps) {
    return 'İndirme: $mbps Mbps — Hızlı';
  }

  @override
  String downloadGoodTitle(String mbps) {
    return 'İndirme: $mbps Mbps — İyi';
  }

  @override
  String downloadModerateTitle(String mbps) {
    return 'İndirme: $mbps Mbps — Orta';
  }

  @override
  String downloadSlowTitle(String mbps) {
    return 'İndirme: $mbps Mbps — Yavaş';
  }

  @override
  String downloadFastBody(int streams) {
    return 'Kolayca $streams+ eş zamanlı HD akışı kaldırır. Büyük haneler için harika.';
  }

  @override
  String downloadGoodBody(int streams) {
    return '$streams eş zamanlı HD akışı destekler. Çoğu hane için iyi.';
  }

  @override
  String get downloadModerateBody =>
      'Gezinti ve bir veya iki SD akış için yeterli. Büyük indirmeler yavaş olacak.';

  @override
  String get downloadSlowBody =>
      'Çok sınırlı. Modeme yaklaşıp tekrar ölç; hâlâ böyleyse nedenini birlikte bulalım.';

  @override
  String uploadFastTitle(String mbps) {
    return 'Yükleme: $mbps Mbps — Hızlı';
  }

  @override
  String uploadGoodTitle(String mbps) {
    return 'Yükleme: $mbps Mbps — İyi';
  }

  @override
  String uploadLimitedTitle(String mbps) {
    return 'Yükleme: $mbps Mbps — Sınırlı';
  }

  @override
  String uploadSlowTitle(String mbps) {
    return 'Yükleme: $mbps Mbps — Yavaş';
  }

  @override
  String get uploadFastBody =>
      'Video konferans, bulut yedeklemesi ve canlı yayın için mükemmel.';

  @override
  String get uploadGoodBody =>
      'Video görüşmeler ve dosya paylaşımı için iyi. Bulut yüklemeleri makul hızda olacak.';

  @override
  String get uploadLimitedBody =>
      'Temel video görüşmeler için yeterli. Büyük dosya yüklemeleri zaman alacak.';

  @override
  String get uploadSlowBody =>
      'Çok yavaş yükleme. Canlı video ve bulut eşitleme güçlük çekecek.';

  @override
  String get packetLossPerfectTitle => 'Yanıtsız ping yok';

  @override
  String packetLossMinimalTitle(String pct) {
    return 'Yanıtsız ping: %$pct — az';
  }

  @override
  String packetLossHighTitle(String pct) {
    return 'Yanıtsız ping: %$pct — yüksek';
  }

  @override
  String get packetLossPerfectBody =>
      'Ölçüm sırasında gönderilen kısa isteklerin hepsi yanıtlandı.';

  @override
  String get packetLossMinimalBody =>
      'Çok az kayıp. Çoğu aktivite için muhtemelen fark edilmez.';

  @override
  String get packetLossHighBody =>
      'Bazı istekler yanıtsız kaldı. Görüşme ve oyunlarda takılmaya yol açabilir.';

  @override
  String loadedLatencyExcellentTitle(String ms) {
    return 'Yüklü Gecikme: $ms ms — Mükemmel';
  }

  @override
  String loadedLatencyGoodTitle(String ms) {
    return 'Yüklü Gecikme: $ms ms — İyi';
  }

  @override
  String loadedLatencyFairTitle(String ms) {
    return 'Yüklü Gecikme: $ms ms — Orta';
  }

  @override
  String loadedLatencyPoorTitle(String ms) {
    return 'Yüklü Gecikme: $ms ms — Kötü';
  }

  @override
  String get loadedLatencyExcellentBody =>
      'İndirme sırasında bile ağın duyarlı kalıyor. Mükemmel router kalitesi.';

  @override
  String get loadedLatencyGoodBody =>
      'Yanıt süresi yük altında hafifçe artıyor ama çok kullanılabilir.';

  @override
  String get loadedLatencyFairBody =>
      'Başkaları ağı kullanırken belirgin gecikme. İndirirken oyun oynamak etkilenebilir.';

  @override
  String get loadedLatencyPoorBody =>
      'Yüksek Bufferbloat. Büyük indirmeler sırasında bağlantı yanıt veremiyor. Router\'ında QoS etkinleştirmeyi düşün.';

  @override
  String get bufferbloatGradeLabel => 'Bufferbloat derecesi';

  @override
  String get bufferbloatGradeA =>
      'Mükemmel bufferbloat kontrolü. Router\'ın ağır yük altında bile gecikmeyi düşük tutuyor.';

  @override
  String get bufferbloatGradeB =>
      'İyi bufferbloat. Yük altında küçük gecikme artışı — çoğu kullanıcı fark etmez.';

  @override
  String get bufferbloatGradeC =>
      'Orta bufferbloat. Başkaları indirirken oyun ve video görüşmeleri gecikebilir.';

  @override
  String get bufferbloatGradeD =>
      'Zayıf bufferbloat. Yük altında bağlantı yavaşlıyor. Router\'ında QoS etkinleştir.';

  @override
  String get bufferbloatGradeE =>
      'Şiddetli bufferbloat. Eş zamanlı indirmeler sırasında gerçek zamanlı uygulamalar başarısız olur.';

  @override
  String get bufferbloatGradeF =>
      'Kritik bufferbloat. Router\'ın kuyruk derinliğini kontrol etmiyor. Ürün yazılımını veya donanımı yükselt.';

  @override
  String get speedTestDisclaimer =>
      'Sonuçlar Cloudflare\'ın en yakın sunucusuna hızı yansıtır ve Wi-Fi, cihaz donanımı ve PoP mesafesinden etkilenir. İSS sözleşme hızının doğrudan bir ölçümü değildir.';

  @override
  String get clearAllHistoryAction => 'Tüm geçmişi temizle';

  @override
  String get deleteAllHistoryConfirm =>
      'Tüm hız testi kayıtları silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get deleteAllAction => 'Tümünü Sil';

  @override
  String whyIsThisLabel(String level) {
    return 'BU NEDEN $level?';
  }

  @override
  String get noSpecificConcerns =>
      'Bu cihaz için belirli bir endişe kaydedilmedi. Rozet toplu bir puanı yansıtır.';

  @override
  String get whatToDoLabel => 'Ne yapılmalı';

  @override
  String get trustLevelSafe => 'Güvenli';

  @override
  String get trustLevelCaution => 'Dikkat';

  @override
  String get trustLevelRisky => 'Riskli';

  @override
  String get wipeAllDialogTitle => 'Bütün veriler silinsin mi?';

  @override
  String get wipeAllDialogBody =>
      'Taramalar, hız ölçümleri ve uyarılar bu telefondan kalıcı olarak silinir. Geri alınamaz.';

  @override
  String get wipeAllAction => 'Sil';

  @override
  String get allDataWiped => 'Tüm yerel veriler silindi.';

  @override
  String get systemDefault => 'Telefonla aynı';

  @override
  String portScanTimeoutMs(int ms) {
    return '$ms ms';
  }

  @override
  String get uploadLabel => 'Yükleme';

  @override
  String get downloadLabel => 'İndirme';

  @override
  String get speedTestSemanticsIdle => 'Hız testini başlat';

  @override
  String speedTestSemanticsRunning(String mbps) {
    return 'Hız testi çalışıyor, şu an $mbps Mbps';
  }

  @override
  String speedTestSemanticsComplete(String dl, String ul) {
    return 'Hız testi tamamlandı — $dl Mbps indirme, $ul Mbps yükleme.';
  }

  @override
  String get measurementLockNoWifi => 'Wi-Fi\'a bağlan ve konum iznini ver.';

  @override
  String get wifiSecurityOpen => 'Açık';

  @override
  String get newSessionPermLocation =>
      'Konum: Android hangi Wi-Fi yayınına bağlı olduğunu yalnız bu izinle söyler.';

  @override
  String get reportsMacMaskDesc =>
      'Paylaşmadan önce erişim noktası adreslerinin son kısmını (XX:XX:XX) gizler.';

  @override
  String get reportsShareSubject => 'Torcav tarama raporu';

  @override
  String exportNoDataYet(String label) {
    return '\"$label\" için henüz veri yok.';
  }

  @override
  String get exportSubject => 'Torcav yerel veri dışa aktarma';

  @override
  String exportFailedError(String error) {
    return 'Dışa aktarma başarısız: $error';
  }

  @override
  String secondsCount(int count) {
    return '$count sn';
  }

  @override
  String millisecondsCount(int count) {
    return '$count ms';
  }

  @override
  String get languageEnglish => 'İngilizce 🇺🇸';

  @override
  String get languageTurkish => 'Türkçe 🇹🇷';

  @override
  String get languageKurdish => 'Kürtçe ☀️';

  @override
  String get languageGerman => 'Almanca 🇩🇪';

  @override
  String get sdWeakSignalWhatIs =>
      'Sinyal gücü (RSSI), cihazının yönlendiriciyi ne kadar yüksek sesle duyduğunu ölçer. Yaklaşık −70 dBm\'nin altında, Wi-Fi\'ın güvenilir kalması için daha yavaş, daha yedekli kodlamalara geçmesi gerekir.';

  @override
  String get sdWeakSignalWhyItMatters =>
      'Zayıf bir sinyal, radyoyu düşük hız modlarına zorlar. İnternet paketin hızlı olsa bile, Wi-Fi bağlantısının kendisi tavan haline gelir — indirmeler durur, görüntülü aramalar kesilir ve sayfaların yüklenmesi daha uzun sürer.';

  @override
  String get sdWeakSignalHowToFix1 =>
      'Modeme yaklaş ya da arada daha az duvar olan bir yere geç.';

  @override
  String get sdWeakSignalHowToFix2 =>
      'Sık kullandığın oda uzaksa oraya bir mesh ünitesi ya da Wi-Fi genişletici koy.';

  @override
  String get sdWeakSignalHowToFix3 =>
      'Modeme yakınken 5 GHz ağına bağlan; uzakta 2,4 GHz duvarları daha iyi geçer.';

  @override
  String get sdWeakSignalHowToFix4 =>
      'Modemi dolabın içinden, televizyonun arkasından, mikrodalganın yanından çıkar.';

  @override
  String sdWeakSignalEstimate(String gain) {
    return 'Tahmini kazanç: Cihazı yönlendiriciye yaklaştırabilirsen indirme hızında +$gain Mbps\'ye kadar artış.';
  }

  @override
  String get sdCrowdedChannelWhatIs =>
      'Wi-Fi kanalları paylaşılan bir spektrumdur. Yakındaki birkaç erişim noktası aynı kanalda iletim yaptığında, sırayla hareket etmeleri gerekir — hava süresi sizinki de dahil olmak üzere hepsi arasında bölünür.';

  @override
  String get sdCrowdedChannelWhyItMatters =>
      'Kalabalık bir kanalda, evinde kimse ağı kullanmasa bile veri akış hızın düşer. Radyo donanımı sağlıklıdır ancak konuşmak için sırasını beklemek zorundadır.';

  @override
  String get sdCrowdedChannelHowToFix1 =>
      'Modem sayfasında Wi-Fi ayarlarına gir ve kanalı değiştir.';

  @override
  String get sdCrowdedChannelHowToFix2 =>
      '2,4 GHz\'te yalnız 1, 6 ya da 11\'i seç; bunlar birbirine karışmaz.';

  @override
  String get sdCrowdedChannelHowToFix3 =>
      'Modeminde 5 GHz varsa telefonunu ona bağla; orada çok daha fazla boş kanal vardır.';

  @override
  String get sdCrowdedChannelHowToFix4 =>
      '2,4 ve 5 GHz\'e ayrı adlar ver ki cihazların kalabalık olana geri dönmesin.';

  @override
  String sdCrowdedChannelEstimate(String gain) {
    return 'Tahmini kazanç: Daha sessiz bir kanala geçtikten sonra indirme hızında +$gain Mbps\'ye kadar artış.';
  }

  @override
  String get sdBufferbloatWhatIs =>
      'Bufferbloat, bağlantı tam yüklendiğinde yönlendiricinin gönderim tamponlarında biriken gecikmedir — tipik paketler yığın trafiğin arkasında kuyruğa girmek zorunda kalır.';

  @override
  String get sdBufferbloatWhyItMatters =>
      'Bir dosya indirilirken indirme hızın harika görünebilir, ancak sesli aramalar titrer, video konferanslar donar ve oyunlar gecikir — zamana duyarlı her şey kuyruğun arkasında bekletilir.';

  @override
  String get sdBufferbloatHowToFix1 =>
      'Modem sayfasında QoS, SQM ya da \"akıllı kuyruk\" ayarını aç.';

  @override
  String get sdBufferbloatHowToFix2 =>
      'Modemin yazılımını güncelle; yeni sürümler yoğunluğu daha iyi yönetebilir.';

  @override
  String get sdBufferbloatHowToFix3 =>
      'Modemin eskiyse ve bu ayar yoksa, kalıcı çözüm genelde daha yeni bir modemdir.';

  @override
  String get sdBufferbloatHowToFix4 =>
      'Modemde yükleme hızını paketinin %90\'ı kadar sınırla; büyük yüklemeler hattı tıkamaz.';

  @override
  String sdBufferbloatEstimate(String reduction) {
    return 'Tahmini kazanç: Yaklaşık −$reduction ms yüklü gecikme. Aramalar ve oyunlar büyük indirmeler sırasında bile akıcı hissettirecek.';
  }

  @override
  String get sdIspSlowWhatIs =>
      'Wi-Fi bağlantın sağlıklı görünüyor ve şu an gelenden çok daha fazlasını taşıyabilir. Darboğaz büyük olasılıkla modemden öncesinde, operatör tarafında.';

  @override
  String get sdIspSlowWhyItMatters =>
      'Wi-Fi ya da modem ayarıyla bu fark kapanmaz. Kabloyla da yavaşsa operatörüne kayıt açtır ya da paketini gözden geçir.';

  @override
  String get sdIspSlowHowToFix1 =>
      'Wi-Fi\'ı devreden çıkarmak için modemin hemen yanında (varsa kabloyla) tekrar ölç.';

  @override
  String get sdIspSlowHowToFix2 =>
      'Akşam saatleri dahil farklı zamanlarda ölç. Yalnız akşamları yavaşsa hat genelde yoğun demektir.';

  @override
  String get sdIspSlowHowToFix3 =>
      'Farklı günlerden birkaç sonuç topla; tek bir testi operatör kolayca geçiştirir.';

  @override
  String get sdIspSlowHowToFix4 =>
      'Hız paketinin belirgin altında kalırsa hız raporunu operatörüne gönder.';

  @override
  String sdIspSlowEstimate(String phy, String download) {
    return 'Wi-Fi\'ın yaklaşık $phy Mbps taşıyabilir; şu an $download Mbps alıyorsun. Fark büyük olasılıkla modemden öncesinde.';
  }

  @override
  String get sdSlowDnsWhatIs =>
      'DNS, example.com gibi isimleri cihazının gerçekte bağlandığı IP adreslerine dönüştürür. Her sayfa yüklemesi, herhangi bir veri akışından önce bir avuç bu sorgulardan başlatır.';

  @override
  String get sdSlowDnsWhyItMatters =>
      'Yavaş DNS indirme hızını düşürmez — her bağlantının başında bir gecikme ekler. Hız testleri iyi görünse bile web \"yavaş\" hissettirir.';

  @override
  String get sdSlowDnsHowToFix1 => 'Bu telefonda daha hızlı bir DNS\'e geç.';

  @override
  String get sdSlowDnsHowToFix3 =>
      'Bütün ev hızlansın istiyorsan aynı değişikliği modemde yap: 1.1.1.1, 8.8.8.8 ya da 9.9.9.9.';

  @override
  String sdSlowDnsEstimate(int reduction) {
    return 'Tahmini kazanç: İsim sorgusu başına yaklaşık −$reduction ms. Her sayfa bir düzine sorgu başlattığı için sayfa yüklemeleri genellikle %5–20 daha hızlı hissettirir.';
  }

  @override
  String get sdHealthyWhatIs =>
      'Beş şeye bakılır: sinyal gücü, kanal yoğunluğu, yük altında hız (bufferbloat), Wi-Fi kapasitesine karşı indirme hızı ve DNS çözümleme süresi.';

  @override
  String get sdHealthyWhyItMatters =>
      'Bu çalışma sırasında bunlardan hiçbiri bir uyarı eşiğini geçmedi. Bağlantın şu anda iyi durumda — herhangi bir sorun fark etmeye başlarsan bir şeylerin değişip değişmediğini görmek için testi yeniden çalıştır.';

  @override
  String sdMetricRssi(int rssi) {
    return 'RSSI: $rssi dBm';
  }

  @override
  String sdThresholdRssi(int healthy, int severe) {
    return 'Sağlıklı ≥ $healthy dBm · Kritik ≤ $severe dBm';
  }

  @override
  String sdMetricChannel(int channel, String score) {
    return 'Kanal $channel · puan $score/10';
  }

  @override
  String sdThresholdChannel(String healthy, String severe) {
    return 'Sağlıklı ≥ $healthy · Kritik ≤ $severe';
  }

  @override
  String sdMetricBufferbloat(String induced, String latency, String loaded) {
    return 'Yüklü gecikme Δ: $induced ms ($latency → $loaded)';
  }

  @override
  String sdThresholdBufferbloat(String healthy, String severe) {
    return 'Sağlıklı ≤ $healthy ms · Kritik ≥ $severe ms';
  }

  @override
  String sdMetricIsp(String download, String phy) {
    return 'İndirme: $download Mbps · PHY: $phy Mbps';
  }

  @override
  String sdMetricIspNoPhy(String download) {
    return 'İndirme: $download Mbps';
  }

  @override
  String sdThresholdIsp(String healthy) {
    return 'Radyo yoğunluğu yokken sağlıklı ≥ $healthy Mbps';
  }

  @override
  String sdMetricDns(String name, int latency) {
    return 'En iyi çözücü: $name · $latency ms';
  }

  @override
  String sdThresholdDns(int healthy, int severe) {
    return 'Sağlıklı ≤ $healthy ms · Kritik ≥ $severe ms';
  }

  @override
  String get networkContextHomeLabel => 'Ev';

  @override
  String get networkContextPublicLabel => 'Herkese açık';

  @override
  String get networkContextGuestLabel => 'Misafir';

  @override
  String get networkContextUnknownLabel => 'Bilinmiyor';

  @override
  String get noChangeLabel => 'değişim yok';

  @override
  String get sinceLastScanLabel => 'son taramadan beri';

  @override
  String get allClearLabel => 'her şey yolunda';

  @override
  String get tapToTestLabel => 'test et';

  @override
  String get notificationChannelSecurityCritical => 'Kritik uyarılar';

  @override
  String get notificationChannelSecurityHigh => 'Yüksek öncelikli';

  @override
  String get notificationChannelSecurityMedium => 'Orta öncelikli';

  @override
  String get notificationChannelSecurityWarning => 'Uyarılar';

  @override
  String get notificationChannelSecurityLow => 'Düşük öncelikli';

  @override
  String get notificationChannelSecurityInfo => 'Bilgilendirme';

  @override
  String get notificationChannelSecurityDescription =>
      'Güvenlik uyarısı bildirimleri';

  @override
  String wifiChannelQualityDroppedBody(
    int channel,
    String rating,
    int recommendedChannel,
    String recommendedRating,
  ) {
    return 'Kanal $channel şu an $rating/10. Kanal $recommendedChannel $recommendedRating/10 seviyesinde — geçiş yapmayı düşün.';
  }

  @override
  String get stabilizerJitterSpikeTitle => 'Jitter sıçraması tespit edildi';

  @override
  String get stabilizerFasterDnsTitle => 'Daha hızlı DNS mevcut';

  @override
  String get stabilizerPacketLossTitle => 'Tekrarlayan paket kaybı';

  @override
  String stabilizerFasterDnsBody(String label) {
    return 'Daha hızlı bir DNS ($label) mevcut.';
  }

  @override
  String stabilizerPacketLossBody(String loss) {
    return 'Son dakikada ölçümlerde %$loss kayıp oldu ve kayıplar tekrarlıyor. Wi-Fi sinyali zayıfsa modeme yaklaşmak ya da mobil veriye geçmek genellikle işe yarar.';
  }

  @override
  String get connCompareTitle => 'Wi-Fi mı, mobil veri mi?';

  @override
  String get connCompareCellular => 'Mobil';

  @override
  String get connCompareNoWifi => 'Wi-Fi bağlı değil';

  @override
  String get connCompareNoCell => 'Mobil sinyal bilgisi yok';

  @override
  String get connCompareCellPermission =>
      'Mobil sinyali okumak için konum izni gerekli';

  @override
  String get connCompareWifiStronger => 'Şu an Wi-Fi daha güçlü görünüyor';

  @override
  String get connCompareCellStronger => 'Şu an mobil veri daha güçlü görünüyor';

  @override
  String get connCompareBothWeak => 'Her iki bağlantı da zayıf görünüyor';

  @override
  String get connCompareEven => 'Bağlantılar dengeli görünüyor';

  @override
  String stabilizerNativeJitterBody(String jitter, String threshold) {
    return 'Jitter $jitter ms (eşik $threshold ms). Modeme yaklaş ya da büyük indirmeleri duraklat.';
  }

  @override
  String get stabilizerDnsSwitchedTitle => 'DNS değiştirildi';

  @override
  String stabilizerDnsSwitchedBody(String dns, String delta) {
    return 'Artık $dns kullanılıyor — $delta ms daha hızlı yanıt verdi.';
  }

  @override
  String get stabilizerAlertChannelName => 'Hızlı DNS ve ping uyarıları';

  @override
  String get stabilizerAlertChannelDesc =>
      'Hızlı DNS\'ten gecikme, jitter, paket kaybı ve DNS bildirimleri.';

  @override
  String get stabilizerHudChannelDesc =>
      'Hızlı DNS açıkken görünen kalıcı bildirim.';

  @override
  String get stabilizerHudMeasuring => 'Ölçülüyor…';

  @override
  String stabilizerHudBody(String dns) {
    return 'DNS $dns';
  }

  @override
  String get stabilizerActionStop => 'Durdur';

  @override
  String get callHealthTitle => 'Görüşme hazırlık & kalite testi';

  @override
  String get callHealthSubtitle =>
      'VoIP ve görüntülü görüşmeler için ITU-T G.107 MOS skoru, gecikme, jitter ve NAT tipini değerlendirir.';

  @override
  String get callHealthRunTest => 'Görüşme kalitesini test et';

  @override
  String get callHealthTesting => 'STUN & medya yolu test ediliyor...';

  @override
  String get callHealthRatingExcellent => 'Mükemmel HD kalite';

  @override
  String get callHealthRatingGood => 'İyi görüşme kalitesi';

  @override
  String get callHealthRatingFair => 'Orta kalite (ara sıra dalgalanma)';

  @override
  String get callHealthRatingPoor => 'Zayıf kalite (robotik ses / donma)';

  @override
  String get callHealthRatingBad => 'Kötü (kopmalar / yetersiz)';

  @override
  String get callHealthNatType => 'NAT türü';

  @override
  String get callHealthNatOpen => 'Açık internet (doğrudan)';

  @override
  String get callHealthNatCone => 'Koni NAT (P2P uyumlu)';

  @override
  String get callHealthNatSymmetric => 'Simetrik NAT (röle / TURN gerekebilir)';

  @override
  String get callHealthNatBlocked => 'UDP engelli (güvenlik duvarı)';

  @override
  String get bgBatteryHint =>
      'Bildirimler gecikiyorsa: açılan sayfada Pil\'e gir, kısıtlamayı kaldır.';

  @override
  String get bgBatteryOpen => 'Ayarı aç';

  @override
  String get backgroundMonitoringNotifWarning =>
      'Bildirimler kapalı — arka plan izleme çalışacak ancak uyarılar görünmeyecek. Sistem ayarlarından bildirimleri aç.';

  @override
  String get monitorChannelName => 'Ağ nöbetçisi uyarıları';

  @override
  String get monitorChannelDesc =>
      'Periyodik arka plan Wi-Fi denetiminden gelen uyarılar.';

  @override
  String get monitorBssidChangedTitle => 'Tanınmayan erişim noktası';

  @override
  String get monitorBssidChangedBody =>
      'Cihazın bu ağda daha önce görmediği bir erişim noktasına bağlandı. Yeni bir modem veya mesh cihazı eklemediysen Torcav\'da kontrol et.';

  @override
  String get monitorEnvironmentChangedTitle => 'Wi-Fi ortamı değişti';

  @override
  String monitorEnvironmentChangedBody(String from, String to) {
    return 'Yakındaki ağ sayısı $from → $to oldu. İncelemek için Torcav\'ı aç.';
  }

  @override
  String get lanDiscoveryTitle => 'LAN cihazları tespit edildi';

  @override
  String get lanDiscoveryRecommendation =>
      'Yerel ağındaki tüm cihazları tanıdığından emin ol.';

  @override
  String get gatewayPortsExposedTitle => 'Ağ geçidi portları açık';

  @override
  String get gatewayPortsExposedRecommendation =>
      'Ağ geçidi yönlendiricisindeki gereksiz servisleri devre dışı bırak ve güçlü şifreler kullandığından emin ol.';

  @override
  String get openServiceDetectedTitle => 'Açık servis tespit edildi';

  @override
  String get openServiceDetectedRecommendation =>
      'Bu servisin erişilebilir olmasının amaçlandığından emin ol.';

  @override
  String lanDeviceDiscoveredTitle(String name) {
    return 'LAN Cihazı: $name';
  }

  @override
  String get lanDeviceDiscoveredRecommendation =>
      'Bu cihazın sana ait olduğunu doğrula. Kötü niyetli cihazlar genellikle LAN içinde gizlenir.';

  @override
  String get rule_arp_spoofing_title => 'ARP spoofing tespit edildi';

  @override
  String get rule_arp_spoofing_desc =>
      'Birden fazla MAC adresi aynı IP adresini sahipleniyor. Bir saldırgan trafiğini kesiyor olabilir.';

  @override
  String get rule_arp_spoofing_rec =>
      'Derhal farklı bir ağa geç veya bir VPN kullan.';

  @override
  String get rule_dns_hijacking_title => 'DNS ele geçirme tespit edildi';

  @override
  String get rule_dns_hijacking_desc =>
      'DNS sorguların beklenmedik bir sunucuya yönlendiriliyor. Bu, bir saldırganın hangi web sitelerini ziyaret ettiğini kontrol etmesine olanak tanır.';

  @override
  String get rule_dns_hijacking_rec =>
      'Derhal bir VPNe geç. DNS sorgularına müdahale ediliyor.';

  @override
  String get rule_dns_check_unavailable_title => 'DNS kontrolü çalıştırılamadı';

  @override
  String get rule_dns_check_unavailable_desc =>
      'DNS bütünlük testi tamamlanamadı; bu ağ DNS ele geçirme açısından kontrol edilmedi. Bu, ağınla ilgili bir bulgu değil — bakamadığımız anlamına geliyor.';

  @override
  String get rule_dns_check_unavailable_rec =>
      'Bağlantın kararlı hale gelince taramayı yeniden çalıştır.';

  @override
  String channelWithRating(int channel, String rating) {
    return 'kanal $channel ($rating/10)';
  }

  @override
  String lanDiscoveryEvidence(String devices) {
    return 'Tespit edilen: $devices';
  }

  @override
  String gatewayPortsExposedEvidence(String ports) {
    return 'Açık Portlar: $ports';
  }

  @override
  String openServiceDetectedEvidence(String ip, int port, String service) {
    return 'Hedef: $ip, Port: $port, Servis: $service';
  }

  @override
  String lanDeviceDiscoveredEvidence(String ip, String mac, String vendor) {
    return 'IP: $ip, MAC: $mac, Satıcı: $vendor';
  }

  @override
  String evidenceNoEncryption(String network) {
    return 'Erişim noktası $network için şifreleme sunmuyor.';
  }

  @override
  String lanDiscoveryDesc(int count) {
    return 'Aktif tarama bu ağda $count cihaz belirledi.';
  }

  @override
  String gatewayPortsExposedDesc(String ip) {
    return 'Host $ip, savunmasız olabilecek açık portlara sahip.';
  }

  @override
  String openServiceDetectedDesc(String ip, String service, int port) {
    return 'Host $ip, $port portunda $service çalıştırıyor.';
  }

  @override
  String get genericErrorMessage => 'Bir hata oluştu.';

  @override
  String get networkErrorMessage => 'Ağ hatası — bağlantını kontrol et.';

  @override
  String get permissionDeniedMessage => 'İzin reddedildi.';

  @override
  String get storageErrorMessage => 'Depolama hatası.';

  @override
  String get securityErrorMessage => 'Güvenlik kontrolü başarısız.';

  @override
  String get hardenRouterTaskTitle => 'Yönlendiriciyi güçlendir';

  @override
  String get hardenRouterTaskDesc =>
      'Yönlendiricini yaygın güvenlik açıklarına karşı güvenceye al.';

  @override
  String get enableWpa3TaskTitle => 'WPA3\'ü etkinleştir';

  @override
  String get enableWpa3TaskDesc => 'Daha güçlü şifreleme için WPA3\'e yükselt.';

  @override
  String get disableWpsTaskTitle => 'WPS\'i devre dışı bırak';

  @override
  String get disableWpsTaskDesc =>
      'Kaba kuvvet PIN saldırılarını önlemek için WPS\'i devre dışı bırak.';

  @override
  String get changeDefaultPasswordsTaskTitle => 'Varsayılan şifreleri değiştir';

  @override
  String get changeDefaultPasswordsTaskDesc =>
      'Varsayılan yönetici kimlik bilgilerini değiştir.';

  @override
  String get runSpeedTestTaskTitle => 'Hız testi çalıştır';

  @override
  String get runSpeedTestTaskDesc =>
      'Ödediğin hızı alıp almadığını kontrol et.';

  @override
  String get optimizeChannelTaskTitle => 'WiFi kanalını optimize et';

  @override
  String get optimizeChannelTaskDesc =>
      'Daha az sıkışık bir WiFi kanalına geçiş yap.';

  @override
  String get lanViewListLabel => 'Liste';

  @override
  String get lanViewMapLabel => 'Harita';

  @override
  String get speedHubTitle => 'Hız';

  @override
  String get breachMonitorTitle => 'Sızıntı monitörü';

  @override
  String get breachMonitorSubtitle => 'Bir parola sızmış mı kontrol et';

  @override
  String get breachInputLabel => 'Kontrol edilecek parola';

  @override
  String get breachCheckButton => 'Parolayı kontrol et';

  @override
  String get breachCheckingButton => 'Kontrol ediliyor...';

  @override
  String get breachResultSafeTitle => 'Bulunamadı';

  @override
  String get breachResultCompromisedTitle => 'Ele geçirilmiş';

  @override
  String get breachResultSafe =>
      'Bu parola bilinen hiçbir veri sızıntısında bulunamadı. Bu, güçlü olduğunu garanti etmez — uzun ve benzersiz parolalar seç.';

  @override
  String breachResultCompromised(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bu parola, bilinen $countString sızıntı kaydında görünüyor. Her yerde kullanmayı bırak ve hemen değiştir.';
  }

  @override
  String get breachAdvice =>
      'Benzersiz bir parolayla değiştir ve etkilenen hesaplarda iki adımlı doğrulamayı etkinleştir.';

  @override
  String get breachError =>
      'Sızıntı kontrolü başarısız. Bağlantını kontrol edip tekrar dene.';

  @override
  String get breachPrivacyNote =>
      'Yalnızca 5 karakterlik hash öneki gönderilir. Parolan bu cihazdan asla çıkmaz.';

  @override
  String get breachWhatTitle => 'Bu nedir?';

  @override
  String get breachWhatBody =>
      'Yıllar içinde sayısız web sitesi saldırıya uğradı; milyarlarca parola çalınarak internete sızdırıldı. Saldırganlar bu hazır listeleri kullanarak hesapları ele geçiriyor. Bu araç, kullandığın bir parolanın o sızıntı listelerinde olup olmadığını söyler. Listedeyse, o parola artık güvenli değildir ve değiştirilmelidir.';

  @override
  String get breachHowTitle => 'Nasıl çalışıyor?';

  @override
  String get breachStep1 =>
      'Girdiğin parola bu cihazda geri döndürülemez bir parmak izine (SHA-1 özeti) çevrilir.';

  @override
  String get breachStep2 =>
      'Bu parmak izinin yalnızca ilk 5 karakteri \'Have I Been Pwned\' servisine gönderilir. Servis, o 5 karakterle başlayan binlerce olası parmak izini geri yollar.';

  @override
  String get breachStep3 =>
      'Hangi parmak izinin senin parolana ait olduğu tamamen bu cihazda karşılaştırılır. Servis, hangi parolayı sorduğunu asla öğrenemez.';

  @override
  String get breachSafetyTitle => 'Parolanı neden güvenle girebilirsin';

  @override
  String get breachSafety1 =>
      'Parolanın kendisi cihazından asla çıkmaz — internete yalnızca 5 karakterlik bir parmak izi öneki gider.';

  @override
  String get breachSafety2 =>
      'Bu 5 karakterlik önek binlerce farklı parolayla ortaktır; ne kimliğini ne de parolanı ele verir (k-anonimlik).';

  @override
  String get breachSafety3 =>
      'Parola hiçbir yere kaydedilmez, kayıt altına alınmaz ve kontrol biter bitmez ekrandan silinir.';

  @override
  String get breachTransparencyLabel => 'İnternete gönderilen tek şey';

  @override
  String get breachTransparencyEmpty =>
      'Bir parola yaz; gönderilecek 5 karakter burada canlı olarak görünecek.';

  @override
  String get breachTransparencyHint =>
      'Bu 5 karakter, parolanın parmak izinin yalnızca başlangıcıdır — parola bunlardan geri elde edilemez.';

  @override
  String get dnsInfoDohTitle => 'DNS over HTTPS (DoH)';

  @override
  String get dnsInfoDohDesc =>
      'DoH, DNS sorgularını sıradan HTTPS trafiği içinde şifreler. \'Erişilebilir\' yalnızca bu ağın DoH\'a izin verdiğini gösterir; telefonun onu kullandığını göstermez. Telefonun sorgularını şifrelemek için Android ayarlarındaki Özel DNS\'i aç.';

  @override
  String get dnsInfoDotTitle => 'DNS over TLS (DoT)';

  @override
  String get dnsInfoDotDesc =>
      'DoT da DNS sorgularını şifreler, ancak bunu 853 portu üzerinden ayrı bir şifreli kanaldan yapar. Amaç aynıdır: DNS sorgularının gizliliği. Bazı ağlar 853 portunu engeller — o zaman \'Engelli\' görürsün ve cihazın şifresiz DNS\'e geri düşebilir.';

  @override
  String get dashSsidHidden => 'Ağ adı gizli';

  @override
  String get dashConnDetailCopyHint => 'Kopyalamak için bir değere dokun';

  @override
  String dashValueCopied(String label) {
    return '$label kopyalandı';
  }

  @override
  String get planSpeedEnterCta => 'Paketimin hızını gir';

  @override
  String get planSpeedSheetHint =>
      'İnternet paketinin indirme hızı. Faturanda ya da operatörünün uygulamasında yazar.';

  @override
  String get planSpeedPlanLabel => 'Taahhüt';

  @override
  String get planSpeedMeasuredLabel => 'Ortalama';

  @override
  String planSpeedPercentOfPlan(int percent) {
    return 'taahhüde göre %$percent';
  }

  @override
  String get ispEvidenceTitle => 'Torcav — internet hızı kanıt raporu';

  @override
  String get ispEvidenceGeneratedAt => 'Oluşturulma';

  @override
  String get ispEvidenceBest => 'En iyi ölçüm';

  @override
  String get ispEvidenceSamples => 'Ölçümler';

  @override
  String get ispEvidenceDisclaimer =>
      'Not: Ölçümler bu telefonda Torcav ile, ev Wi-Fi\'ı üzerinden alınmıştır. Tek tek sonuçlar günün saatine ve ev içi Wi-Fi koşullarına göre değişir. Bu rapor ölçülen hızı belgeler; hukuki bir sonucu garanti etmez.';

  @override
  String get scheduledSpeedTestLabel => 'Günde iki kez hız ölç';

  @override
  String get scheduledSpeedTestDesc =>
      'Yalnız Wi-Fi\'da, ölçüm başına en fazla 100 MB. Mobil veri kullanmaz.';

  @override
  String get reviewLanDevicesTaskTitle => 'Ağındaki cihazları gözden geçir';

  @override
  String get reviewLanDevicesTaskDesc =>
      'LAN listesini aç; her cihazı ve dışa açık her servisi tanıdığından emin ol.';

  @override
  String get reviewTrustedNetworkTaskTitle =>
      'Bu güvenilir ağı yeniden kontrol et';

  @override
  String get reviewTrustedNetworkTaskDesc =>
      'Güvendiğinden bu yana parmak izi değişti. Hâlâ sandığın ağ olduğunu doğrula.';

  @override
  String get leaveNetworkTaskTitle => 'Bu ağdan ayrıl';

  @override
  String get leaveNetworkTaskDesc =>
      'Buradaki trafik dinleniyor olabilir. Bunu düzelten bir modem ayarı yok — bağlantıyı kes, mobil veriyi veya güvendiğin bir ağı kullan.';

  @override
  String get showPasswordTooltip => 'Parolayı göster';

  @override
  String get hidePasswordTooltip => 'Parolayı gizle';

  @override
  String get placementNoSurvey => 'Bu yürüyüşte ölçüm yok';

  @override
  String get placementGoodCoverage => 'Dolaştığın yerler iyi çekiyor';

  @override
  String get placementGoodCoverageDetail => 'Modemi taşımana gerek yok.';

  @override
  String get placementRelocate => 'Modemi zayıf yere yaklaştır';

  @override
  String get placementRelocateDetail =>
      'Zayıf noktalar bir arada. Modemi oraya doğru yarı yola kadar taşı; televizyon, mikrodalga ve buzdolabından uzak tut.';

  @override
  String get placementAddMesh => 'Modemi taşımak yetmez';

  @override
  String get placementAddMeshDetail =>
      'Zayıf noktalar birkaç yere dağılmış. Modem ile zayıf yerlerin arasına bir mesh cihazı koy.';

  @override
  String placementDeadZoneCount(int dead, int total) {
    return 'Ölçülen $total noktanın $dead tanesi zayıf';
  }

  @override
  String get healthReportTitle => 'Ev ağı sağlığı';

  @override
  String get healthDialWifi => 'Wi-Fi';

  @override
  String get healthDialSecurity => 'Güvenlik';

  @override
  String get healthDialInternet => 'İnternet';

  @override
  String get healthDialLan => 'Ağdaki cihazlar';

  @override
  String get healthHeadlineGreat => 'Ev ağın iyi durumda.';

  @override
  String healthHeadlineFocus(String dial) {
    return 'Odaklanman gereken alan: $dial.';
  }

  @override
  String healthHeadlineAttention(String dial) {
    return 'Önce şuna bak: $dial.';
  }

  @override
  String get healthActionMonthlyRecheck =>
      'Bu raporu ayda bir tekrarla ki bir şey bozulursa fark edesin.';

  @override
  String get healthActionWifi =>
      'Modemi daha yükseğe ve büyük metal eşyalardan uzağa taşı, ya da sinyalin düştüğü yere mesh ünitesi ekle.';

  @override
  String get healthActionSecurity =>
      'Durum ekranında Güvenlik satırına dokun; ne yapacağını adım adım anlatırım.';

  @override
  String get healthActionInternet =>
      'Durum ekranında yenile düğmesine dokun; yavaşlığın nedenini bulayım.';

  @override
  String healthActionLanRisky(String ip, String vendor) {
    return '$ip adresindeki cihaz ($vendor) riskli görünüyor. Cihazlar sekmesinde ona dokun, nedenini yazdım.';
  }

  @override
  String get healthActionLanCaution =>
      'Birkaç cihazda dışarıya açık bir kapı var. Hangisi olduğunu Cihazlar sekmesinde görürsün.';

  @override
  String get healthActionShare =>
      'Ağı başkası yönetiyorsa bu özeti ona gönder.';

  @override
  String get healthReportShare => 'Özeti gönder';

  @override
  String get healthReportEmpty =>
      'Önce bir Wi-Fi taraması yap — sağlık raporu diğer araçların ölçtüklerinden üretiliyor.';

  @override
  String a11ySignalTrend(int quality, int count, int rssi) {
    return 'yüzde $quality kalite, son $count örnek, en son $rssi dBm';
  }

  @override
  String get a11ySignalTrendUnknown => 'henüz sinyal okuması yok';

  @override
  String a11yScoreTrend(int score, int count) {
    return 'en son 100 üzerinden $score, $count kayıt';
  }

  @override
  String get a11yScoreTrendEmpty => 'henüz geçmiş yok';

  @override
  String a11yChannelBars(int count, int channel, String rating) {
    return '$count kanal değerlendirildi, en iyisi 10 üzerinden $rating ile kanal $channel';
  }

  @override
  String get a11yChannelBarsEmpty => 'henüz kanal değerlendirmesi yok';

  @override
  String a11yThreatEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count güvenlik olayı',
      one: '1 güvenlik olayı',
      zero: 'yakın zamanda güvenlik olayı yok',
    );
    return '$_temp0';
  }

  @override
  String a11ySpeedSnapshot(String down, String up) {
    return 'indirme $down megabit, yükleme $up megabit';
  }

  @override
  String get a11ySpeedSnapshotEmpty => 'henüz hız testi yok';

  @override
  String a11ySpectrumChart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bu bantta $count ağ',
      one: 'bu bantta 1 ağ',
      zero: 'bu bantta görünür ağ yok',
    );
    return '$_temp0, kanal ve genişliğe göre çizildi';
  }

  @override
  String a11yHourlyChart(int count, int channels) {
    return 'Saate göre kanal kalitesi: $channels kanalda $count örnek';
  }

  @override
  String get a11yHourlyChartEmpty => 'henüz saatlik geçmiş yok';

  @override
  String a11yChannelHistoryChart(int count, int channels) {
    return 'Kanal kalitesi geçmişi: $channels kanalda $count örnek';
  }

  @override
  String a11yCoverageMap(int count, int weak) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ölçüm',
      one: '1 ölçüm',
      zero: 'henüz ölçüm yok',
    );
    return 'Kapsama haritası: $_temp0, bunların $weak tanesi zayıf';
  }

  @override
  String get failureGeneric => 'Bir şeyler ters gitti. Tekrar dene.';

  @override
  String get failureHostnameNotFound =>
      'Bu cihaz bir ana bilgisayar adı yayınlamıyor.';

  @override
  String get failureOsUnknown =>
      'Açık portlardan işletim sistemi belirlenemedi.';

  @override
  String get failureNetworkNotFound => 'O ağ artık menzilde değil.';

  @override
  String get failureLocationPermission =>
      'Android\'de Wi-Fi taraması konum izni gerektiriyor. Sistem ayarlarından ver ve tekrar dene.';

  @override
  String get failureScanUnavailable =>
      'Tarama sonuçları okunamadı. Sistem ayarlarından Konum\'un açık olduğunu kontrol et.';

  @override
  String get failureNoNetworksFound =>
      'Wi-Fi ağı bulunamadı. Wi-Fi ve Konum\'un ikisinin de açık olduğunu kontrol et.';

  @override
  String get failureScanConsentRequired =>
      'Ağını taramak önce onayını gerektiriyor.';

  @override
  String get failureScanTargetTooLarge =>
      'Bu aralık taranamayacak kadar geniş. /24 veya daha küçük bir alt ağda kal.';

  @override
  String get failureDeepScanBlocked =>
      'Sıkı Güvenlik Modu açıkken derin tarama kapalıdır.';

  @override
  String get failureScanTargetNotLocal =>
      'Bu cihaz yerel ağının dışında; Torcav onu taramaz.';

  @override
  String get dataCatWifiScanHistory => 'Wi-Fi tarama geçmişi';

  @override
  String get dataCatSpeedTests => 'Hız testi sonuçları';

  @override
  String get dataCatDiagnoses => 'Teşhis geçmişi';

  @override
  String get categoryDiagnosisHistory => 'Teşhis geçmişi';

  @override
  String get dataCatSecurityEvents => 'Güvenlik olayları';

  @override
  String get dataCatKnownNetworks => 'Bilinen ve güvenilen ağlar';

  @override
  String get dataCatChannelRatings => 'Kanal değerlendirme geçmişi';

  @override
  String get dataCatHeatmapSessions => 'Isı haritası oturumları';

  @override
  String get dataCatLanScan => 'LAN taraması (son)';

  @override
  String get dataCatDeviceLabels => 'Cihaz etiketi değişiklikleri';

  @override
  String get dataCatPinnedNetworks => 'Sabitlenen ağlar';

  @override
  String get dataCatScoreHistory => 'Güvenlik puanı geçmişi';

  @override
  String get dataCatNetworkContexts => 'Ağ bağlamı değişiklikleri';

  @override
  String get dataCatRouterHardening => 'Modem sıkılaştırma ilerlemesi';

  @override
  String get risksBullet7 =>
      'Özel DNS (katı mod) açıksa Hızlı DNS başlamaz: Android ikisini birlikte çalıştıramaz ve hiçbir uygulama adres bulamaz. Çalışırken Özel DNS açılırsa Hızlı DNS kendini kapatır.';

  @override
  String get callHealthAdviceSymmetricNat =>
      'Ağın (modemin ya da operatörün) simetrik NAT kullanıyor; görüşmeler aracı sunucudan geçebilir. Görüşmede sorun yaşarsan mobil veriyle dene.';

  @override
  String get callHealthAdviceJitter =>
      'Görüşme kalitesini dalgalanma ya da yanıtsız istekler sınırlıyor. Wi-Fi\'daysan modeme yaklaş, mümkünse 5 GHz kullan; görüşme sırasında büyük indirmeleri duraklat.';

  @override
  String get storageEphemeralNotice =>
      'Güvenli depolama açılamadı; bu oturumda değiştirdiğin ayarlar kaydedilmeyecek. Önceki verilerin yerinde; telefonu yeniden başlatmak genellikle sorunu çözer.';

  @override
  String get deviceNicknameAdd => 'Bu cihaza ad ver';

  @override
  String get deviceNicknameEdit => 'Adı değiştir';

  @override
  String get deviceNicknameDialogTitle => 'Cihaz adı';

  @override
  String get deviceNicknameHint => 'ör. Ayşe\'nin tableti';

  @override
  String get deviceNicknameClear => 'Adı kaldır';

  @override
  String get wifiShareTitle => 'Wi-Fi\'ı paylaş';

  @override
  String get wifiShareIntro =>
      'Ağın için bir QR kodu oluştur. Misafirler telefon kamerasını tutup tek dokunuşla bağlanır.';

  @override
  String get wifiShareSsidLabel => 'Ağ adı (SSID)';

  @override
  String get wifiShareSecurityLabel => 'Güvenlik';

  @override
  String get wifiShareSecurityWpa => 'WPA / WPA2 / WPA3';

  @override
  String get wifiShareSecurityWep => 'WEP (eskimiş)';

  @override
  String get wifiShareSecurityOpen => 'Açık (parolasız)';

  @override
  String get wifiSharePasswordLabel => 'Wi-Fi parolası';

  @override
  String get wifiShareTogglePassword => 'Parolayı göster/gizle';

  @override
  String get wifiShareHiddenLabel => 'Gizli ağ';

  @override
  String get wifiShareMissingSsid => 'Kodu oluşturmak için ağ adını gir.';

  @override
  String get wifiSharePasswordShort => 'Wi-Fi parolaları en az 8 karakterdir.';

  @override
  String get wifiSharePasswordLong =>
      'Wi-Fi parolaları en fazla 64 karakterdir.';

  @override
  String get wifiShareScanHint =>
      'Misafirin telefonunda kamerayı açıp koda doğru tut.';

  @override
  String get wifiShareButton => 'Kodu paylaş';

  @override
  String wifiShareMessage(String ssid) {
    return '\"$ssid\" ağına bağlanmak için tara';
  }

  @override
  String get wifiSharePrivacyNote =>
      'Parola Torcav tarafından hiçbir yere kaydedilmez veya gönderilmez. Kodu ya da görüntüsünü alan herkesin ağına bağlanabileceğini unutma.';

  @override
  String get statusLevelGood => 'İyi';

  @override
  String get statusLevelAttention => 'Dikkat';

  @override
  String get statusLevelProblem => 'Sorun';

  @override
  String get statusLevelUnknown => 'Bilinmiyor';

  @override
  String get statusTitleHealthy => 'Bağlantın iyi';

  @override
  String get statusTitleDisconnected => 'Wi-Fi\'a bağlı değilsin';

  @override
  String get statusBodyDisconnected =>
      'Bir Wi-Fi ağına bağlandığında durumu burada göreceksin.';

  @override
  String get statusTitleWeakSignal => 'Wi-Fi sinyalin zayıf';

  @override
  String get statusTitleCrowdedChannel => 'Modeminin kanalı kalabalık';

  @override
  String get statusTitleBufferbloat => 'Yoğunken bağlantın takılıyor';

  @override
  String get statusTitleIspSlow => 'Hattın yavaş';

  @override
  String get statusTitleSlowDns => 'Sayfalar geç açılıyor';

  @override
  String get statusCauseHealthy => 'Sinyalin ve bağlantın şu an iyi görünüyor.';

  @override
  String get statusCauseWeakSignal =>
      'Telefonun modemden uzak ya da arada çok duvar var.';

  @override
  String get statusCauseCrowdedChannel =>
      'Çevrendeki ağlar aynı kanalı paylaşıyor; bu hızını düşürür.';

  @override
  String get statusCauseBufferbloat =>
      'Bir şey inerken görüntülü aramalar ve oyunlar gecikiyor.';

  @override
  String get statusCauseIspSlow =>
      'Wi-Fi\'ın sağlıklı; yavaşlık operatör tarafında görünüyor.';

  @override
  String get statusCauseSlowDns =>
      'İnternet adreslerini bulmak (DNS) uzun sürüyor.';

  @override
  String get statusSpeedTestCta => 'Hız testi yap';

  @override
  String statusOtherIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count küçük sorun daha',
      one: '+1 küçük sorun daha',
    );
    return '$_temp0';
  }

  @override
  String get statusHideOtherIssues => 'Küçük sorunları gizle';

  @override
  String get statusRevealSsid => 'Ağ adını görmek için izin ver';

  @override
  String get tileSpeed => 'Hız';

  @override
  String get tileSecurity => 'Güvenlik';

  @override
  String get signalStrong => 'Güçlü';

  @override
  String get signalFair => 'Orta';

  @override
  String get signalWeak => 'Zayıf';

  @override
  String get signalCaptionFair => 'Ara sıra yavaşlayabilir';

  @override
  String get signalCaptionWeak => 'Hız düşebilir';

  @override
  String get speedNotMeasured => 'Ölçülmedi';

  @override
  String securityCaptionAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uyarı',
      one: '1 uyarı',
    );
    return '$_temp0';
  }

  @override
  String get securityCaptionModerate => 'Güçlendirilebilir';

  @override
  String get securityCaptionAtRisk => 'Koruma zayıf';

  @override
  String get connCompareBasis =>
      'Karşılaştırma sinyal gücüne göre; hız ölçümü değil.';

  @override
  String get fixGuideTitleWeakSignal => 'Sinyali güçlendir';

  @override
  String get fixGuideTitleCrowdedChannel => 'Kanalı değiştir';

  @override
  String get fixGuideTitleBufferbloat => 'Yoğunluktaki gecikmeyi azalt';

  @override
  String get fixGuideTitleIspSlow => 'Operatörüne bildir';

  @override
  String get fixGuideTitleSlowDns => 'DNS\'i hızlandır';

  @override
  String get fixOpenRouterPage => 'Modem sayfasını aç';

  @override
  String fixRecommendedChannel(int channel) {
    return 'Önerilen kanal: $channel';
  }

  @override
  String get fixOpenDnsOptimizer => 'Bu telefonda DNS\'i değiştir';

  @override
  String get fixOpenPlanReport => 'Raporu gör';

  @override
  String get fixOpenHeatmap => 'Zayıf odaları haritada bul';

  @override
  String get fixOpenHardening => 'Modem ayarları sihirbazı';

  @override
  String get fixOpenExpertTool => 'Uzman: ayrıntılı aracı aç';

  @override
  String get fixHandsOffNote =>
      'Torcav modemine dokunmaz; değişikliği sen yaparsın. Modem şifren uygulamaya girmez, sayfa kendi tarayıcında açılır.';

  @override
  String get fixRecheckCta => 'Yaptım, tekrar ölç';

  @override
  String get fixRecheckRunning => 'Tekrar ölçülüyor…';

  @override
  String get fixRecheckRunningBody =>
      'Değişikliğin işe yarayıp yaramadığını aynı testlerle kontrol ediyoruz.';

  @override
  String get fixRecheckFailed => 'Ölçüm tamamlanamadı.';

  @override
  String get fixResultFixed => 'Düzeldi';

  @override
  String get fixResultFixedBody => 'Bu sorun artık ölçümlerde görünmüyor.';

  @override
  String get fixResultImproved => 'Biraz iyileşti';

  @override
  String get fixResultImprovedBody =>
      'Sorun azaldı ama tamamen gitmedi. Kalan adımları da dene.';

  @override
  String get fixResultUnchanged => 'Hâlâ aynı';

  @override
  String get fixResultUnchangedBody =>
      'Ölçümler değişmedi. Ayarın kaydedildiğinden emin ol ya da bir sonraki adımı dene.';

  @override
  String fixNextCause(String cause) {
    return 'Sıradaki olası neden: $cause';
  }

  @override
  String get fixBefore => 'Önce';

  @override
  String get fixAfter => 'Şimdi';

  @override
  String get fixBackToStatus => 'Durum ekranına dön';

  @override
  String get fixTryAgain => 'Tekrar ölç';

  @override
  String get toolsNearbyNetworks => 'Çevredeki ağlar';

  @override
  String get settingsPlanSpeed => 'Paketimin hızı';

  @override
  String get settingsPlanSpeedNotSet => 'Eklenmedi';

  @override
  String get settingsAdvanced => 'Gelişmiş';

  @override
  String get onboardingIntroTitle => 'İnternetin neden yavaş, sana söyleyelim.';

  @override
  String get onboardingIntroBody =>
      'Teknik bilgi gerekmez. Torcav bakar, sebebi bulur, ne yapacağını gösterir.';

  @override
  String get onboardingPromisePlain => 'Sorunu sade dille söyler';

  @override
  String get onboardingPromiseSteps => 'Nasıl düzelteceğini adım adım gösterir';

  @override
  String get onboardingPromisePrivate =>
      'Verilerin bu telefonda kalır; hesap gerekmez';

  @override
  String get onboardingLocationWhyTitle =>
      'Ağının adını görmek için bir izin gerekiyor';

  @override
  String get onboardingLocationWhyBody =>
      'Android, Wi-Fi ağlarının adını uygulamalara yalnızca konum izniyle gösterir.';

  @override
  String get onboardingLocationPromise =>
      'Torcav konumunu okumaz ve kaydetmez; izin yalnızca ağ adlarını görmek için.';

  @override
  String get onboardingPlanTitle => 'İnternet paketin kaç Mbps?';

  @override
  String get onboardingPlanBody =>
      'Faturanda ya da operatörünün uygulamasında yazar. Ödediğin hızı alıp almadığını buna göre söyleriz.';

  @override
  String get onboardingPlanField => 'Paket hızı';

  @override
  String get onboardingPlanSkip => 'Bilmiyorum, sonra eklerim';

  @override
  String get onboardingAgreeTitle => 'Son bir adım';

  @override
  String get onboardingStart => 'Başla';

  @override
  String get onboardingContinue => 'Devam';

  @override
  String get statusTitleMobile => 'Mobil veri kullanıyorsun';

  @override
  String statusBodyMobile(String network) {
    return 'İnternetin $network üzerinden geliyor. Wi-Fi\'a bağlandığında ev ağının durumunu burada göreceksin.';
  }

  @override
  String get statusMobileNetworkFallback => 'mobil şebeke';

  @override
  String statusUpdatedAgo(String ago) {
    return 'Güncellendi: $ago';
  }

  @override
  String get bgWatchTitle => 'Uygulama kapalıyken';

  @override
  String bgWatchOutages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count internet kesintisi',
      one: '1 internet kesintisi',
    );
    return '$_temp0';
  }

  @override
  String bgWatchDnsFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DNS sorunu',
      one: '1 DNS sorunu',
    );
    return '$_temp0';
  }

  @override
  String bgWatchWeakSignal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez zayıf sinyal',
      one: '1 kez zayıf sinyal',
    );
    return '$_temp0';
  }

  @override
  String bgWatchAccessPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yabancı erişim noktası',
      one: '1 yabancı erişim noktası',
    );
    return '$_temp0';
  }

  @override
  String get bgWatchSheetTitle => 'Arka plan kontrolü — son 24 saat';

  @override
  String get bgWatchCheckNote =>
      'Kontroller Android\'in izin verdiği aralıklarla (yaklaşık 30 dk) yapılır; saatler kontrol anlarıdır, sorunun tam başlangıcı değil.';

  @override
  String get bgFindingInternetDown => 'Wi-Fi bağlıydı ama internet yoktu';

  @override
  String bgFindingInternetRestored(String since) {
    return 'İnternet geri geldi (sorun ilk $since kontrolünde görüldü)';
  }

  @override
  String get bgFindingDnsFailure => 'Modemin DNS\'i yanıt vermedi';

  @override
  String bgFindingDnsRestored(String since) {
    return 'DNS yeniden yanıt veriyor (sorun ilk $since kontrolünde görüldü)';
  }

  @override
  String bgFindingWeakSignal(int rssi) {
    return 'Wi-Fi sinyali zayıfladı ($rssi dBm)';
  }

  @override
  String get bgFindingUnfamiliarAp =>
      'Telefon bu ağda daha önce görülmemiş bir erişim noktasına bağlandı';

  @override
  String bgFindingEnvShift(int from, int to) {
    return 'Çevredeki ağ sayısı $from iken $to oldu';
  }

  @override
  String get monitorNoInternetTitle => 'Wi-Fi\'da internet yok';

  @override
  String get monitorNoInternetBody =>
      'Telefonun Wi-Fi\'a bağlı ama internete ulaşamıyor. Modemi yeniden başlatmak çoğu zaman işe yarar; ayrıntılar Torcav\'da.';

  @override
  String get monitorDnsFailureTitle => 'Modemin DNS\'i yanıt vermiyor';

  @override
  String get monitorDnsFailureBody =>
      'İnternete ulaşılıyor ama site adları çözülemiyor. Çözüm adımları için Torcav\'ı aç.';

  @override
  String bgLastCheck(String ago) {
    return 'Son kontrol: $ago';
  }

  @override
  String get bgNeverRan => 'Henüz kontrol yapılmadı';

  @override
  String get bgStartFailed => 'Arka plan izleme başlatılamadı.';

  @override
  String get apWatchTitle => 'Erişim noktası takibi';

  @override
  String get apWatchOn =>
      'Açık — ağına tanımadığı bir erişim noktası katılırsa haber verir.';

  @override
  String get apWatchOff =>
      'Konum izninin “Her zaman izin ver” olması gerekir; yoksa Android erişim noktalarını arka plan kontrolünden gizler.';

  @override
  String get apWatchGrant => 'İzin ver';

  @override
  String get apWatchDisclosureTitle => 'Arka planda konum';

  @override
  String get apWatchDisclosureDesc =>
      'Android, arka planda hangi Wi-Fi erişim noktasına bağlı olduğunu yalnızca konuma her zaman izin verilirse gösterir. Torcav bunu sadece tanımadığı bir erişim noktasını fark etmek için kullanır; konumun kaydedilmez ve cihazdan çıkmaz.';

  @override
  String get apWatchSettingsHint => 'Açılan ekranda “Her zaman izin ver”i seç.';

  @override
  String get signalGraphScanNote =>
      'Diğer ağların sinyali yalnızca Wi-Fi taramasıyla okunabilir; Android buna 2 dakikada 4 kez izin verir, grafik de bu hızda ilerler.';

  @override
  String sdMetricIspPlan(String download, String pct, String plan) {
    return '$download Mbps — $plan Mbps pakete göre %$pct';
  }

  @override
  String sdThresholdIspPlan(String healthy) {
    return 'Sağlıklı: pakete göre ≥ %$healthy';
  }

  @override
  String sdMetricWifiLink(String link, String plan) {
    return 'Wi-Fi bağlantı hızı: $link Mbps · paket: $plan Mbps';
  }

  @override
  String sdThresholdWifiLink(String needed) {
    return 'Bu paket için ≥ $needed Mbps bağlantı hızı gerekir';
  }

  @override
  String get primaryCauseWifiLinkLimitedTitle =>
      'Wi-Fi bağlantısı hızı sınırlıyor';

  @override
  String get primaryCauseWifiLinkLimitedDesc =>
      'Telefonunun modemle Wi-Fi bağlantısı paketini taşıyacak kadar hızlı değil. Hat iyi olabilir; darboğaz Wi-Fi bağlantısında.';

  @override
  String get statusTitleWifiLinkLimited => 'Wi-Fi\'ın paketinden yavaş';

  @override
  String get statusCauseWifiLinkLimited =>
      'Hat iyi görünüyor; telefonunun Wi-Fi bağlantısı tam hızı taşıyamıyor.';

  @override
  String get fixGuideTitleWifiLinkLimited => 'Wi-Fi bağlantısını hızlandır';

  @override
  String get categoryWifiLink => 'Wi-Fi bağlantısı';

  @override
  String get sdWifiLinkLimitedWhatIs =>
      'Bağlantı hızı, telefonunla modemin havada anlaştığı hızdır. Gerçek indirmeler bunun ancak %60 kadarına ulaşır; 72 Mbps\'lik bir bağlantı en fazla ~45 Mbps verir.';

  @override
  String get sdWifiLinkLimitedWhyItMatters =>
      'Bağlantı hızı paketinin gerektirdiğinin altındaysa darboğaz operatör değildir; şikayet etsen haklı olarak \"hattın normal\" cevabı gelir.';

  @override
  String get sdWifiLinkLimitedHowToFix1 =>
      'Modeminin 5 GHz ağı varsa (çoğu zaman aynı ad, sonunda \"5G\") ona bağlan; genellikle birkaç kat daha hızlıdır.';

  @override
  String get sdWifiLinkLimitedHowToFix2 =>
      'Modemin yanında tekrar ölç; hız belirgin artarsa sınır mesafe ya da duvarlardır.';

  @override
  String get sdWifiLinkLimitedHowToFix3 =>
      'Eski telefonlar ve yalnız 2,4 GHz destekleyen cihazlar Wi-Fi\'da yüksek paket hızlarına ulaşamaz; kablo ya da daha yeni bir cihaz gerekebilir.';

  @override
  String get sdWifiLinkLimitedHowToFix4 =>
      'Ancak modemin yanında ve 5 GHz\'te de yavaş kalırsa operatörüne bildir.';

  @override
  String sdWifiLinkLimitedEstimate(String max, String plan) {
    return 'Bu bağlantıyla en fazla ~$max Mbps alabilirsin; paketin $plan Mbps.';
  }

  @override
  String speedTestMobileDataBody(int megabytes) {
    return 'Mobil veridesin. Bir test yaklaşık $megabytes MB kullanır ve kotandan düşer. Wi-Fi\'da ücretsizdir.';
  }

  @override
  String downloadVsPlanTitle(String mbps, int pct) {
    return 'İndirme: $mbps Mbps — pakete göre %$pct';
  }

  @override
  String speedResultVsPlan(int pct, String plan) {
    return '$plan Mbps pakete göre %$pct';
  }

  @override
  String get statusCauseHealthyWithNote =>
      'Bağlantın iyi; aşağıda göz atman gereken bir konu var.';

  @override
  String get statusTitleOpenNetwork => 'Wi-Fi\'ının şifresi yok';

  @override
  String get statusCauseOpenNetwork =>
      'Bağlantın iyi; ama yakındaki herkes bu ağa katılabilir, bağlandığın siteleri ve HTTPS olmayan içeriği görebilir.';

  @override
  String get statusTitleOutdatedSecurity => 'Wi-Fi şifrelemen eski';

  @override
  String get statusCauseOutdatedSecurity =>
      'Bağlantın iyi; ama ağın kolay kırılan eski bir şifreleme (WEP/WPA) kullanıyor.';

  @override
  String get statusTitlePublicNetwork => 'Herkese açık bir ağdasın';

  @override
  String get statusCausePublicNetwork =>
      'Bu ağda başkaları bağlandığın siteleri ve HTTPS olmayan içeriği görebilir; bankacılık gibi işleri mobil veriye bırak.';

  @override
  String get statusTitleRouterRisk =>
      'Modeminde bir güvenlik ayarı düzeltilmeli';

  @override
  String get statusCauseRouterRisk =>
      'Bağlantın iyi; güvenlik kontrolü modem ayarlarında bir sorun buldu.';

  @override
  String get secGuideOpenTitle => 'Ağına şifre koy';

  @override
  String get secGuideOutdatedTitle => 'Şifrelemeyi güncelle';

  @override
  String get secGuidePublicTitle => 'Açık ağda güvende kal';

  @override
  String get secGuideRouterTitle => 'Modem ayarını düzelt';

  @override
  String get secGuideRouterLogin =>
      'Modeminin yönetim sayfasını aç (aşağıdaki düğme). Giriş bilgileri genelde modemin altındaki etikette yazar.';

  @override
  String get secGuideOpen2 =>
      'Kablosuz (Wi-Fi) güvenlik ayarında WPA2-Kişisel ya da WPA3\'ü seç ve en az 12 karakterlik bir şifre belirle.';

  @override
  String get secGuideReconnect =>
      'Kaydet. Cihazların yeni şifreyle yeniden bağlanır; sonra burada tekrar kontrol et.';

  @override
  String get secGuideOutdated2 =>
      'Güvenlik türünü WEP ya da WPA\'dan WPA2-Kişisel (AES) veya WPA3\'e çevir.';

  @override
  String get secGuideOutdated3 =>
      'Bu seçenek yoksa modemin çok eski olabilir; operatöründen yenisini iste.';

  @override
  String get secGuidePublic1 =>
      'Bankacılık, ödeme ve şifre değişikliğini mobil veriye ya da güvendiğin bir ağa bırak.';

  @override
  String get secGuidePublic2 =>
      'Adres çubuğunda kilit simgesi olmayan sitelere şifre girme.';

  @override
  String get secGuidePublic3 =>
      'Telefonun bu ağa kendiliğinden bağlanmasın: Wi-Fi ayarlarında bu ağ için \"Otomatik bağlan\"ı kapat.';

  @override
  String get secGuideRouter2 =>
      'Güvenlik kontrolünün işaretlediği ayarı değiştir (örneğin WPS\'i kapat). Hangisi olduğu güvenlik merkezinde yazar.';

  @override
  String get secGuideDoneRecheck => 'Yaptım, tekrar kontrol et';

  @override
  String get secGuideOpenSecurity => 'Tüm güvenlik kontrollerini gör';

  @override
  String get statusWhatToDoCta => 'Ne yapabilirim?';

  @override
  String get secGuideGotIt => 'Anladım';

  @override
  String get secGuideThisIsHome => 'Bu benim ev ağım';

  @override
  String get ispEvidenceSpread => 'En düşük / ortanca / en yüksek';

  @override
  String get ispEvidenceEvening => 'Akşam (19:00–24:00)';

  @override
  String get ispEvidenceDaytime => 'Günün geri kalanı';

  @override
  String ispEvidenceTestsCount(int count) {
    return '$count ölçüm';
  }

  @override
  String get ispEvidenceServer =>
      'Ölçüm sunucusu: Cloudflare (speed.cloudflare.com), Torcav uygulamasıyla. Bu resmi bir ölçüm değildir.';

  @override
  String get ispEvidenceNextStepsHeader => 'Ne yapabilirsin';

  @override
  String get ispEvidenceStepIsp =>
      'Bu raporla operatörünün müşteri hizmetlerine başvur ve bir kayıt (arıza/şikayet) numarası al.';

  @override
  String get ispEvidenceStepBtkTest =>
      'Aynı adresten BTK\'nın resmi Hız Testi uygulamasıyla da ölç ve sonucu sakla; mümkünse modeme kabloyla bağlıyken.';

  @override
  String get ispEvidenceStepEscalate =>
      'Çözülmezse BTK\'ya (e-Devlet üzerinden) şikayet edebilir, ücret uyuşmazlıklarında Tüketici Hakem Heyeti\'ne başvurabilirsin.';

  @override
  String get ispEvidenceStepOfficialTest =>
      'Ülkenin iletişim kurumunun resmi bir hız testi varsa aynı adresten onunla da ölç ve sonucu sakla; mümkünse modeme kabloyla bağlıyken.';

  @override
  String get ispEvidenceStepRegulator =>
      'Çözülmezse ülkenin iletişim kurumuna ya da tüketici koruma kurumuna başvurabilirsin.';

  @override
  String get devicesIntroTitle => 'Wi-Fi\'ına kimlerin bağlı olduğunu gör';

  @override
  String get devicesIntroBody =>
      'Torcav ağında cevap veren cihazları listeler. Cihazlarda hiçbir şey değiştirilmez.';

  @override
  String get devicesIntroCta => 'Cihazları bul';

  @override
  String devicesOnNetworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaz bağlı',
      zero: 'Cihaz bulamadım',
    );
    return '$_temp0';
  }

  @override
  String get deviceThisPhone => 'Bu telefon';

  @override
  String get deviceRouter => 'Modem';

  @override
  String get securityCalmChecking => 'Kontrol ediliyor…';

  @override
  String get securityCalmSecure => 'Ağın korunuyor görünüyor';

  @override
  String get securityCalmAttention => 'Göz atman gereken birkaç konu var';

  @override
  String get securityCalmCritical =>
      'Düzeltilmesi gereken bir güvenlik sorunu var';

  @override
  String securityCalmSummary(int score, int alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      alerts,
      locale: localeName,
      other: '$alerts uyarı',
      zero: 'uyarı yok',
    );
    return 'Güvenlik puanı $score/100 · $_temp0';
  }

  @override
  String get reportsMaskIdentifiersTitle => 'Cihaz kimliklerini gizle';

  @override
  String get offerProbeTitle => 'Kanıtı otomatik toplayayım mı?';

  @override
  String get offerProbeBody =>
      'Günde iki kez, yalnız Wi-Fi\'dayken ölçer; mobil veri kullanmaz. Birkaç gün sonra operatörüne gösterebileceğin bir rapor olur.';

  @override
  String get offerWatchTitle => 'Uygulama kapalıyken de izleyeyim mi?';

  @override
  String get offerWatchBody =>
      'Torcav yaklaşık 30 dakikada bir internetin ve DNS\'in cevap verdiğini kontrol eder, kesilirse bildirim gönderir. Android pil için kontrolleri geciktirebilir.';

  @override
  String get offerTurnOn => 'Aç';

  @override
  String get measuredOnWifi => 'Wi-Fi';

  @override
  String measuredOnWifiNamed(String ssid) {
    return 'Wi-Fi · $ssid';
  }

  @override
  String get measuredOnMobile => 'Mobil veri';

  @override
  String measuredOnMobileNamed(String operator) {
    return 'Mobil veri · $operator';
  }

  @override
  String get measuredOnEthernet => 'Kablo';

  @override
  String get measuredOnUnknown => 'Bağlantı kaydedilmemiş';

  @override
  String speedMeasuredOnMobileNote(String where) {
    return '$where ile ölçüldü — ev internet paketinle karşılaştırılmaz.';
  }

  @override
  String speedMeasuredOnOtherNote(String where) {
    return '$where üzerinde ölçüldü — ev ağın değil, paketinle karşılaştırılmadı.';
  }

  @override
  String ispEvidenceMeasuredOn(String networks) {
    return 'Ölçüm yeri: $networks (ev Wi-Fi\'ı). Mobil veri ölçümleri bu rapora dahil değildir.';
  }

  @override
  String ispEvidenceWifiLink(int dbm, int linkMbps) {
    return 'Ölçümler sırasında Wi-Fi: ortanca sinyal $dbm dBm, bağlantı hızı $linkMbps Mbps.';
  }

  @override
  String get whatItDoesNotBullet4 =>
      'Engelli siteleri açmaz: DNS şifrelenmez, operatör engelleri aynen geçerlidir. Engelli bir adda tarayıcı, engel sayfası yerine birkaç saniye sonra \"bulunamadı\" hatası gösterir.';

  @override
  String get risksBullet8 =>
      'Cloudflare ve Quad9 yaklaşık konumunu iletmediği için bazı servisler (görüntülü görüşme, video) seni biraz daha uzak bir sunucuya yönlendirebilir; bu, bağlantı kurulurken birkaç on ms fark yaratabilir. Google ve OpenDNS bu bilgiyi iletir.';

  @override
  String get stabilizerLatencyRiseTitle => 'Gecikme yükseldi';

  @override
  String stabilizerLatencyRiseBody(String latency, String baseline) {
    return 'Gecikme $latency ms; bu ağda normali $baseline ms. Genellikle hat dolu demektir: büyük bir indirme, yedekleme ya da ağdaki başka cihazlar. Onları duraklatmak gecikmeyi düşürür.';
  }

  @override
  String get stabilizerHudOffline => 'bağlantı yok';

  @override
  String get stabilizerHudNoResponse => 'yanıt yok';

  @override
  String get stabilizerNoNetwork => 'Bağlantı yok';

  @override
  String get stabilizerNoResponse => 'Yanıt yok';

  @override
  String get stabilizerStoppedTitle => 'Hızlı DNS kapandı';

  @override
  String get stabilizerStoppedPrivateDnsBody =>
      'Özel DNS açıldı. Android bu ikisini birlikte çalıştıramaz; Özel DNS zaten şifreli bir DNS kullanıyor.';

  @override
  String get stabilizerStoppedRevokedBody =>
      'Başka bir VPN açıldı ya da VPN ayarlarından bağlantı kesildi.';

  @override
  String get stabilizerUnexpectedStopBody =>
      'Hızlı DNS sen kapatmadan durmuş. Telefon yeniden başlatılmış ya da Android uygulamayı kapatmış olabilir. İstersen yeniden aç.';

  @override
  String get stabilizerPrivateDnsTitle => 'Özel DNS açık';

  @override
  String stabilizerPrivateDnsBody(String name) {
    return 'Telefonunda Özel DNS ($name) açık. Android bu ayarla Hızlı DNS\'i birlikte çalıştıramaz; açarsan hiçbir uygulama adres bulamaz. Özel DNS zaten şifreli bir DNS kullanıyor, Hızlı DNS\'e gerek yok. Yine de kullanmak istersen önce telefon ayarlarında Özel DNS\'i \"Otomatik\" yap.';
  }

  @override
  String get stabilizerOtherVpnTitle => 'Başka bir VPN açık';

  @override
  String get stabilizerOtherVpnBody =>
      'Android aynı anda tek VPN çalıştırır. Hızlı DNS\'i açarsan şu an açık olan VPN (iş VPN\'i, reklam engelleyici vb.) kapanır ve sağladığı koruma ya da erişim gider.';

  @override
  String get stabilizerStartAnywayAction => 'Yine de aç';

  @override
  String get stabilizerDnsUnreachableTitle => 'DNS sunucularına ulaşılamadı';

  @override
  String get stabilizerDnsUnreachableBody =>
      'Hiçbir DNS sunucusu yanıt vermedi. İnternet bağlantın yok ya da bu ağ dış DNS sunucularını engelliyor (bazı otel, okul ve şirket ağları böyledir). Hızlı DNS bu durumda açılırsa uygulamalar adres bulamaz; bu yüzden başlatılmadı.';

  @override
  String get stabilizerDnsAllSlowTitle =>
      'Hiçbir DNS sunucusu 50 ms\'nin altında değil';

  @override
  String stabilizerDnsAllSlowBody(String label, String ms) {
    return 'En hızlısı $label: $ms ms. Bu, gecikmenin DNS\'ten değil bağlantının kendisinden geldiğini gösterir: zayıf Wi-Fi sinyali, yoğun bir hat ya da operatörün yurt dışı bağlantısı. Hızlı DNS bunu düzeltemez. Modeme yaklaşmak, 5 GHz\'e ya da kabloya geçmek veya hattı meşgul eden indirmeleri durdurmak daha çok işe yarar.';
  }

  @override
  String stabilizerDnsAllSlowSystemFasterBody(String system, String best) {
    return 'Genel DNS sunucularının en hızlısı $best ms, ama ağının kendi DNS\'i $system ms. Hızlı DNS\'i açarsan adlar yavaşlar; kapalı bırak.';
  }

  @override
  String get stabilizerDnsSystemFasterTitle => 'Ağının DNS\'i zaten hızlı';

  @override
  String stabilizerDnsSystemFasterBody(String system, String best) {
    return 'Ağının kendi DNS\'i $system ms, en hızlı genel DNS $best ms. Hızlı DNS burada adları hızlandırmaz; DNS için açmana gerek yok. Canlı ping izlemek için yine de açabilirsin.';
  }

  @override
  String get stabilizerRemeasureDns => 'Yeniden ölç';

  @override
  String get stabilizerMeasuringDns => 'DNS sunucuları ölçülüyor…';

  @override
  String get stabilizerSystemDnsLabel => 'Ağının DNS\'i';

  @override
  String get stabilizerSystemDnsHint =>
      'Karşılaştırma için; Hızlı DNS kapalıyken kullanılan';

  @override
  String get stabilizerAutoDnsHint =>
      'Otomatik: en hızlı sunucuyu seçer, belirgin biçimde daha hızlısı çıkarsa ona geçer.';

  @override
  String get privacyStunTitle => 'Görüşme kalitesi testi (STUN)';

  @override
  String get privacyStunBody =>
      'Görüşme kalitesi testini başlattığında uygulama stun.l.google.com ve stun1.l.google.com adreslerine birkaç küçük STUN paketi gönderir. Bu sunucular yalnızca genel IP adresini ve portunu görür; görüşme uygulamaları da aynı kontrolü yapar. Test yalnızca sen başlattığında çalışır.';

  @override
  String get failureVpnPermissionDenied =>
      'VPN izni verilmedi. Hızlı DNS yalnızca bu izinle çalışabilir; tekrar açıp Android\'in sorusuna \"Tamam\" diyebilirsin.';

  @override
  String get failureStabilizerStart =>
      'Hızlı DNS başlatılamadı. Tekrar dene; sorun sürerse telefonu yeniden başlat.';

  @override
  String get failureCallHealth =>
      'Görüşme kalitesi testi tamamlanamadı. İnternet bağlantını kontrol edip tekrar dene; bazı ağlar bu testin kullandığı STUN sunucularını engeller.';

  @override
  String get speedStart => 'Başlat';

  @override
  String get speedIdleHint =>
      'Gecikme, indirme ve yükleme yaklaşık 20 saniyede ölçülür.';

  @override
  String get speedAllFigures => 'Tüm ölçümler ve anlamları';

  @override
  String get speedFindCauseCta => 'Nedenini bul ve iyileştir';

  @override
  String get speedTestAgain => 'Tekrar ölç';

  @override
  String get speedRibbonTitle => 'Test boyunca hız';

  @override
  String speedRibbonPeak(String mbps) {
    return 'en yüksek $mbps Mbps';
  }

  @override
  String speedRibbonSemantics(String mbps) {
    return 'Test boyunca hız eğrisi, en yüksek $mbps Mbps';
  }

  @override
  String get speedFailOfflineTitle => 'İnternete ulaşılamadı';

  @override
  String get speedFailOfflineBody =>
      'Ölçüm sunucusu cevap vermedi. Bağlantını kontrol edip tekrar dene. Bu sonuç kaydedilmedi.';

  @override
  String get speedFailBusyTitle => 'Ölçüm sunucusu şu an meşgul';

  @override
  String get speedFailBusyBody =>
      'İnternetin çalışıyor ama sunucu testi kabul etmedi. Birkaç dakika sonra tekrar dene.';

  @override
  String get deleteEntryTooltip => 'Bu sonucu sil';

  @override
  String get activityFitTitle => 'Bu hız neye yeter?';

  @override
  String get activityFitNote =>
      'Aynı anda tek cihaz için geçerlidir; evde başkaları da kullanıyorsa pay bölünür.';

  @override
  String get activityFitGood => 'Rahat';

  @override
  String get activityFitLimited => 'Sınırda';

  @override
  String get activityFitPoor => 'Yetmez';

  @override
  String get activityVideo4k => '4K film ve dizi';

  @override
  String get activityVideoCall => 'Görüntülü görüşme';

  @override
  String get activityGaming => 'Çevrim içi oyun';

  @override
  String get activityLargeFiles => 'Büyük dosya indirme';

  @override
  String get fitLimitDownload => 'İndirme hızı düşük';

  @override
  String get fitLimitUpload => 'Yükleme hızı düşük';

  @override
  String get fitLimitLatency => 'Hat doluyken cevap gecikiyor';

  @override
  String get fitLimitStability => 'Bağlantı dalgalanıyor';

  @override
  String get categoryInternet => 'İnternet';

  @override
  String get primaryCauseNoInternetTitle => 'İnternet yok';

  @override
  String get primaryCauseNoInternetDesc =>
      'Telefon modeme bağlı ama modemin ötesinden cevap gelmiyor. Sorun modemde ya da operatörün hattında.';

  @override
  String get statusTitleNoInternet => 'İnternet gelmiyor';

  @override
  String get statusCauseNoInternet =>
      'Modeme bağlısın ama modem internete ulaşamıyor.';

  @override
  String get fixGuideTitleNoInternet => 'İnterneti geri getir';

  @override
  String get sdNoInternetWhatIs =>
      'Telefon Wi-Fi\'a bağlı, ama modemin ötesindeki hiçbir adres cevap vermedi.';

  @override
  String get sdNoInternetWhyItMatters =>
      'Bu düzelmeden başka hiçbir ayar fark yaratmaz.';

  @override
  String get sdNoInternetHowToFix1 =>
      'Modemin fişini çek, 30 saniye bekle, tak. Işıkların oturması 2–3 dakika sürer.';

  @override
  String get sdNoInternetHowToFix2 =>
      'Otel, kafe ya da yurttaysan tarayıcıyı aç: önce bir giriş sayfası çıkabilir.';

  @override
  String get sdNoInternetHowToFix3 =>
      'Başka bir cihazla dene. Onda çalışıyorsa bu telefonda Wi-Fi\'ı kapatıp aç.';

  @override
  String get sdNoInternetHowToFix4 =>
      'Modemin internet (veya DSL/PON) ışığı yanmıyorsa arıza hattadır: operatörünü ara.';

  @override
  String sdMetricDnsCurrent(int latency, String name, int best) {
    return 'Kullandığın DNS $latency ms · en hızlısı $name $best ms';
  }

  @override
  String get oneTapTitle => 'Ölç ve iyileştir';

  @override
  String get oneTapStepMeasure =>
      'Sinyali, hızı ve DNS\'i ölçer (yaklaşık 30 saniye)';

  @override
  String get oneTapStepCause => 'Yavaşlığın nedenini kanıtıyla söyler';

  @override
  String get oneTapStepFix =>
      'Telefonda yapılabilecekleri sana söyler, tek dokunuşla uygular';

  @override
  String get oneTapPreparing => 'Neler yapılabileceğine bakılıyor…';

  @override
  String get oneTapPlanTitle => 'Torcav\'ın yapacakları';

  @override
  String get oneTapDoneTitle => 'Yapıldı';

  @override
  String get oneTapApply => 'Uygula';

  @override
  String get oneTapApplying => 'Uygulanıyor…';

  @override
  String get oneTapUndo => 'Geri al';

  @override
  String get oneTapScopeNote =>
      'Yalnız bu telefonda değişiklik yapılır, modemine dokunulmaz. Android izin isteyebilir. Hepsini geri alabilirsin.';

  @override
  String get oneTapItemFailed =>
      'Açılamadı. İzin vermediysen tekrar deneyebilirsin.';

  @override
  String get oneTapNothingToDo =>
      'Bağlantın iyi ve telefonda yapılacak bir şey kalmadı.';

  @override
  String get oneTapDnsTitle => 'Daha hızlı DNS\'e geç';

  @override
  String oneTapDnsBody(int after, int before) {
    return 'Site adresleri $before ms yerine $after ms\'de bulunur, sayfalar daha erken açılmaya başlar. Bunun için telefonda yerel bir VPN çalışır; içinden yalnız DNS sorguları geçer.';
  }

  @override
  String get oneTapProbeTitle => 'Günde iki kez hızını ölç';

  @override
  String get oneTapWatchTitle => 'Uygulama kapalıyken bağlantını izle';

  @override
  String get oneTapYourStep => 'Sana kalan adım';

  @override
  String get oneTapShowSteps => 'Adımları göster';

  @override
  String get playTitle => 'Oyun ve görüşme';

  @override
  String get playIntro =>
      'Uygulamanı seç ve başlat. Torcav bağlantını ölçer, Wi-Fi\'ı uyanık tutar ve istersen diğer uygulamaları duraklatır.';

  @override
  String get playPickApp => 'Uygulama seç';

  @override
  String get playGames => 'Oyunlar';

  @override
  String get playTalk => 'Görüşme ve mesajlaşma';

  @override
  String get playOther => 'Diğer uygulamalar';

  @override
  String get playPauseTitle => 'Diğer uygulamaları duraklat';

  @override
  String get playPauseBody =>
      'Sen bitirene kadar internetsiz kalırlar. Telefon, SMS ve yaygın mesajlaşma uygulamaları (WhatsApp, Telegram, Signal gibi) açık kalır.';

  @override
  String get playOtherVpn =>
      'Başka bir VPN açık. Onu kapatmamak için diğer uygulamalar duraklatılmaz.';

  @override
  String get playKeepOpen => 'Açık kalacakları seç';

  @override
  String get playKeepOpenHint =>
      'Telefon, SMS, yaygın mesajlaşma uygulamaları ve başlattığın uygulama açık kalır. Instagram veya Snapchat gibi uygulamalardaki aramalar ve bazı acil yardım uygulamaları duraklar; lazımsa buradan ekle.';

  @override
  String get playStart => 'Başlat';

  @override
  String get playChecking => 'Bağlantın ölçülüyor, yaklaşık 10 saniye';

  @override
  String playRunningFor(String app) {
    return '$app için açık';
  }

  @override
  String playPausedCount(String n) {
    return '$n uygulama duraklatıldı';
  }

  @override
  String get playNothingPaused => 'Hiçbir uygulama duraklatılmadı';

  @override
  String get playRadioAwake => 'Wi-Fi uyanık tutuluyor';

  @override
  String get playRadioNeedsWindow =>
      'Wi-Fi\'ı uyanık tutmak için küçük ping penceresi ekranda kalmalı';

  @override
  String get playNoWindow =>
      'Bu telefonda yüzen pencere açılamıyor. Wi-Fi oyun sırasında güç tasarrufuna geçebilir.';

  @override
  String get playFinish => 'Bitir';

  @override
  String get playWifiUnsteadyTitle => 'Wi-Fi\'ın şu an dalgalı';

  @override
  String get playWifiUnsteadyBody =>
      'Modemin bile geç cevap veriyor. En çok işe yarayan şey modeme yaklaşmak.';

  @override
  String get playMoveTo5Ghz =>
      '2,4 GHz ağındasın. Modeminin 5 GHz ağı varsa ona geç.';

  @override
  String get playLineUnsteadyTitle => 'Hattın şu an dalgalı';

  @override
  String get playLineUnsteadyBody =>
      'Modemin hızlı cevap veriyor, gecikme ondan sonra başlıyor. Evde büyük bir indirme ya da yükleme varsa durdur.';

  @override
  String get playMobileUnsteadyTitle => 'Mobil bağlantın şu an dalgalı';

  @override
  String get playMobileUnsteadyBody =>
      'Sinyalin daha güçlü olduğu bir yere geç ya da varsa Wi-Fi kullan.';

  @override
  String get playOfflineTitle => 'İnternete ulaşılamıyor';

  @override
  String get playOfflineBody => 'Bağlantını kontrol edip yeniden dene.';

  @override
  String get playMobileBetter =>
      'Mobil ver aynı anda ölçüldü ve daha dengeli çıktı. Wi-Fi\'ı kapatırsan uygulaman mobil veriyi kullanır.';

  @override
  String get playOpenPanel => 'Bağlantı ayarları';

  @override
  String get playStartAnyway => 'Yine de başlat';

  @override
  String playRadioGain(String before, String after) {
    return 'Wi-Fi uyanık tutulunca modemin geç cevapları $before ms\'den $after ms\'ye indi.';
  }

  @override
  String get playRadioNoGain =>
      'Son ölçümde Wi-Fi\'ı uyanık tutmak belirgin bir fark yaratmadı.';

  @override
  String get playStartFailed => 'Oturum başlatılamadı. Yeniden dene.';

  @override
  String get playConsentDesc =>
      'Bunun için telefonunda yerel bir VPN açılır ve Android senden izin ister. Bu VPN\'e yalnız duraklatılan uygulamalar girer; bağlantı istekleri orada reddedilir.';

  @override
  String get playConsentPrivate =>
      'Oyunun, açık bıraktığın uygulamalar, telefon aramaları ve SMS VPN\'e girmez. Hiçbir trafik okunmaz ya da bir sunucuya gönderilmez.';

  @override
  String get playConsentEffect =>
      'Duraklatılan uygulamaların indirme ve yedeklemeleri durur, bildirimleri gecikebilir.';

  @override
  String get playConsentEnd =>
      'Bitirince hepsi yeniden bağlanır. Unutursan, ekran 10 dakika kapalı kaldığında oturum kendiliğinden biter.';

  @override
  String get playConsentAction => 'Devam et';

  @override
  String get playLastTitle => 'Son oturum';

  @override
  String playLastLength(String app, String minutes) {
    return '$app · $minutes dk';
  }

  @override
  String playLastPing(String ms) {
    return 'Genelde $ms ms';
  }

  @override
  String playLastSpikes(String n) {
    return '$n sıçrama';
  }

  @override
  String get playReviewCalm => 'Bağlantın sakindi.';

  @override
  String get playReviewWifi =>
      'Sıçramaların çoğu Wi-Fi\'dan geldi. Modeme yaklaş ya da 5 GHz ağına geç.';

  @override
  String get playReviewLine =>
      'Wi-Fi\'ın iyiydi, sıçramalar modemden sonra başladı. En sık neden evdeki başka cihazların indirme ve yüklemeleridir; sürerse operatörüne sor.';

  @override
  String get playReviewMobile =>
      'Sıçramalar mobil bağlantından geldi. Sinyalin güçlü olduğu bir yerde ya da Wi-Fi\'da dene.';

  @override
  String get playReviewMixed =>
      'Sıçramaların tek bir kaynağı yok. Bir dahaki sefere modeme yakın dene.';

  @override
  String get playLimitsTitle => 'Ne yapar, ne yapamaz';

  @override
  String get playCanRadio =>
      'Wi-Fi\'ın paketler arasında güç tasarrufuna geçmesini önler.';

  @override
  String get playCanPause =>
      'Bu telefondaki yedekleme ve güncellemelerin hattı doldurmasını önler.';

  @override
  String get playCanTell =>
      'Sıçramanın Wi-Fi\'dan mı hattan mı geldiğini söyler.';

  @override
  String get playCannotDistance =>
      'Oyun sunucusuna olan uzaklığı kısaltamaz, ping\'in tabanı aynı kalır.';

  @override
  String get playCannotOthers =>
      'Evdeki başka cihazların hattı kullanmasını engelleyemez.';

  @override
  String get playDnsSection => 'Hızlı DNS ve canlı ölçüm';

  @override
  String get playHudSteady => 'Dengeli';

  @override
  String get playHudWifi => 'Wi-Fi geciktirdi';

  @override
  String get playHudLine => 'Hat geciktirdi';

  @override
  String get playHudMobile => 'Mobil gecikti';

  @override
  String get playHudUnknown => 'Bağlantı gecikti';

  @override
  String playHudBack(String app) {
    return '$app uygulamasına dön';
  }

  @override
  String playNotifPaused(String n) {
    return '$n uygulama sen bitirene kadar internetsiz';
  }

  @override
  String get playEndedTitle => 'Oturum bitti';

  @override
  String get playEndedBody =>
      'Açık kalmıştı, Torcav kapattı. Bütün uygulamalar yeniden bağlı.';

  @override
  String get playChannelName => 'Oyun ve görüşme oturumu';

  @override
  String get playChannelDesc => 'Oturum sürerken görünür.';

  @override
  String get privacyPlayTitle => 'Oyun ve görüşme oturumu';

  @override
  String get privacyPlayBody =>
      'Yüklü uygulamaların listesi yalnız telefonunda okunur: uygulama seçebilmen ve hangilerinin duraklatılacağını belirlemek için. Hiçbir yere gönderilmez. Duraklatma, yalnız duraklatılan uygulamaların girdiği yerel bir VPN\'dir; trafikleri okunmaz ve kaydedilmez, yalnızca reddedilir. Oturum sırasında saniyede bir modemine ping atılır ve bir genel DNS sunucusuna küçük bir cloudflare.com sorgusu gönderilir. Başlamadan önce aynı sorgu mobil veri üzerinden de yaklaşık 20 kez sorulur.';

  @override
  String get playPhoneBusyTitle =>
      'Bu telefon şu an interneti yoğun kullanıyor';

  @override
  String get playPhoneBusyBody =>
      'Bir uygulama arka planda indiriyor ya da yüklüyor. Diğer uygulamaları duraklatırsan hat boşalır.';

  @override
  String get statusTitleNotMeasured => 'Henüz ölçmedim';

  @override
  String get statusCauseNotMeasured =>
      'Bağlısın ama hızını henüz ölçmedim. Bir kez ölçersem iyi olup olmadığını söyleyebilirim.';

  @override
  String get statusCauseHealthyNoSignal => 'Bağlantın şu an iyi görünüyor.';

  @override
  String get ruleSameNameTitle => 'Aynı adda başka bir cihaz';

  @override
  String get ruleSameNameDesc =>
      'Bu ağın adını farklı donanımlı bir erişim noktası daha kullanıyor. Tekrarlayıcı ya da ikinci modem böyle görünür; taklit bir ağ da.';

  @override
  String get ruleSameNameRec =>
      'Tekrarlayıcın ya da ikinci modemin yoksa parola girmeden önce hangisine bağlı olduğunu kontrol et.';

  @override
  String get rule_wifi_wpa3_transition_title => 'WPA2/WPA3 karma modu';

  @override
  String get rule_wifi_wpa3_transition_desc =>
      'Ağ WPA3 sunuyor ama WPA2 ile bağlanmayı da kabul ediyor; bir cihaz eski yönteme yönlendirilebilir.';

  @override
  String get rule_wifi_wpa3_transition_rec =>
      'Bütün cihazların WPA3 destekliyorsa modemi yalnız WPA3\'e al.';

  @override
  String get securityNotCheckedTitle => 'Henüz kontrol edemedim';

  @override
  String get securityNotCheckedBody =>
      'Bağlı ağını taramada bulamadım. Wi-Fi\'a bağlıyken konum izni ve konum servisi açıksa kontrol edebilirim.';

  @override
  String get auditConnectedNotTested =>
      'Bağlı ağını test edemedim: taramada bulunamadı. Wi-Fi\'a bağlıyken konum izni ve konum servisi açık olmalı.';

  @override
  String get auditPartialClear =>
      'Diğer testlerde bulgu yok, ama bağlı ağın test edilemedi.';

  @override
  String get dnsUndetermined => 'Belirlenemedi';

  @override
  String get dnsProtocolPrivate => 'Şifreli (Android Özel DNS)';

  @override
  String get dnsProtocolPlain => 'Şifresiz';

  @override
  String get dnssecValidating => 'Doğruluyor';

  @override
  String get dnssecNotValidating => 'Doğrulamıyor';

  @override
  String get dnsOwnerNetwork => 'Ağın ya da operatörün';

  @override
  String dnsOwnerPublic(String name) {
    return 'Genel DNS ($name)';
  }

  @override
  String get dnsInfoResolverTitle => 'DNS çözücü';

  @override
  String get dnsInfoResolverDesc =>
      'Sorgularını yanıtlayan sunucu, dışarıdan görüldüğü adresine göre. Bu test bir VPN sızıntı testi değildir.';

  @override
  String get primaryCauseMobileSlowTitle => 'Mobil bağlantı yavaş';

  @override
  String get primaryCauseMobileSlowDesc =>
      'Bu ölçüm mobil veriyle yapıldı; evdeki modem ve internet hattıyla ilgisi yok.';

  @override
  String get statusTitleMobileSlow => 'Mobil bağlantın yavaş';

  @override
  String get statusCauseMobileSlow =>
      'Mobil veriyle ölçtüm ve hız düşük çıktı.';

  @override
  String get fixGuideTitleMobileSlow => 'Mobil veride deneyebileceklerin';

  @override
  String get categoryMobile => 'Mobil veri';

  @override
  String get sdMobileSlowWhatIs =>
      'Telefonun mobil veriyle aldığı hız şu an düşük.';

  @override
  String get sdMobileSlowWhyItMatters =>
      'Mobil hız yere, saate ve baz istasyonunun kalabalığına göre çok değişir.';

  @override
  String get sdMobileSlowHowToFix1 =>
      'Pencereye yakın bir yerde ya da dışarıda tekrar ölç.';

  @override
  String get sdMobileSlowHowToFix2 =>
      'Uçak modunu açıp kapat; telefon yeniden bağlanır.';

  @override
  String get sdMobileSlowHowToFix3 =>
      'Mobil ağ ayarlarında 4G/5G\'nin açık olduğunu kontrol et.';

  @override
  String get sdMobileSlowHowToFix4 =>
      'Farklı saatlerde de yavaşsa operatörünle konuş.';

  @override
  String get fixResultNotMeasured => 'Tekrar ölçemedim';

  @override
  String get fixResultNotMeasuredBody =>
      'Bu sefer sorunun ölçümü yapılamadı, o yüzden düzelip düzelmediğini söyleyemiyorum. Aynı ağa bağlıyken tekrar dene.';

  @override
  String get currentChannelBannerNoGain =>
      'Kanal değiştirmen belirgin bir fark yaratmaz';

  @override
  String get metricNewNetworks => 'Yeni ağlar';

  @override
  String a11yNewNetworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yakında $count yeni Wi-Fi ağı',
      one: 'yakında 1 yeni Wi-Fi ağı',
      zero: 'yakında yeni Wi-Fi ağı yok',
    );
    return '$_temp0';
  }

  @override
  String get ispEvidenceTitleFew => 'Torcav — internet hızı ölçümleri';

  @override
  String get ispEvidenceDisclaimerFew =>
      'Not: Ölçümler bu telefonda Torcav ile, ev Wi-Fi\'ı üzerinden alınmıştır. Bu kadar az ölçüm bir sorunu kanıtlamaz; farklı günlerde ve saatlerde yapılmış daha fazla ölçüm gerekir.';

  @override
  String get uploadNotMeasuredTitle => 'Yükleme ölçülemedi';

  @override
  String get uploadNotMeasuredBody =>
      'Yükleme adımı sonuç vermedi; bu, yükleme hızının sıfır olduğu anlamına gelmez. Tekrar ölç.';

  @override
  String get latencyHighBodyMobile =>
      'Belirgin gecikme. Görüşmeler ve oyunlar ağır hissedebilir. Çekimin daha iyi olduğu bir yerde tekrar dene.';

  @override
  String get jitterUnstableBodyMobile =>
      'Yüksek dalgalanma; görüşmeler kopabilir. Mobil veride zayıf çekim ya da kalabalık baz istasyonu buna yol açabilir.';

  @override
  String get downloadSlowBodyMobile =>
      'Çok sınırlı. Mobil hız yere ve saate göre değişir; başka bir yerde tekrar ölç.';

  @override
  String get loadedLatencyPoorBodyMobile =>
      'Hat doluyken gecikme çok artıyor; büyük bir indirme sürerken görüşmeler takılabilir.';

  @override
  String get failureCallHealthNoReply =>
      'Test sunucusundan hiç yanıt gelmedi, o yüzden görüşme kalitesini ölçemedim. İnternet bağlantını kontrol et; bazı ağlar bu testin kullandığı UDP trafiğini engeller.';

  @override
  String get callHealthNatUndetermined => 'Belirlenemedi';

  @override
  String get trustLevelUnchecked => 'Kontrol edilmedi';

  @override
  String get trustHeadlineRouterClean =>
      'Yönlendiricin. Kontrol edilen kapılarda riskli bir servis görmedim.';

  @override
  String get trustHeadlineRouterUnchecked =>
      'Yönlendiricin. Kapıları henüz kontrol edilmedi.';

  @override
  String get trustHeadlineNoRiskyPorts =>
      'Kontrol edilen kapılarda riskli bir servis görmedim.';

  @override
  String get trustHeadlinePortsUnchecked =>
      'Bu cihazın kapıları henüz kontrol edilmedi. Kartı açıp port taraması yapabilirsin.';

  @override
  String get trustHeadlineUnfamiliar =>
      'Bu cihaz yabancı görünüyor; senin olduğundan emin ol.';

  @override
  String get trustHeadlineMultipleIssues =>
      'Bu cihazda birden fazla sorun görünüyor.';

  @override
  String get trustHeadlineSomeWeakSignals =>
      'Bakmaya değer birkaç işaret var; acil değil.';

  @override
  String trustReasonExposure(String score) {
    return 'Maruz kalma puanı $score/100: bu cihazda birkaç zayıflık üst üste.';
  }

  @override
  String get trustReasonUnfamiliar =>
      'Üretici ya da ad, evdeki diğer cihazlara benzemiyor.';

  @override
  String get trustReasonUnfamiliarFix =>
      'Cihazı tanımıyorsan Wi-Fi şifreni değiştir ve modemin yönetim sayfasına bak.';

  @override
  String get healthHeadlinePartial =>
      'Ölçülenler iyi görünüyor; bazı alanlar henüz ölçülmedi.';

  @override
  String get healthActionMeasureRest =>
      'Eksik alanlar için hız testi ve cihaz taraması yap; rapor o zaman tamamlanır.';

  @override
  String get healthDialNotMeasured => 'ölçülmedi';

  @override
  String healthOverallIncomplete(int count) {
    return '$count/4 alan ölçüldü';
  }

  @override
  String get failureScanNeedsLocalNetwork =>
      'Cihaz taraması yalnızca Wi-Fi veya kablolu ağda çalışır. Mobil verideyken operatörün ağı taranmaz.';

  @override
  String a11yTopologyGraph(int devices, int networks) {
    String _temp0 = intl.Intl.pluralLogic(
      devices,
      locale: localeName,
      other: '$devices cihaz',
      one: '1 cihaz',
      zero: 'cihaz yok',
    );
    String _temp1 = intl.Intl.pluralLogic(
      networks,
      locale: localeName,
      other: 'yakında $networks Wi-Fi ağı',
      one: 'yakında 1 Wi-Fi ağı',
      zero: 'yakında Wi-Fi ağı yok',
    );
    return 'Ağ haritası: $_temp0, $_temp1. Aşağıdaki cihaz listesi aynı bilgiyi metin olarak taşıyor.';
  }

  @override
  String get reportShared => 'Rapor paylaşıldı';

  @override
  String get reportDisclaimerTitle => 'Yasal uyarı';

  @override
  String get reportDisclaimerBody =>
      'Bu rapor yalnızca kullanıcının yetkili olduğu ağlarda yapılan gözlem ve keşif sonuçlarını içerir. Üçüncü kişilere ait cihaz bilgileri görünüyorsa, raporu paylaşmadan önce KVKK/GDPR açık rıza gereksinimlerini değerlendir.';

  @override
  String get onboardingLocationBlocked =>
      'Android izin penceresini artık göstermiyor. Konumu, Torcav\'ın ayarlarından açabilirsin.';

  @override
  String eventsRetentionInfo(int days) {
    return 'Olaylar $days gün saklanır. Kapatmak için sola kaydır.';
  }

  @override
  String daysCount(int count) {
    return '$count gün';
  }

  @override
  String get scanSourceAndroid => 'Android Wi-Fi taraması';

  @override
  String get scanProfileFast => 'Hızlı';

  @override
  String get scanProfileBalanced => 'Dengeli';

  @override
  String get scanProfileThorough => 'Kapsamlı';

  @override
  String get evidenceDeepScan =>
      'Senin başlattığın derin tarama (aktif sorgulama) açık.';

  @override
  String evidenceWep(String bssid) {
    return '$bssid erişim noktası WEP şifrelemesi duyuruyor.';
  }

  @override
  String get evidenceLegacyWpa =>
      'Erişim noktası WPA2/WPA3 yerine eski WPA şifrelemesi bildiriyor.';

  @override
  String get evidenceSaePsk =>
      'Erişim noktası hem SAE (WPA3) hem PSK (WPA2) duyuruyor.';

  @override
  String get evidenceHiddenSsid => 'Ağ, adını göstermeden yayın yapıyor.';

  @override
  String evidenceWeakRssi(String dbm) {
    return 'Ölçülen sinyal $dbm dBm; önerilen aralığın hayli altında.';
  }

  @override
  String evidenceWps(String bssid) {
    return '$bssid erişim noktası WPS desteği duyuruyor.';
  }

  @override
  String get evidenceNoPmf =>
      'Tarama bilgileri bu WPA2/WPA3 ağında yönetim çerçevesi koruması (PMF) bildirmedi.';

  @override
  String evidenceLureName(String ssid) {
    return '\"$ssid\" adı, ortak alanlarda taklit için sık kullanılan bir kalıba benziyor.';
  }

  @override
  String evidenceCrowdedChannel(int count, int channel) {
    return '$channel. kanalda $count yakın ağ görüldü.';
  }

  @override
  String get evidenceNo5ghz =>
      'Bu taramada aynı ada sahip 5 GHz erişim noktası görülmedi.';

  @override
  String evidenceBaselineChanged(String items, String bssid) {
    return 'Güvendiğin kayda göre değişen: $items. Erişim noktası: $bssid.';
  }

  @override
  String get evidenceDriftSecurity => 'şifreleme';

  @override
  String evidenceVulnerableHardware(String prefix) {
    return '$prefix ile başlayan donanım, bilinen açıkları olan bir model grubuyla eşleşiyor.';
  }

  @override
  String evidenceNxdomain(String ips) {
    return 'Var olmayan bir alan adı $ips adresine çözümlendi. Bu, operatör reklam yönlendirmesi veya giriş sayfası olabilir.';
  }

  @override
  String evidenceDnsNoAnswer(String domain) {
    return '$domain için adres dönmedi. Ağ engeli veya DNS arızası olabilir.';
  }

  @override
  String evidenceCaptivePortal(String code) {
    return 'Bağlantı kontrolü 204 yerine HTTP $code döndürdü; bir giriş sayfası trafiği yönlendiriyor.';
  }

  @override
  String evidenceGatewayChanged(String before, String now) {
    return 'Ağ geçidi değişti: güvenilen kayıtta $before, şimdi $now. Modem değişmiş, farklı bir ağda ya da sahte bir DHCP sunucusu olabilir.';
  }

  @override
  String get evidenceDnsUnreachable =>
      'Tarama sırasında DNS yanıt vermedi veya zaman aşımına uğradı.';

  @override
  String evidenceArp(String ip, String count) {
    return 'Ağ geçidi $ip, aynı donanım üreticisi kimliğini $count adresle paylaşıyor. ARP zehirlenmesi olabilir.';
  }

  @override
  String evidenceService(String service, String port) {
    return '$service servisi $port numaralı portta dinliyor.';
  }

  @override
  String evidenceTwin(String confidence, String peer) {
    return 'Güven %$confidence. Karşılaştırılan erişim noktası: $peer.';
  }

  @override
  String evidenceTwinSignals(String list) {
    return 'İşaretler: $list';
  }

  @override
  String evidenceTwinMitigations(String list) {
    return 'Hafifletenler: $list';
  }

  @override
  String get signalTierExcellent => 'Mükemmel';

  @override
  String get signalTierGood => 'İyi';

  @override
  String get signalTierFair => 'Orta';

  @override
  String get signalTierWeak => 'Zayıf';

  @override
  String get signalTierPoor => 'Çok zayıf';

  @override
  String get statusTitleSpeedLow => 'Hızın düşük';

  @override
  String get statusCauseSpeedLow =>
      'Son ölçümde hızın düşük çıktı ama nedenini ayıramadım. Tekrar ölçersem bulabilirim.';

  @override
  String statusCauseIspSlowPlan(int pct) {
    return 'Evdeki Wi-Fi sağlam. Operatöründen paketinin yalnız %$pct kadarı geliyor.';
  }

  @override
  String get statusCauseNotMeasuredStrong =>
      'Wi-Fi güçlü çekiyor. Hattına bakmadan iyi ya da kötü diyemem.';

  @override
  String get statusMeasureCta => 'Ölç, 20 saniye';

  @override
  String statusCauseHealthyPlan(int pct) {
    return 'Paketinin %$pct kadarı geliyor. Yapman gereken bir şey yok.';
  }

  @override
  String get statusCauseHealthyPlanFull =>
      'Paketinin tamamı geliyor. Yapman gereken bir şey yok.';

  @override
  String statusCauseHealthyMeasured(String mbps) {
    return 'Son ölçümde $mbps Mbps geldi. Yapman gereken bir şey yok.';
  }

  @override
  String get statusLoading => 'Bağlantına bakıyorum';

  @override
  String get statusStopCta => 'Vazgeç';

  @override
  String get statusRunWifi => 'Modemine soruyorum';

  @override
  String get statusRunWifiBody => 'Önce Wi-Fi\'a bakıyorum.';

  @override
  String get statusRunLine => 'Hattına bakıyorum';

  @override
  String get statusRunLineBody => 'Şimdi internete çıkışını ölçüyorum.';

  @override
  String get statusRunDownloadBody => 'Şimdi hattının hızını ölçüyorum.';

  @override
  String get statusRunUploadBody => 'Gönderme hızını ölçüyorum.';

  @override
  String get statusRunLast => 'Son bir bakış';

  @override
  String get statusRunLastBody =>
      'Adres sorgularını deniyorum, sonra sonucu söyleyeceğim.';

  @override
  String get legSolid => 'Sağlam';

  @override
  String get legSlow => 'Yavaş';

  @override
  String get legCut => 'Kopuk';

  @override
  String get legNotChecked => 'Bakılmadı';

  @override
  String get legHidden => 'Belli değil';

  @override
  String get legCrowded => 'Kalabalık';

  @override
  String get legNotConnected => 'Bağlı değil';

  @override
  String get legHomeWifi => 'Evdeki Wi-Fi';

  @override
  String get legMobileSignal => 'Mobil sinyal';

  @override
  String get legProviderLine => 'Operatör hattı';

  @override
  String get legLooking => 'Bakıyorum';

  @override
  String get legNext => 'Sırada';

  @override
  String get legMeasuring => 'Ölçüyorum';

  @override
  String get pathPhone => 'Telefon';

  @override
  String get pathTower => 'Baz istasyonu';

  @override
  String get pathInternet => 'İnternet';

  @override
  String pathSemantics(String wifi, String line) {
    return 'Telefonun ağa bağlantısı: $wifi. İnternete giden hat: $line.';
  }

  @override
  String get rawRouterAnswer => 'Modemin cevabı';

  @override
  String get rawSignal => 'Sinyal';

  @override
  String get rawLinkSpeed => 'Bağlantı hızı';

  @override
  String get rawPing => 'Ping';

  @override
  String get rawDnsAnswer => 'DNS cevabı';

  @override
  String get rawMobileNetwork => 'Şebeke';

  @override
  String get statusRowWifiSignal => 'Wi-Fi sinyali';

  @override
  String get statusRowNoIssue => 'Sorun yok';

  @override
  String get statusRowSecure => 'Ağın şifreli.';

  @override
  String get statusRowSpeedNotMeasured => 'Bu bağlantıda henüz ölçmedim.';

  @override
  String get statusRowPreviousResult => 'Önceki ölçüm';

  @override
  String statusRowSpeedVsPlan(String plan, String when) {
    return 'Paketin $plan Mbps · $when';
  }

  @override
  String get solveTitle => 'Ne oldu?';

  @override
  String get solveSlowTitle => 'İnternet yavaş';

  @override
  String get solveSlowBody =>
      'Ölçer, sorunun Wi-Fi\'da mı hatta mı olduğunu söylerim. 20 saniye.';

  @override
  String get solveRoomTitle => 'Bir odada çekmiyor';

  @override
  String get solveRoomBody => 'Evde gezerken sinyali haritaya dökerim';

  @override
  String get solveLagTitle => 'Oyunda, görüşmede takılıyor';

  @override
  String get solveLagBody =>
      'Telefonundaki diğer uygulamaları duraklatabilirim';

  @override
  String get solveStrangerTitle => 'Ağımda yabancı mı var?';

  @override
  String get solveStrangerBody =>
      'Bağlı cihazları gösterir, tanımadıklarını ayırırım';

  @override
  String get solveProviderTitle => 'Operatörle konuşacağım';

  @override
  String get solveProviderBody =>
      'Ölçümlerini gönderilecek bir rapora çeviririm';

  @override
  String get solveGuestTitle => 'Misafire Wi-Fi vereceğim';

  @override
  String get solveGuestBody => 'Okutunca bağlanacağı bir kod hazırlarım';

  @override
  String get solveToolsTitle => 'Ölçüm aletleri';

  @override
  String get solveSignalGraphNeedsWifi =>
      'Sinyal grafiği için önce bir Wi-Fi\'a bağlan.';

  @override
  String get toolSpeedHistory => 'Hız testi ve geçmişi';

  @override
  String get toolRawData => 'Ham veri';

  @override
  String get toolChannels => 'Kanallar';

  @override
  String get toolSignalGraph => 'Sinyal grafiği';

  @override
  String get toolDnsTest => 'DNS testi';

  @override
  String get toolNetworkMap => 'Ağ haritası';

  @override
  String devicesUnknownCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihazı tanımıyorum',
    );
    return '$_temp0';
  }

  @override
  String devicesScannedOn(String ssid, String ago) {
    return '$ssid, tarandı: $ago';
  }

  @override
  String devicesScannedAgo(String ago) {
    return 'Tarandı: $ago';
  }

  @override
  String get devicesStillLooking => 'Hâlâ arıyorum, liste uzayabilir.';

  @override
  String get devicesLooking => 'Cihazlara bakıyorum';

  @override
  String get devicesCouldNotLook => 'Cihazlara bakamadım';

  @override
  String get devicesRescan => 'Yeniden tara';

  @override
  String get devicesKnownTitle => 'Tanıdıkların';

  @override
  String get devicesStrangerAdvice =>
      'Hâlâ tanıyamadığın biri varsa modeminden Wi-Fi şifreni değiştir. Şifreyi bilmeyen yeniden bağlanamaz.';

  @override
  String get deviceAskCta => 'Bu ne?';

  @override
  String deviceAskTitle(String name) {
    return '$name ne?';
  }

  @override
  String get deviceAskBody => 'Seç, bir daha sormam.';

  @override
  String get deviceAskOther => 'Kendim yazayım';

  @override
  String get deviceChangeKind => 'Türünü değiştir';

  @override
  String deviceSavedAs(String kind) {
    return '$kind olarak kaydettim';
  }

  @override
  String get deviceFindShort => 'Bul';

  @override
  String get deviceFindTitle => 'Hangisi olduğunu bul';

  @override
  String get deviceFindBody =>
      'Şüphelendiğin cihazın Wi-Fi\'ını kapat, sonra yeniden tara. Listeden kaybolan odur.';

  @override
  String get deviceFindCta => 'Kapattım, yeniden tara';

  @override
  String deviceFindGone(String ip) {
    return '$ip artık cevap vermiyor. Kapattığın cihaz büyük ihtimalle oydu.';
  }

  @override
  String deviceFindStill(String ip) {
    return '$ip hâlâ bağlı. Başka bir cihazla dene.';
  }

  @override
  String get deviceNeedsLook => 'Açık bir kapısı var, dokunup bak';

  @override
  String get devicePortsTitle => 'Açık kapı kontrolü';

  @override
  String get devicePortsBody =>
      'Cihazın ağa açık bıraktığı servislere bakar. Cihazda bir şey değiştirmez.';

  @override
  String get deviceTypeComputer => 'Bilgisayar';

  @override
  String get deviceTypePrinter => 'Yazıcı';

  @override
  String get deviceTypeSmartHome => 'Akıllı ev';

  @override
  String get guideStepsTitle => 'Şunları dene';

  @override
  String guidePatternAll(int count) {
    return 'Son $count ölçümün hiçbiri paketine yaklaşmadı';
  }

  @override
  String guidePatternSome(int count, int short) {
    return 'Son $count ölçümün $short tanesi paketinin belirgin altında';
  }

  @override
  String guidePatternBody(String best, String median) {
    return 'En yüksek $best, ortanca $median Mbps.';
  }

  @override
  String guidePlanLine(String plan) {
    return 'Paketin: $plan Mbps';
  }

  @override
  String guidePlanBarsSemantics(String values, String plan) {
    return 'Eskiden yeniye ölçümler: $values Mbps. Paket: $plan Mbps.';
  }

  @override
  String get onboardingTourOperationsLabel => 'Çöz';

  @override
  String get onboardingTourOperationsDesc =>
      'Sorununu seç, gerisini söyleyelim';

  @override
  String get onboardingTourDiscoveryDesc => 'Wi-Fi\'ına kim bağlı';

  @override
  String statusRowMeasured(String when) {
    return 'Ölçüldü: $when';
  }

  @override
  String get legWifi => 'Wi-Fi';

  @override
  String get deviceNameless => 'Adsız cihaz';

  @override
  String get providerNoPlanTitle => 'Paketinin hızı kaç?';

  @override
  String get providerNoPlanBody =>
      'Faturanda ya da operatörünün uygulamasında yazar. Ölçümlerini bununla karşılaştırırım.';

  @override
  String get providerNoTestsTitle => 'Önce ölçmem lazım';

  @override
  String get providerNoTestsBody =>
      'Evdeki Wi-Fi\'a bağlıyken birkaç kez ölç. Raporu ben hazırlarım.';

  @override
  String get providerUnderTitle => 'Ödediğin hızı almıyorsun';

  @override
  String get providerBelowTitle => 'Paketinin biraz altındasın';

  @override
  String get providerGoodTitle => 'Ödediğin hızı alıyorsun';

  @override
  String providerAverageBody(String average, String plan) {
    return 'Ölçümlerinin ortalaması $average Mbps, paketin $plan Mbps.';
  }

  @override
  String get providerTestsRow => 'Ölçüm sayısı';

  @override
  String providerMoreTests(int target) {
    return '$target ölçüm daha ikna edici olur. Farklı günlerde, akşam da ölç.';
  }

  @override
  String get providerShare => 'Raporu gönder';

  @override
  String get providerMeasure => 'Şimdi ölç';

  @override
  String get providerMeasureAgain => 'Bir kez daha ölç';

  @override
  String get dataRetentionBody =>
      'Taramalar, hız ölçümleri ve uyarılar bu süreden sonra telefondan silinir.';

  @override
  String get scanTargetLabel => 'Taranacak ağ';

  @override
  String get dnsTestAgain => 'Yeniden test et';

  @override
  String get dnsFastest => 'en hızlısı';

  @override
  String get channelStay => 'Kanalını değiştirmene gerek yok';

  @override
  String channelSwitch(int channel) {
    return 'Modemini kanal $channel\'e al';
  }

  @override
  String channelSwitchWhy(int channel, String rating) {
    return 'Kanal $channel belirgin biçimde daha sakin ($rating/10)';
  }

  @override
  String channelQuietest(int channel) {
    return 'Bu bantta en sakin kanal: $channel';
  }

  @override
  String get channelsMore => 'Bütün kanallar ve ayrıntılar';

  @override
  String get reportsScanSection => 'Son Wi-Fi taraması';

  @override
  String get walkStartTitle => 'Yürümeye başla';

  @override
  String get walkStartBody => 'Telefonu önünde tut, yavaş git.';

  @override
  String get walkSweepTitle => 'Diğer odalara da gir';

  @override
  String get walkWeakTitle => 'Burada sinyal zayıf';

  @override
  String get walkWeakBody =>
      'Çevresinde biraz dolaş, nerede bittiğini bulayım.';

  @override
  String get walkEnoughTitle => 'Yeterince gezdin';

  @override
  String get walkEnoughBody => 'Bitirebilir ya da gezmeye devam edebilirsin.';

  @override
  String get walkPausedTitle => 'Kayıt durdu';

  @override
  String get walkOtherAccessPoint =>
      'Telefon evdeki başka bir yayına geçti. İlkine dönünce kayıt sürer.';

  @override
  String get walkWaitingTitle => 'Sinyal bekleniyor';

  @override
  String get walkWaitingBody => 'Birkaç adım at, kayıt kendiliğinden sürer.';

  @override
  String get walkNoSignalTitle => 'Burada neredeyse hiç sinyal yok';

  @override
  String get walkNoSignalBody => 'Kaydettim. Gezmeye devam et.';

  @override
  String get walkSignalHere => 'Buradaki sinyal';

  @override
  String walkRecorded(int count) {
    return '$count nokta kaydedildi';
  }

  @override
  String get walkMapEmpty => 'Harita sen yürüdükçe burada çizilir.';

  @override
  String get walkFinish => 'Bitir';

  @override
  String get walkDone => 'Tamam';

  @override
  String get walkLeaveTooltip => 'Yürüyüşten çık';

  @override
  String get walkDiscard => 'Sil ve çık';

  @override
  String get walkKeepGoing => 'Devam et';

  @override
  String walkSpotTitle(String level) {
    return 'Burada sinyal: $level';
  }

  @override
  String get heatmapTutorialTitle => 'Evin sinyal haritasını çıkar';

  @override
  String get heatmapNewSurveyDialogTitle => 'Yeni yürüyüş';

  @override
  String get heatmapNewSurveyHint =>
      'Yürüdükçe sinyal kendiliğinden kaydedilir.';

  @override
  String get surveyComplete => 'Yürüyüş bitti';

  @override
  String get heatmapTutorialStep1 =>
      '“Yürüyüşe başla”ya dokun. Yürürken sinyal kendiliğinden kaydedilir.';

  @override
  String get heatmapTutorialStep2 =>
      'Her odaya gir; koridorlardan ve köşelerden de geç.';

  @override
  String get discardSurveyTooltip => 'Bu yürüyüşü sil';

  @override
  String get placementTooShort => 'Karar vermek için kısa bir yürüyüş';

  @override
  String get placementTooShortDetail => 'Birkaç odaya daha gir, sonra bitir.';

  @override
  String get mapFitTooltip => 'Haritanın tamamını göster';
}
