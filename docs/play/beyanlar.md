# Play Console cevapları

Sürüm 1.0.0 (1), 30.12.2026. Forma yapıştırılacak metinler İngilizcedir; incelemeyi yapanlar onu okur. Kod değişip buradaki bir cümle yanlış kalırsa önce burası, sonra form düzeltilir.

## Uygulama bilgileri

| Alan | Cevap |
|---|---|
| Varsayılan dil | Türkçe (tr-TR); ayrıca en-US, de-DE |
| Uygulama / oyun | Uygulama |
| Ücretsiz / ücretli | Ücretsiz |
| Kategori | Araçlar (Tools) |
| Paket adı | `dev.halilibrahim.torcav` |
| İletişim e-postası | halirlnj@gmail.com |
| Gizlilik politikası | https://halilibrahimavsar.github.io/torcav-privacy/ |
| Reklam | Hayır |
| Reklam kimliği | Kullanmıyor (manifestte `AD_ID` yok) |
| Uygulama erişimi | Tüm işlevler özel erişim olmadan kullanılabilir (giriş yok) |
| Hedef kitle | 13–15, 16–17, 18+ (13 altı seçilmez; uygulama 13+ onayı ister) |
| Çocuklara hitap ediyor mu | Hayır |
| Haber / devlet / finans / sağlık uygulaması | Hayır |

## İçerik derecelendirmesi (IARC)

Kategori: "All other app types". Şiddet, cinsellik, dil, madde, kumar, kullanıcı içeriği, kullanıcılar arası iletişim, konum paylaşımı, dijital satın alma: hepsi **Hayır**. İnternette gezdiren bir tarayıcı değildir: **Hayır**.

## VPN hizmeti (VpnService) beyanı

**Is VPN the core functionality of your app?** No.

**Which permitted use applies?** Network-related tools. İkinci seçenek işaretlenebiliyorsa: Device security (app-level firewall).

**Description**

> Torcav is a home network diagnostics app. It uses VpnService for two optional functions, both off by default, both running only on the device. There is no Torcav VPN server and no traffic is sent to us.
>
> 1. Fast DNS. The tunnel has a single route: a virtual DNS address (10.222.0.1/32). The system's DNS lookups are forwarded to the public resolver selected on screen (Cloudflare, Google, Quad9 or OpenDNS) and the round-trip time is shown. Web, game and call traffic never enters the tunnel.
>
> 2. Game and call session. During a session the user can pause the internet of their other apps. Only those apps are added to the tunnel (addAllowedApplication), and their connections are refused on the device. The app being used, phone calls and SMS are never added. Their traffic is not read, stored or forwarded. All apps reconnect when the session ends; it also ends by itself after the screen has been off for 10 minutes, or after 4 hours.
>
> Before Android's VPN prompt the app shows an in-app disclosure that must be accepted. Declining it, or declining Android's prompt, starts nothing, and the disclosure is shown again on the next attempt.

**What data does the VPN collect or share?**

> Fast DNS: the domain names the device looks up are forwarded to the public DNS resolver the user selected, because that is the function. They are not logged, stored or sent to the developer. Game and call session: none.

**Is VPN used to redirect or manipulate traffic of other apps for monetization?** No.

**Is traffic encrypted from the device to the VPN endpoint?** The tunnel endpoint is the device itself; no traffic leaves the device to a VPN endpoint. DNS lookups continue to the selected public resolver as standard DNS (UDP/53).

**Video:** `docs/play/video/vpn-declaration.mp4` (liste dışı YouTube bağlantısı)

## Ön plan hizmeti beyanı (FOREGROUND_SERVICE_SPECIAL_USE)

**`local_ping_stabilizer_tunnel`** (`PingStabilizerVpnService`)

> The user switches on "Fast DNS". The service keeps the local DNS tunnel open and shows live latency in its notification, which also has a stop button. If the system deferred or stopped it, the device's DNS lookups would fail mid-use, so it must start immediately and run until the user stops it. No other foreground service type describes a user-started local VPN tunnel. To trigger it: Solve tab > "Games or calls stutter" > "Fast DNS and live view" > switch on > accept.

**`local_play_session_pause_other_apps`** (`PlaySessionService`)

> The user picks a game or call app and presses Start. For the length of that session the service keeps the chosen background apps paused, keeps the Wi-Fi radio awake and shows latency. If deferred, the user would already be in the game or call without the effect they asked for; if interrupted, paused apps would reconnect in the middle of it. The user ends it from the app or the notification. To trigger it: Solve tab > "Games or calls stutter" > Pick an app > Start > accept.

**Video:** aynı video, ikinci yarısı.

## Veri güvenliği (Data safety)

**Does your app collect or share any of the required user data types?** Yes

**Is all of the user data collected by your app encrypted in transit?** No. Hızlı DNS sorguları sıradan DNS olarak şifresiz gider; "evet" demek yanlış olur.

**Account creation:** My app does not allow users to create an account.

**Do you provide a way for users to request that their data is deleted?** No. Geliştiricide hiç veri yoktur; telefondakini Ayarlar > "Bütün verilerimi sil" siler.

| Veri türü | Toplanıyor | Paylaşılıyor | Geçici | Zorunlu mu | Amaç |
|---|---|---|---|---|---|
| Web browsing history | Evet | Hayır | Hayır (DNS sağlayıcısı kısa süre günlük tutabilir) | İsteğe bağlı | App functionality |

Neden bu satır: Hızlı DNS açıkken telefonun aradığı site adları kullanıcının seçtiği genel DNS'e gider. Google "toplama"yı "cihaz dışına iletme" diye tanımlar. Paylaşım "hayır", çünkü aktarım kullanıcının başlattığı ve önceden açıklanan işlevin kendisidir.

Beyan edilmeyenler ve nedeni (hepsi yalnız telefonda işlenir, dışarı gitmez):

| Veri | Neden beyan edilmiyor |
|---|---|
| Konum | GPS okunmaz; izin yalnız Wi-Fi adları için gerekir |
| Ağ adı, BSSID, MAC adresleri, cihaz adları | Şifreli yerel veritabanında kalır |
| Yüklü uygulamalar | Yalnız başlatıcı simgesi olanlar (`<queries>`), seçim ekranı için; saklanmaz |
| Hız ve sinyal ölçümleri | Yerel; dışa aktarma kullanıcının kendi eylemidir |
| Parola kontrolü | Parola gitmez; SHA-1 özetinin ilk 5 karakteri gider (k-anonimlik) |

## Sürüm notları (en çok 500 karakter)

**tr-TR**
> İlk sürüm. İnternetinin neden yavaş olduğunu ölçer, nedenini kanıtıyla söyler ve yapabileceğin tek adımı gösterir. Evdeki zayıf noktaları haritalar, Wi-Fi'ına kimlerin bağlı olduğunu listeler, ödediğin hızı ölçülenle karşılaştırır.

**en-US**
> First release. Measures why your internet is slow, names the cause with evidence and shows the one step you can take. Maps weak spots at home, lists who is on your Wi-Fi and compares the speed you pay for with the speed you get.

**de-DE**
> Erste Version. Misst, warum dein Internet langsam ist, nennt die Ursache mit Beleg und zeigt den einen Schritt, den du tun kannst. Zeigt schwache Stellen in der Wohnung und Geräte im WLAN und vergleicht bezahltes mit gemessenem Tempo.

## Yalnız hesap sahibinin cevaplayabileceği sorular

- Geliştirici sözleşmesi ve Play App Signing koşulları
- ABD ihracat yasaları onayı (uygulama yalnız standart şifreleme kullanır)
- AB Dijital Hizmetler Yasası: satıcı (trader) olup olmadığın. Uygulama ücretsiz, reklamsız ve satın almasızdır; ileride para kazanırsa bu cevap değişir ve adresin mağazada görünür
