# Heatmap

"Bir odada çekmiyor" şikâyetinin cevabı: evi gez, nerede zayıf olduğunu haritada gör, tek öneriyi oku.

## Akış

`HeatmapPage`: tek düğme → `WalkView` (tek yönerge, adım attıkça büyüyen harita, "Bitir") → `WalkResultPanel` (tek öneri).

## Nasıl çalışır

- **Konum**: `DeadReckoningEngine` ivmeölçerden adımları sayar, pusula ve jiroskopla yönü izler. Başlangıç noktasına göredir; GPS ve kamera kullanılmaz. Kat değişimi barometreden.
- **Sinyal**: `SignalTracker` bağlı erişim noktasının RSSI değerini okur. Telefon başka bir yayına geçerse kayıt durur (`SurveyGate`).
- **Kayıt**: `HeatmapManager` ikisini birleştirir; oturumlar yalnız telefondaki şifreli veritabanında durur.
- **Öneri**: `HeatmapPlacementService`. Sekiz noktadan azıyla hüküm verilmez.
- **Renk**: `signalGradientColor` sabit ölçektedir, yürüyüşe göre gerilmez.
- **Ekran**: yürüyüş boyunca `ScreenAwake` ile açık tutulur; kararırsa sensörler durur.

## Sınırlar

- Adım sayımıyla konum kabacadır ve uzun yürüyüşte kayar; aynı yere dönünce düzelmez. Harita "hangi taraf zayıf"ı gösterir, kat planı değildir.
- Yalnız telefonun bağlı olduğu ağ ölçülür.

Kameralı (ARCore) takip 2026-12-30'da çıkarıldı: Google, ARCore kullanan her uygulamada kullanıcı/cihaz kimliği ve kullanım verisi topluyor; bu, uygulamanın gizlilik sözüyle bağdaşmıyordu.
