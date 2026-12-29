# Torcav

## Ürün Misyonu

Torcav; ev Wi-Fi/LAN ağını ve bağlı olunan mobil operatör (Vodafone, Turkcell,
Türk Telekom vb.) bağlantısını görünür kılan, sorunların kök nedenini kanıta
dayalı teşhis eden ve kullanıcının bağlantısından ödediği hızın karşılığını
almasına yardım eden; gizlilik-öncelikli, müdahalesiz, cihaz-üstü çalışan
bir Android ağ asistanıdır.

### İki kitle, iki deneyim, tek uygulama

- **Yeni kullanıcı**: Teknik terim bilmez. Tek bakışta "ağım iyi mi?" cevabını;
  sorun varsa sade dille TEK kök neden + kendisinin uygulayabileceği TEK aksiyon
  ister. ("Modemin kanalı kalabalık → şu kanala geç" / "Sorun operatöründe →
  bu raporu ISS'ine gönder")
- **Profesyonel**: Derinlik ister — spektrum, topoloji, canlı RSSI, sinyal
  haritası, ham metrikler, JSON/CSV/PDF export. Pro derinlik yeni kullanıcının
  ilk ekranını ASLA kalabalıklaştırmaz.

### Kapsam: iki ağ, tek soru

1. **Ev ağı (Wi-Fi + LAN)** — kim bağlı, sinyal/kanal/kapsama nasıl, güvenli mi?
2. **Operatör ağı (hücresel)** — hangi operatör/nesil/sinyal; şu an Wi-Fi mı
   mobil mi daha iyi; ödediğim hızı alıyor muyum?

İkisinde de cevaplanan soru: **"Bağlantım neden yavaş/sorunlu ve BEN ne
yapabilirim?"**

### "Yönetim"in tanımı (kritik sınır)

Torcav hiçbir ağa/cihaza müdahale etmez (pasif-only). Yönetim = görünürlük +
teşhis + kullanıcının kendisinin uyguladığı rehberli aksiyon (sihirbaz,
tek-tık yönlendirme, hazır rapor). Tek istisna: kullanıcının açıkça başlattığı,
yalnızca kendi cihazındaki trafiği etkileyen iki lokal-VPN işlevi:

1. **Hızlı DNS** — tünele yalnızca sanal DNS adresine (`10.222.0.1/32`) giden
   sorgular girer; web/oyun/görüşme trafiği girmez.
2. **Oyun ve görüşme oturumu** (kullanıcı kararı, 2026-12) — kullanıcı
   oturum boyunca *diğer* uygulamaların internetini duraklatabilir. Tünele
   yalnız duraklatılan uygulamalar girer ve bağlantıları orada reddedilir;
   oynanan/konuşulan uygulama, aramalar ve mesajlaşma ASLA girmez. İçerik
   okunmaz, kaydedilmez, iletilmez. Her oturumda kapatılabilir, oturum
   bitince (veya süreç ölünce) hepsi geri bağlanır.

Trafik önceliklendirme (QoS) yok; evdeki başka cihazlara etki yok; sunucuya
olan uzaklık kısalmaz. UI bunun ötesini iddia etmez.

### Başarı ölçütleri

- Yeni kullanıcı 30 saniyede sağlık durumunu ve (varsa) tek aksiyonunu görür.
- Her "internetim yavaş" şikayeti şu üçlüye dönüşür: kök neden + kanıt + aksiyon.
- Kullanıcı taahhüt edilen hız ile ölçülen hızı karşılaştırıp ISS'e sunulabilir
  rapora dönüştürebilir.
- Uygulama kapalıyken de kullanıcıyı korur (native arka plan izleme + bildirim).

### Değişmezler

- **Gizlilik**: Kullanıcı verisi cihazda kalır — hesap yok, bulut depolama yok,
  analytics yok. Kullanıcının başlattığı ölçümler yalnızca şu uçlara
  veri-minimizasyonuyla **bağlanır**: `speed.cloudflare.com` (hız testi),
  `cloudflare-dns.com` + genel DNS çözücüleri (DNS/DoH doğrulama),
  `connectivitycheck.gstatic.com` (captive portal),
  `api.pwnedpasswords.com` (k-anonimlik ile parola sızıntı kontrolü),
  `stun.l.google.com` + `stun1.l.google.com` (görüşme kalitesi testi; NAT
  türü ve genel IP).

  Ayrıca, teşhis sırasında birkaç alan adı **çözümlenir** — bağlantı
  kurulmaz, yalnızca çözümleyiciye sorulur: `google.com` ve
  `cloudflare.com` (canary; DNS'in çalıştığını doğrulamak),
  `whoami.akamai.net` (yanıtlayan çözücünün dışarıdan görünen adresi),
  `dnssec-failed.org` (bilerek hatalı imzalı; DNSSEC doğrulama testi) ve
  rastgele üretilen bir `*.com` adı (NXDOMAIN ele geçirme testi). Bunların
  hepsi DNS testinin
  çalışması için zorunlu; ağdaki bir gözlemciye görünürler, bu yüzden
  burada ve gizlilik politikası sayfasında listelenirler.

  Kullanıcının kendi tarayıcısında açtığı dış bağlantılar (gizlilik
  politikası sayfası, modem yönetim arayüzü) bu listenin kapsamı
  **dışındadır** — uygulama o adreslere kendisi bağlanmaz.

  Yeni bir dış uç eklemek bu listeyi VE uygulamadaki gizlilik politikası
  sayfasını güncellemeyi gerektirir.
  Başkasına veri gönderen SDK eklenmez: ARCore bu yüzden 1.0'dan çıkarıldı
  (kullanıcı kararı, 2026-12-30) — Google, ARCore kullanan her uygulamada
  hesap/cihaz kimliği ve kullanım verisi toplar.
- **Pasiflik**: Aktif saldırı/müdahale vektörü (deauth, injection, brute-force)
  asla eklenmez. Kullanıcının kendi ağında başlattığı teşhis ölçümleri
  (ping, port tarama, mDNS, hız testi) müdahale değildir.
- **Dürüstlük**: Yapamadığımız şeyi vaat eden UI metni yazılmaz.
- **Platform**: Android-first; iOS kısıtları kullanıcıya açıkça belirtilir.

## Geliştirme

### Komutlar

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs  # DI kod üretimi
dart analyze        # DİKKAT: `flutter analyze` bu makinede non-ASCII yol
                    # ("Masaüstü") yüzünden çöküyor — `dart analyze` kullan
flutter test        # ~1190 test. DİKKAT: bu yolda Dart derleyicisi de çöküyor
                    # (symlink işe yaramaz, flutter gerçek yolu çözüyor);
                    # projeyi ASCII bir yola rsync'leyip orada çalıştır.
                    # gen-l10n ve build_runner için de aynısı geçerli.
cd android && ./gradlew :app:testDebugUnitTest   # native JVM testleri
```

### Mimari

- Feature başına clean architecture: `domain` (entity / usecase / repository
  arayüzü) → `data` (datasource / repository impl) → `presentation`
  (bloc / page / widget). Yeni özellikler bu düzeni izler.
- State: `flutter_bloc`; DI: `get_it` + `injectable` (build_runner üretir).
- Depolama tamamen yerel: SQLite (SQLCipher), Hive, `flutter_secure_storage`.
- Navigasyon: 3 sekme (Durum / Cihazlar / Çöz) — `lib/features/app_shell/`.
  Durum = tek hüküm + tek aksiyon (`StatusSummaryBuilder`), aksiyon
  `FixGuidePage` çözüm rehberine gider. Cihazlar = kim bağlı, tanınmayanlar
  üstte. Çöz (`SolvePage`) araç adı değil **şikâyet** listeler ("Bir odada
  çekmiyor", "Operatörle konuşacağım"); ölçüm aletleri aynı sayfada kapalı
  "Ölçüm aletleri" başlığının altındadır. Ayrı bir uzman görünümü/kipi yok.
  Yeni özellik önce "hangi şikâyete cevap veriyor?" sorusuyla yer bulur;
  cevabı yoksa ölçüm aletlerine girer.
- "Operatörle konuşacağım" → `ProviderReportPage`: paket → en az bir ev
  hattı ölçümü → rapor. Üçten az ölçüm desen gibi çizilmez, 10'dan azında
  daha çok ölçmesi istenir; paketini alan hatta gönderilecek şikâyet yoktur.
- Tek dokunuş ("Ölç ve iyileştir", `/one-tap`, `SpeedDoctorPage`): ölç →
  nedenini söyle → Torcav'ın yapacaklarını listele → tek "Uygula". Plan saf
  `OneTapPlanner`'dan çıkar ve yalnız bu telefonu etkileyen işleri içerir
  (hızlı DNS, uygulama kapalıyken izleme, günde iki kez hız örneği); bir
  iyileştirme ancak ölçüm işe yarayacağını söylüyorsa önerilir
  (`DiagnosticThresholds.dnsWorthSwitching`: ≥15 ms ve ≥1,5 kat). Modem ve
  operatör adımları kullanıcıda kalır (`FixGuidePage`); rehber de aynı
  `OneTapCard.forCause` düğmesini nedenle ilgiliyse gösterir. Uygulama
  içinde önceden söylenen izinler için ikinci açıklama penceresi açılmaz
  (`announced: true`); VPN açıklaması (Play politikası) Android'in izni
  verilene kadar her denemede gösterilir, pil izni istenmez. Uygulamanın başlatıcı kısayolu ölçümü kendi
  başlatmaz (activity dışa açık; başka uygulama veri harcatamasın) —
  otomatik başlatan yol `AppRoutes.oneTapNow`, `LaunchRoutes.allowed`'da yok.
- Hız testi motoru (`SpeedTestRepositoryImpl`): başarısız test sonuç
  değildir — `SpeedTestFailure(offline | serverBusy)` fırlatır, 0 Mbps
  kaydedilmez (eski 0'lı kayıtlar paket hesabında atlanır). İptal bütün
  soketleri hemen kapatır. Sonuç ısınma payını (ilk 1,5 sn) saymaz
  (`ThroughputMeter`); `liveMbps` son 1 sn'dir ve yalnız gösterge içindir.
  Jitter geliş sırasıyla hesaplanır (`LatencyStats`). 3 dakikadan yeni ve
  aynı bağlantıdaki sonuç teşhiste yeniden kullanılır
  (`reuseSpeedTestWithin`); "Tekrar ölç" ve rehber kontrolü hep yeni ölçer.
- Hız testi görseli `SpeedTestStage` (`widgets/speed_stage/`): testin
  çalıştığı her yerde aynı sahne — kadran, üç ölçüm adımı, hız eğrisi. Her
  hareket ölçülen bir şeydir (yay/sayı = anlık hız, çizgiler = akan veri ve
  yönü, halka = gelen ping); dekoratif döngü yok, sonuçta çizim durur,
  "hareketi azalt" açıksa ticker hiç çalışmaz. Kadran ölçeği sabittir
  (`SpeedScale`). İndirme/yükleme renkleri `SpeedColors`; durum renkleri bu
  iş için kullanılmaz.
- "Wi-Fi var, internet yok" (`RootCauseCategory.noInternet`) her nedenin
  önündedir: Durum'da Android'in kendi doğrulamasından (6 sn sürerse, ek
  istek yok), teşhiste hız sunucusu VE çözücüler susunca. "Yavaş DNS"
  ağın kendi çözücüsüne bakar (`DiagnosisInputs.systemDns`) ve yalnız daha
  hızlısı varsa neden sayılır.
- Tek hüküm kuralı: hero, kutular ve Hız Doktoru aynı eşikleri kullanır.
  Paket girilmişse `DiagnoseUseCase` ISS yavaşlığını pakete göre ölçer
  (`PlanComparison.deliveringRatio/acceptableRatio` = 0.8/0.5); telefonun
  Wi-Fi bağlantı hızı paketi taşıyamıyorsa kök neden `wifiLinkLimited`
  olur (operatör suçlanmaz). Bağlantı sağlıklıyken bağlı ağın güvenlik
  bulgusu hero'ya çıkar (`SecurityConcern` → `SecurityFixPage`); herkese
  açık/misafir ağda plan karşılaştırması yapılmaz. Bir kutu "iyi" değilse
  hero düz "Her şey yolunda" demez (`needsLook`).
- Wi-Fi / mobil ayrımı: her hız sonucu nerede ölçüldüğünü taşır
  (`MeasuredOn`, db v11: link, SSID/BSSID, RSSI, bağlantı hızı, bağlam,
  operatör/nesil). Paket karşılaştırması ve ISS kanıtı yalnız ev hattı
  sonuçlarını okur (`HomeLineSamples`: Wi-Fi/kablo, herkese açık/misafir
  değil; v11 öncesi "bilinmeyen" sonuçlar sayılmaz). Durum/rapor yalnız şu
  anki bağlantının sonucunu kullanır (`latestOnCurrentLink`). "Wi-Fi'a bağlı
  mı" kararı bağlantı türünden verilir — `network_info_plus` Android 12+'da
  mobil verideki operatör IP'sini "Wi-Fi IP" diye döndürür. Bağlantı türü
  `ConnectivityWatcher.current()` ile okunur; paylaşılan akışta
  `changes.first` geç dinleyiciye cevap vermez.
- Görsel dil (2026-12-29'da onaylanan maket; önceki "sakin asistan" kart
  düzeninin yerine geçti): tek aile Schibsted Grotesk, cümle düzeni,
  neon/glow/HUD yok. Bilgi kutuda değil düz satırdadır: `PlainRow`,
  `PlainSwitchRow`, `PlainFold` (sorulunca açılan ayrıntı), `PlainHeading`,
  alttan açılan her şey `showPlainSheet` (kök navigatörde; yoksa alt çubuğun
  üstünde kalır). Renkli alan (`StateField`, `StateFieldPalette`) yalnız
  hüküm içindir: Durum'un üstü ve rehberlerin başı. Telefon–modem–internet
  çizimi ölçüleni gösterir (incelen hat = yavaş taraf). Bir sayfa önce
  sonucu cümleyle söyler, sonra tek düğme, sonra ayrıntı; aletler de böyle
  (Kanallar: "Kanalını değiştirmene gerek yok"). Renkler `ColorScheme` +
  `SemanticColors`'tan okunur, elle `Colors.black/white` yazılmaz (ana renk
  açık temada koyu, koyu temada açıktır); kontrast testi
  (`semantic_colors_contrast_test`) yeni tonu da denetler. Yazı tipinde
  U+2011 (bölünmez kısa çizgi) ve tablo rakamları yok: "-" kullan,
  `FontFeature.tabularFigures()` ekleme (virgülün arası açılır).
  Üç düğmeli sistem çubuğunun zeminini `SystemButtonsGround` çizer (Android
  kendi şeridini uygulamanın değil telefonun temasına göre boyar); alta
  uzanan listeler `MediaQuery.viewPaddingOf(context).bottom` payı bırakır.
- Sinyal haritası (`HeatmapPage`, Çöz → "Bir odada çekmiyor"): tek düğme →
  yürüyüş (`WalkView`: tek yönerge, adım attıkça büyüyen harita, "Bitir";
  kamera yok, konum adım + pusuladan, ekran `ScreenAwake` ile açık) → sonuç
  (`WalkResultPanel`: tek öneri). Yön söylenmez (uygulama kullanıcının nereye
  baktığını bilmez). Harita rengi sabit ölçektedir (`signalGradientColor`),
  yürüyüşe göre gerilmez. 8 noktadan azıyla hüküm verilmez.
- `AppLocalizations` metotlarının sayı sırası İngilizce şablondaki yer
  tutucu sırasıdır, cümledeki sıra değil; iki aynı türden değer alan yeni bir
  metin testte iki farklı sayıyla doğrulanır (iki kez ters yazılmıştı).
- Ağ haritası duran bir çizimdir: telefon başka cihazların trafiğini ve
  kablo/Wi-Fi ayrımını göremez, bu yüzden akan nokta ya da farklı çizgi yok.
- Hareket (`lib/core/motion/`): süre/eğri `Motion` sabitlerinden; tek
  uzamsal model "katman" — `LayerSpec` pozları (entering / covered / lifted /
  dismissed) + `LayerFrame`. Sayfa geçişi `LayerPageTransitionsBuilder`
  (temada Android için; iOS Cupertino): itilen sayfa sağdan gelir, alttaki
  küçülüp kararır; tahmine dayalı geri (Android 14+) sayfayı parmağı izleyen
  karta çevirir, bırakınca kart parmak yönünde gider. Her rota zemini kendisi
  boyar (scaffold'lar şeffaf; yoksa hareket eden sayfalar üst üste görünür).
  Hareketi yalnız görünen rota alır: gizli sekmenin/kök sayfanın altındaki
  rota da kendi navigatöründe "current"tır (`TickerMode` + üst rota kontrolü).
  Sekmeler `TabBranchContainer`: geçişte fade-through; Durum dışındaki
  sekmede Geri → Durum (kabukta `PopScope`), hareketle önizlemeli. Sekme
  navigatörlerinin "pop yok" bildirimleri kapsayıcıda yükseltilir — yoksa
  Android hareketi uygulamaya göndermez, kendi "uygulamadan çık" önizlemesini
  oynatır. Sistem animasyonları kapalıysa önizleme yok (Android gibi).
- Native katman (`android/app/src/main/kotlin/dev/halilibrahim/torcav/`):
  `PingStabilizerVpnService` + `StabilizerAlertEngine` (uyarı kuralları native
  çalışır), `MonitoringWorker` (WorkManager arka plan kontrolü — iki katman:
  konumsuz internet/DNS/sinyal kontrolü (`ConnectivityRules`) her zaman;
  erişim noktası takibi (`MonitorRules`) yalnız "her zaman" konum izniyle
  (Play sürümünde beyan edilmez, katman kapalıdır),
  çünkü Android 10+ arka planda tarama sonucunu ve BSSID'yi gizler; bilinen
  adın aynı üreticili diğer radyosu (bant/mesh) "tanınmayan" sayılmaz),
  `SpeedProbeWorker` (arka plan hız örneklemesi; yalnız UNMETERED ağda, hız
  oturunca durur, en fazla 100 MB — `SpeedProbeEstimator`),
  `PlaySessionService` + `PingHudActivity` (oyun/görüşme oturumu),
  `CellularChannelHandler` (operatör/nesil/sinyal; API 29+ `requestCellInfoUpdate`),
  `ConnectivityChannelHandler` (ağ değişimi olayları). Worker'lar sonuçları
  prefs kuyruğuna yazar; uygulama açılışta VE her ön plana dönüşte içeri alır
  (`ScheduledProbeImporter`, `BackgroundFindingsImporter`).
- Hızlı DNS (arayüzdeki ad "Hızlı DNS ve ping izleme"; kodda `PingStabilizerVpnService`): TUN `10.222.0.2/24`, tek
  rota sanal DNS `10.222.0.1/32`. UDP/53 korumalı soketle seçili çözücüye
  gider (hata → SERVFAIL, asla sessizlik); TCP/53 `DnsTcpBridge` ile
  çözülür (büyük yanıtlar, TC biti); başka TCP → RST, başka UDP → ICMP
  ulaşılamaz. Katı Özel DNS açıksa başlamaz, çalışırken açılırsa kapanır
  (`StabilizerNetworkState`); always-on desteklenmez (manifest). Başka VPN
  açıksa Dart önce onay ister. Prob saniyede bir (ekran açık veya
  görüşmede), aksi halde 10 sn'de bir. Uyarılar (`StabilizerAlertRules`):
  çevrimdışıyken değerlendirilmez; kayıp tekrarlamalı (≥3 ayrı patlama),
  gecikme bu ağın tabanına göre (son 300 cevaplı örneğin minimumu), jitter
  RFC 3550; sorun bitince bildirim kalkar (`Cleared`), ağ değişince
  sıfırlanır. Otomatik DNS seçimi varsayılan AÇIK. Başlatmadan önce
  (`checkBeforeStart`) çözücüler + ağın kendi DNS'i ölçülür
  (`DnsVerdict`): hiçbiri yanıt vermezse başlatılmaz; hiçbiri 50 ms altında
  değilse ya da ağın DNS'i zaten hızlıysa kullanıcıya açıklanır. Kullanıcı
  kapatmadan ölen tünel (`markRunning` / `consumeUnexpectedStop`) bir
  sonraki açılışta söylenir.
- Oyun ve görüşme oturumu (`lib/features/play_session/`, native
  `PlaySessionService`; `PingStabilizerPage`'in başında, Çöz → "Oyunda, görüşmede takılıyor"da
  herkese açık): uygulama seç → tek "Başlat". Önce ölçer (`LinkProbe`:
  modem ping'i radyo serbestken ve uyanıkken, internet, varsa mobil veri) ve
  `LinkAdvisor` karar verir: bağlantı dengeliyse kendisi başlar, değilse tek
  öneri + "Yine de başlat". Telefonun kendi uygulamaları hattı dolduruyorsa
  (`phoneBusy`) modem/hat suçlanmaz; duraklatma açıksa doğrudan başlar.
  Wi-Fi düşük gecikme kilidi Android 14+'da yalnız Torcav ekrandayken
  çalışır — ön plan servisi YETMEZ, bu yüzden küçük pencere (PiP,
  `PingHudActivity`) gerekir; pencere kapalıyken UI kilidin tutulduğunu
  söylemez (`lowLatency`). Duraklatma listesi saf `PausePlan`'dan çıkar:
  sistem uid'leri, Play servisleri, acil durum, arama/mesaj uygulamaları ve
  onlarla uid paylaşanlar duraklatılmaz; liste boşsa tünel kurulmaz (boş
  `addAllowedApplication` = bütün telefon). Başkasının VPN'i açıksa
  dokunulmaz; kendi DNS tüneli oturum süresince kapanır, sonra geri gelir.
  Her gecikme sıçraması modem ping'iyle tarafına ayrılır (`SessionMeter`:
  Wi-Fi / hat / mobil); biten oturum `SessionReviewer` ile tek öneriye iner.
  Oturumda Torcav'ın kendi arka plan işleri çalışmaz. Ekran 10 dk kapalı
  (görüşme yoksa) veya 4 saat → kendiliğinden biter. Kazanç yalnız ölçülmüşse
  söylenir (`LinkAdvisor.radioGain`: sırayla iki tur, ikisinde de görülmeli).
  `VpnService.prepare()` izin sormaktan fazlasını yapar: Torcav önceden
  onaylıysa başka uygulamanın VPN'ini sessizce keser — önce
  `StabilizerNetworkState.otherVpnActive`, sayfa açılışında asla. Kendi
  tünellerimiz adreslerinden tanınır.
- Ölçülmeyene "iyi / güvenli / düzeldi" denmez: hız hiç ölçülmediyse hüküm
  "bilinmiyor"; güvenlik puanı yalnız **bağlı ağın** puanıdır ve yoksa `null`
  (komşu ağ puanı düşürmez, olay/bildirim yalnız bağlı ve güvenilen ağlar
  için); rehber kontrolü ölçemediyse `notMeasured`; sağlık raporunda
  ölçülmeyen kadran toplamdan çıkar; port bakılmamış cihaz "bakılmadı"dır;
  konum izni yoksa sahte değerler okunmaz.
- Taramalar yalnız Wi-Fi/kabloda (`LocalLink`, yerel `torcav/local_link`);
  mobil veride operatör ağı yoklanmaz. Hedef alt ağ her taramada yeniden
  okunur (kullanıcının yazdığı hedefe dokunulmaz).
- `NetworkInfo` DI'da `CleanNetworkInfo` ile sarılıdır: `<unknown ssid>` ve
  `02:00:00:00:00:00` `null` olur. Üretici yer tutucuları (`VendorName`)
  kimseye üretici adı gibi verilmez; cihaz hakkında hiçbir bilgi yoksa tür
  tahmini yapılmaz (model yer tutucu metinden "IP Camera" uyduruyordu).
  Elle verilen tür/ad yalnız kalıcı kimliği (MAC ya da ağ adı) olan cihaza.
- Kanal önerisi yalnız 1/6/11, 36–48 ve 6 GHz PSC kanallarına, kendi ağın
  parazit sayılmadan ve belirgin fark varsa (`ChannelRatingEngine`).
- Arka plan hız örneği pakete ancak ağ imzası (ağ geçidi, DNS, DHCP, alan
  adı, IPv6 öneki) bilinen ev ağıyla eşleşirse sayılır
  (`HomeNetworkRegistry`).
- Deauth algılayıcısı yok: tarama sonucundan deauth görülemez. Aynı adlı,
  aynı şifrelemeli farklı donanım orta önemdedir, bildirim üretmez.
- Dil: yalnız kullanıcının açık seçimi saklanır, aksi halde telefonu izler.
  Geri: `back_handling.dart` herhangi bir navigatör geri gidebiliyorsa
  Android'e bildirir. Ekrandaki ondalıklar `num.fixed()`, yüzdeler
  `num.percent()` ile yazılır (`LocalNumber`); makine çıktıları (CSV/JSON)
  noktalı kalır. Kurum adı veren öneriler (BTK, e-Devlet) yalnız
  Türkiye'de görünür (`PhoneCountry`).
- Play: `targetSdk` 36. `ACCESS_BACKGROUND_LOCATION` ve
  `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` bilerek beyan edilmez (Play bu
  uygulama türüne vermiyor; `play_policy_test` denetler). Erişim noktası
  takibi bu yüzden kapalı ve gizlidir (`accessPointWatchAvailable`); pil için
  Ayarlar telefonun kendi sayfasını açar. Mağaza metinleri, beyanlar ve yayın
  adımları `docs/play/`'de; imza anahtarı depo dışında
  (`android/key.properties` yolunu gösterir).
- Android yedeklemesi kapalı (`allowBackup="false"`). 16 KB sayfa:
  `android/onnxruntime_16kb.gradle`; yeni yerel
  kitaplık eklerken APK'daki `.so` hizalarını denetle.
- Canlılık: Durum ekranı yalnız görünürken (`TickerMode` + yaşam döngüsü)
  sinyali 3 sn'de bir telsizden okur, `LiveScanService` ile 60 sn'de bir
  tarar (Android: 2 dk'da 4 tarama) ve ağ değişiminde yeniler. Tarama
  sonucu `startScan` sonrası taze sonuç gelene kadar beklenir; önbellekten
  gelen sonuç yeni snapshot olarak saklanmaz. Native DNS sorguları tek
  yerden (`DnsQuery.CANARY` = cloudflare.com) gider.

### Değişmez kurallar

- Stabilizer bildirim içeriği Dart'tan `updateConfig` ile itilen
  `StabilizerConfig` şablonlarından geçer; monitör bildirimleri
  `MonitoringWorker` prefs string'lerinden okunur. Cubit'lerden öneri
  bildirimi post edilmez — süreç ölünce kaybolur.
- Yeni UI string'leri `AppLocalizations` üzerinden eklenir; arb dosyaları
  `lib/core/l10n/` altında (TR/EN/DE/KU), `flutter gen-l10n` üretir.
- UI metinleri yeteneği abartmaz (bkz. Değişmezler → Dürüstlük).
