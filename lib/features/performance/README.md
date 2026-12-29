# Performance (Speed Test) Feature

HTTP tabanlı hız ölçümü: latency, jitter, download, upload ve "loaded latency" (buffer bloat).

## Bu Feature Ne İşe Yarıyor?

`performance` feature, kullanıcının internet bağlantısının **hızını ve kalitesini** ölçer. Speedtest.net / Fast.com benzerleriyle aynı ruhtadır ama Cloudflare'ın açık `speed.cloudflare.com` endpoint'lerini kullanır. Sonuçlar tarihçeye yazılır, Reports feature'ına beslenir.

Amaç: "yavaş internet" şikayetini ispata dönüştürmek ve sağlayıcı (ISP) ile pazarlık için zaman serisi delil üretmek.

## Yaptıkları Neler?

### Domain

- **SpeedTestProgress** entity: canlı ilerleme (phase, phaseProgress, liveMbps, latency, jitter, packetLoss, downloadMbps, uploadMbps, loadedLatencyMs).
- **SpeedTestResult** entity: nihai snapshot (DB'ye kaydedilir).
- **SpeedTestPhase** enum: `latency` → `download` → `upload` → `done`.
- **RunSpeedTestUsecase**: Bloc'un tetiklediği ana giriş.

- **SpeedTestFailure**: test ölçemeden bittiyse nedeni (`offline`, `serverBusy`). Başarısız test sonuç olarak kaydedilmez.
- **ThroughputMeter**: anlık hız (son 1 sn) ve ısınma payını saymayan ortalama.
- **LatencyStats**: medyan gecikme, geliş sırasına göre jitter.
- **ActivityFitEvaluator**: "Bu hız neye yeter?" — 4K, görüşme, oyun, büyük dosya için yeter / sınırda / yetmez ve nedeni.

### Data

- **SpeedTestRepositoryImpl**: saf `dart:io HttpClient`, 3. parti SDK yok.
  - **Gecikme**: 1 ısınma + 7 ölçülen ping; her cevap ayrı yayınlanır.
  - **İndirme**: 10 sn, 4 paralel akış; sırasında ayrı bağlantıdan yük altında gecikme.
  - **Yükleme**: 10 sn, 3 paralel akış; parça boyu hıza göre 64 KB–6 MB, yalnız sunucunun onayladığı bayt sayılır.
  - **İptal**: dinleyici ayrıldığında bütün soketler hemen kapanır.
- **SpeedTestHistoryRepositoryImpl**: SQLite tablosu ile geçmiş sonuçlar.

### Presentation

- **PerformanceBloc**: test akışını dinler, sonucu ölçüldüğü bağlantıyla kaydeder.
- **PerformancePage**: sahne → paket hükmü → "neye yeter?" → tek ana düğme → ayrıntılar → geçmiş.
- **SpeedTestStage** (`widgets/speed_stage/`): kadran (`SpeedDial`), adımlar (`SpeedLegs`), hız eğrisi (`SpeedRibbon`). Teşhis sayfası da aynısını kullanır.

## Hangi Özellik Eksik?

- **Sunucu seçimi yok**: her zaman Cloudflare; operatörün oraya yolu sonucu etkileyebilir.
- **IPv4/IPv6 ayrımı yok**: hangisiyle ölçüldüğü gösterilmiyor.
- **DNS / TCP / TLS süreleri** gecikmeden ayrıştırılmıyor.

## Etik / Legal Olarak Neler Eklenebilir?

- **Veri tüketim uyarısı**: testin yaklaşık 300-500 MB veri kullanacağı uyarısı mobil bağlantıda ZORUNLU olmalı (tüketici hakları — yanıltıcı hizmet sayılmaması için).
- **Sonuç net ölçüm değil bilgisi**: "bu değer ISS sözleşmenizdeki üst hız ile birebir karşılaştırılabilir değildir; Wi-Fi, cihaz performansı, Cloudflare PoP mesafesi etkiler" feragati sonuç ekranında.
- **Third-party data flow**: `speed.cloudflare.com` hedefine bağlanıldığı ve Cloudflare'ın IP'yi log'layabileceği gizlilik sayfasında belirtilmeli.
- **Tarihçe silme butonu**: `SpeedTestHistoryRepository`'nin `clear()` metoduna Settings'ten erişim (GDPR/KVKK data subject right).
- **Benchmark olarak resmi kabul edilmemesi**: ISS'e şikayet veya hukuki delil üretmek için kullanıcı, test yöntemi ve referans ölçümü (örn. cablolu test) birlikte belgelemesi gerektiği konusunda bilgilendirilmeli.
- **Bant genişliği politikası**: kullanıcı mobil veri paketinde sınırlıysa, "WiFi'de çalıştır" önerisi aktif olmalı.
- **Erişilebilirlik**: sesli okuma (screen reader) ile hızölçer ibresi yerine "downloadMbps: X" açık metin aktarımı.

## Hangi Sorunları Çözüyor?

- **Objektif ölçüm**: "internetim yavaş" → sayısal veri.
- **Trend**: tarihçe ile günün saatine göre değişimi görünür kılmak.
- **Bufferbloat awareness**: sadece peak throughput değil, "yüklüyken gecikme" de ölçülüyor — oyun/video konferans kalitesine dair bilgi.
- **Ücretsiz ve reklamsız**: Speedtest.net uygulamasındaki reklam/kayıt gereksinimi yok.
- **Reports entegrasyonu**: tarihçe PDF raporunda zaman serisi grafiği olarak kullanılıyor.
- **ISP pazarlık gücü**: "sözleşmemde 100 Mbps var ama 7 gün boyunca ortalama 28 Mbps ölçtüm" gibi kanıtlı veriye yaslanan destek talepleri.
