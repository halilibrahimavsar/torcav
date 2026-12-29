# Yayın adımları

Hesap kişisel ve 13 Kasım 2023'ten sonra açıldı. Google bu hesaplarda üretimden önce kapalı test ister: **en az 12 kişi, kesintisiz 14 gün**.

## 1. Paket

```bash
# ASCII bir yolda (CLAUDE.md > Komutlar)
flutter build appbundle --release
```

Çıktı `build/app/outputs/bundle/release/app-release.aab`. İmza `android/key.properties` üzerinden gelir; anahtar depoda değildir. Her yüklemede `pubspec.yaml` içindeki `+N` artar.

## 2. Play Console, sırayla

1. **Uygulama oluştur**: ad `Torcav: Wi-Fi ve hız testi`, dil Türkçe, uygulama, ücretsiz.
2. **Test > Kapalı test > yeni sürüm**: Play App Signing'i kabul et, `.aab` dosyasını yükle, sürüm notlarını yapıştır.
3. **Uygulama içeriği**: `beyanlar.md` içindeki cevaplar (gizlilik, reklam, erişim, derecelendirme, hedef kitle, veri güvenliği, ön plan hizmeti, VPN).
4. **Mağaza girişi**: `listing/<dil>/` metinleri, `graphics/` görselleri.
5. **Ülkeler**: Türkiye (metinler Türkiye dışında da doğru; sonra genişletilebilir).
6. **Test kullanıcıları**: e-posta listesi oluştur, katılım bağlantısını paylaş.
7. İncelemeye gönder.

## 3. Test süresi

- 12 kişi *katılmış* ve 14 gün boyunca *katılı kalmış* olmalı. Biri ayrılıp sayı 12'nin altına düşerse süre bozulur; 15-20 kişi çağır.
- Testçiler uygulamayı kurup birkaç kez açsın, geri bildirim versin. Üretim başvurusunda Google ne öğrendiğini ve neyi değiştirdiğini sorar; gelenleri not et.
- Süre dolunca **Kontrol paneli > Üretim erişimi için başvur**.

## 4. Davet metni

> Merhaba! Torcav adında bir Android uygulaması yaptım: internetin neden yavaş olduğunu ölçüp söylüyor. Yayınlanabilmesi için 14 gün boyunca telefonunda kurulu kalması gereken test kullanıcılarına ihtiyacım var.
>
> 1. Bana Google Play'de kullandığın e-posta adresini yaz.
> 2. Göndereceğim bağlantıda "Test kullanıcısı ol" düğmesine bas, sonra uygulamayı Play'den kur.
> 3. 14 gün boyunca silme; arada bir aç ve gördüğün hatayı ya da anlamadığın yeri bana yaz.
>
> Ücretsiz, reklamsız ve hesap istemiyor. Ölçümler telefonunda kalıyor.

## 5. Görselleri yenilemek

`tool/store_shots/README.md`.
