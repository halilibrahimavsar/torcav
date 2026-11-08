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
- **Profesyonel**: Derinlik ister — spektrum, topoloji, canlı RSSI, AR ısı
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
yalnızca kendi cihazındaki trafiği etkileyen lokal-VPN iyileştirmeleri
(DNS değişimi). Stabilizer başka uygulamaların trafiğini önceliklendirmez
(QoS yok) — tünele yalnızca bilinen DNS çözücülerine giden /32 rotalar girer;
UI bunun ötesini iddia etmez.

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
  `api.pwnedpasswords.com` (k-anonimlik ile parola sızıntı kontrolü).

  Ayrıca, teşhis sırasında birkaç alan adı **çözümlenir** — bağlantı
  kurulmaz, yalnızca çözümleyiciye sorulur: `google.com` ve
  `cloudflare.com` (canary; DNS'in çalıştığını doğrulamak),
  `debug.opendns.com` (çözümleyici kimliği), ve rastgele üretilen bir
  `*.com` adı (NXDOMAIN ele geçirme testi). Bunların hepsi DNS testinin
  çalışması için zorunlu; ağdaki bir gözlemciye görünürler, bu yüzden
  burada ve gizlilik politikası sayfasında listelenirler.

  Kullanıcının kendi tarayıcısında açtığı dış bağlantılar (gizlilik
  politikası sayfası, modem yönetim arayüzü) bu listenin kapsamı
  **dışındadır** — uygulama o adreslere kendisi bağlanmaz.

  Yeni bir dış uç eklemek bu listeyi VE uygulamadaki gizlilik politikası
  sayfasını güncellemeyi gerektirir.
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
flutter test        # ~880 test. DİKKAT: bu yolda Dart derleyicisi de çöküyor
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
- Navigasyon: 3 sekme (Durum / Cihazlar / Araçlar) —
  `lib/features/app_shell/`. Durum = tek hüküm + tek aksiyon
  (`StatusSummaryBuilder`), aksiyon `FixGuidePage` çözüm rehberine gider.
  Araçlar soruya göre gruplar (Hız, Kapsama, Güvenlik, Kanıt); uzman
  araçları yalnız `isProMode` (Uzman görünümü) açıkken listelenir.
- Görsel dil "sakin asistan": tek aile Outfit, cümle düzeni, neon/glow/HUD
  yok. Renkler `ColorScheme` + `SemanticColors`'tan okunur; kontrast testi
  (`semantic_colors_contrast_test`) yeni tonu da denetler.
- Native katman (`android/app/src/main/kotlin/dev/halilibrahim/torcav/`):
  `PingStabilizerVpnService` + `StabilizerAlertEngine` (uyarı kuralları native
  çalışır), `MonitoringWorker` (WorkManager arka plan kontrolü — iki katman:
  konumsuz internet/DNS/sinyal kontrolü (`ConnectivityRules`) her zaman;
  erişim noktası takibi (`MonitorRules`) yalnız "her zaman" konum izniyle,
  çünkü Android 10+ arka planda tarama sonucunu ve BSSID'yi gizler),
  `SpeedProbeWorker` (arka plan hız örneklemesi; yalnız UNMETERED ağda, hız
  oturunca durur, en fazla 100 MB — `SpeedProbeEstimator`),
  `CellularChannelHandler` (operatör/nesil/sinyal; API 29+ `requestCellInfoUpdate`),
  `ConnectivityChannelHandler` (ağ değişimi olayları). Worker'lar sonuçları
  prefs kuyruğuna yazar; uygulama açılışta VE her ön plana dönüşte içeri alır
  (`ScheduledProbeImporter`, `BackgroundFindingsImporter`).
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
