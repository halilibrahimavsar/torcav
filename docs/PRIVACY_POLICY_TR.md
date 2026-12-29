# Torcav Gizlilik Politikası

**Yürürlük tarihi:** 30.12.2026 · **Uygulama sürümü:** 1.0 · [English](index.html)

Bu politika Android için Torcav uygulamasını (`dev.halilibrahim.torcav`) kapsar. Herkese açık adresi: https://halilibrahimavsar.github.io/torcav-privacy/.

## Kısaca

- Hesap, bulut depolama, reklam, analiz ve çökme raporlama hizmeti yok.
- Torcav'ın ölçtükleri ve buldukları telefonunda şifreli saklanır, başka hiçbir yerde tutulmaz.
- Bir bağlantıyı ölçmek için telefonun bir yere bağlanması gerekir. Tam liste 3. bölümdedir. Bu sunucular, bağlandığın her sunucu gibi genel IP adresini görür. Torcav seni, telefonunu ya da ağını tanıtan bir bilgi eklemez.
- Torcav, Android'in VPN arayüzünü yalnız telefonunda çalışan iki isteğe bağlı işlev için kullanır. Torcav'a ait bir VPN sunucusu yoktur.
- Ayarlar'daki **Bütün verilerimi sil** ile her şeyi silebilirsin.

## 1. Sorumlu kim

Torcav'ı bireysel geliştirici Halil İbrahim Avşar (Türkiye) yapar; veri sorumlusu da odur. İletişim: `halirlnj@gmail.com`.

## 2. Telefonunda neler okunur ve saklanır

| Ne | Neden | Süre |
|---|---|---|
| Çevredeki Wi-Fi ağları: ad, erişim noktası adresi (BSSID), sinyal, kanal, güvenlik türü | Sinyal ve kanal önerisi, kendi ağının güvenlik kontrolü | Varsayılan 30 gün (7-365 arası seçilir) |
| Taradığında ağındaki cihazlar: IP ve MAC adresi, ad, üretici, açık portlar | Kimin bağlı olduğunu ve tanınmayanları göstermek. Aynı ağdaki başkalarının cihazları da olabilir | Varsayılan 30 gün; verdiğin adlar sen silene kadar |
| Hız ve görüşme kalitesi sonuçları, hangi bağlantıda ölçüldükleri | Yavaşlığın nedenini bulmak, ödediğin hızla karşılaştırmak | Varsayılan 30 gün |
| Güvenlik bulguları ve kontrol sonuçları | Uyarılar ve geçmiş | Varsayılan 30 gün |
| Sinyal haritası: başladığın yere göre konumlarda sinyal gücü | Evdeki zayıf noktaları göstermek. Konum hareket sensörlerinden ve pusuladan çıkarılır; GPS de kamera da kullanılmaz | Varsayılan 30 gün |
| Mobil bağlantı: operatör, nesil, sinyal | Wi-Fi ile mobil veriyi karşılaştırmak | Hız sonuçlarıyla birlikte |
| Simgesi olan uygulamaların listesi | Oyun ya da görüşme oturumunun uygulamasını ve duraklatılacakları seçmek. Listenin kendisi saklanmaz; son seçimlerin ayarlarla birlikte durur | Uygulamayı kaldırana kadar |
| Ayarlar, girdiğin paket hızı dahil | Uygulamanın senin istediğin gibi çalışması | Uygulamayı kaldırana kadar |

Veritabanı şifrelidir, anahtarı telefonun anahtar deposundadır. Torcav için Android bulut yedeklemesi kapalıdır. Dışa aktardığın dosyalar (PDF, CSV, JSON) yalnız senin gönderdiğin yere gider.

**Konum izni.** Android, bu izin olmadan Wi-Fi adlarını ve tarama sonuçlarını uygulamalardan gizler. Torcav izni yalnız bunun için ve yalnız uygulamayı kullanırken kullanır. GPS koordinatlarını okumaz, nerede olduğunu kaydetmez, uygulama kapalıyken konum kullanmaz.

## 3. Uygulama nerelere bağlanır

| Adres | Ne zaman | Ne alır |
|---|---|---|
| `speed.cloudflare.com` | Hız testi ya da "Ölç ve iyileştir" çalıştırdığında. "Günde iki kez hızını ölç"ü açarsan arka planda da; yalnız Wi-Fi'da, her seferinde en fazla 100 MB | İçeriği olmayan test verisi |
| `connectivitycheck.gstatic.com` | Ağın gerçekten internete ulaşıp ulaşmadığına bakarken; arka plan izlemeyi açarsan yaklaşık 30 dakikada bir | Android'in de yaptığı düz bir istek |
| `1.1.1.1`, `8.8.8.8`, `9.9.9.9`, `208.67.222.222`, `94.140.14.14` (genel DNS sunucuları) ve `cloudflare-dns.com` | DNS testinde, en hızlı DNS seçilirken, oyun ya da görüşme oturumunda gecikme ölçülürken, arka plan kontrolünde kendi DNS'in yanıt vermezse | Sabit test adları için küçük sorgular |
| `stun.l.google.com`, `stun1.l.google.com` | Görüşme kalitesi testini başlattığında | Görüşme uygulamalarının da gönderdiği küçük paketler |
| `api.pwnedpasswords.com` | Bir parolanın sızıp sızmadığına baktığında | Parolanın SHA-1 özetinin ilk 5 karakteri. Parola ve tam özeti telefondan çıkmaz |

DNS testlerinde şu adlar yalnız sorulur, bağlantı kurulmaz: `google.com`, `cloudflare.com`, `whoami.akamai.net` (hangi DNS sunucusunun yanıt verdiği), `dnssec-failed.org` (DNSSEC'i sınayan, bilerek geçersiz bir ad) ve var olmayan rastgele bir ad (DNS ele geçirme testi).

Kendi ağında Torcav modemine ve tarama başlattığında ağdaki cihazlara bağlanır.

Bu sayfa ya da modeminin ayar sayfası gibi dokunduğun bağlantılar tarayıcında açılır.

Bu hizmetleri işletenlerin kendi politikaları vardır: [Cloudflare](https://www.cloudflare.com/privacypolicy/), [Google](https://policies.google.com/privacy), [Quad9](https://quad9.net/privacy/policy/), [OpenDNS (Cisco)](https://www.cisco.com/c/en/us/about/legal/privacy-full.html), [AdGuard](https://adguard-dns.io/en/privacy.html), [Have I Been Pwned](https://haveibeenpwned.com/Privacy).

## 4. İki VPN işlevi

İkisi de sen başlatana kadar kapalıdır, ikisi de önce sorar, ikisi de trafiği bize ait bir sunucuya göndermez.

**Hızlı DNS.** Çalışırken telefonunun aradığı site adları, ağının kullandığı sunucu yerine senin ya da uygulamanın seçtiği genel DNS sunucusuna (Cloudflare, Google, Quad9 ya da OpenDNS) gider. O sunucu bu yüzden aranan adları ve IP adresini görür. Sorgular sıradan DNS gibi şifresiz gider. Torcav bunları saklamaz. Web sayfaları, oyunlar ve görüşmeler tünele girmez.

**Diğer uygulamaları duraklatma.** Oyun ya da görüşme oturumunda diğer uygulamaların internetini duraklatabilirsin. Tünele yalnız duraklatılan uygulamalar girer ve bağlantıları orada reddedilir. Trafikleri okunmaz, saklanmaz, iletilmez. Kullandığın uygulama, aramalar ve mesajlar girmez. Oturum bitince hepsi yeniden bağlanır.

Hızlı DNS'in yukarıdaki DNS sunucusuna gönderdiği sorgular dışında tüneldeki hiçbir şey kimseye gitmez. Reklam için kullanılmaz, satılmaz.

## 5. İzinler

| İzin | Ne için | Gerekli mi |
|---|---|---|
| Konum, yakındaki Wi-Fi cihazları | Wi-Fi adları ve tarama sonuçları (2. bölüm) | İsteğe bağlı; yoksa Wi-Fi adları ve taramalar eksik kalır |
| Bildirimler | Arka plan izlemenin uyarıları; bir VPN işlevi çalışırken görünen bildirim | İsteğe bağlı |
| VPN (Android'in kendi onayı) | 4. bölümdeki iki işlev | İsteğe bağlı |
| İnternet, ağ ve Wi-Fi durumu, uyanık tutma, ön plan servisi | Ölçüm ve senin başlattığın oturumun sürmesi | Kurulumda verilir |

Torcav rehber, mesaj, arama kaydı, kamera, mikrofon, telefon durumu, dosya ya da arka planda konum izni istemez.

## 6. Paylaşım

Hiçbir şey satılmaz, reklamcılara ya da veri simsarlarına verilmez. 3. bölümdeki teknik bağlantılar ve 4. bölümdeki DNS sunucusu dışında veri telefondan yalnız sen bir raporu paylaştığında çıkar.

## 7. Silme

Ayarlar'daki **Bütün verilerimi sil**; taramaları, cihazları, verdiğin adları, hız testlerini, güvenlik bulgularını, sinyal haritalarını, oturum geçmişini ve uygulama alanındaki dışa aktarılmış kopyaları siler. Geri alınamaz. Uygulamayı kaldırmak kalanını da siler. Bizde silinecek bir kopya yoktur.

## 8. Hakların

KVKK'nın 11. maddesi ve GDPR'nin 15-22. maddeleri uyarınca erişim, düzeltme, silme ve taşınabilirlik isteyebilir, itiraz edebilirsin. Veri yalnız telefonunda olduğu için silme ve dışa aktarma uygulamanın içindedir. Diğer talepler için `halirlnj@gmail.com` adresine yaz; 30 gün içinde yanıt alırsın. Kişisel Verileri Koruma Kurulu'na ([kvkk.gov.tr](https://www.kvkk.gov.tr)) ya da ülkendeki veri koruma kurumuna şikâyette bulunabilirsin.

## 9. Çocuklar

Torcav 13 yaş altına yönelik değildir.

## 10. Tarayabileceğin ağlar

Yalnız kendi ağını ya da taramana izin verilen ağları tara. Başka ağları taramak yasaya aykırı olabilir.

## 11. Değişiklikler

Değişiklikler bu sayfada yeni tarihle yayınlanır. Verinin işlenme şekli değişirse uygulama bunu değişiklik yürürlüğe girmeden söyler.
