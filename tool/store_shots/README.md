# Mağaza görüntüleri

`main_demo.dart` uygulamanın kendisini örnek bir ev ağı üzerinde açar. Yalnız telefonun bildireceği ham veriler (ağlar, sinyal, hız sayıları, cihazlar) örnektir; hüküm, metin ve çizim uygulamanın gerçek kodudur. Böylece kimsenin ev ağı mağazada görünmez ve görüntüler her sürümde aynı biçimde yenilenir.

```bash
flutter build apk --release -t tool/store_shots/main_demo.dart --target-platform android-x64
adb shell cmd locale set-app-locales dev.halilibrahim.torcav --user 0 --locales tr-TR   # örnek evin dili de değişir
adb shell setprop debug.torcav.slow 1   # paketinin üçte birini alan hat
```

Bu giriş noktası yayın paketine girmez.

Çekilen ham ekranlar (`tr_1.png` … `de_7.png`) çerçevelenir; tanıtım görseli ayrı çizilir:

```bash
python3 tool/store_shots/render.py phone <ham ekran klasörü>
python3 tool/store_shots/render.py feature
```
