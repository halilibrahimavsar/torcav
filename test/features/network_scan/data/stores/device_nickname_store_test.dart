import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:torcav/features/network_scan/data/stores/device_nickname_store.dart';

void main() {
  late Directory dir;
  late DeviceNicknameStore store;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('torcav_nick_test');
    Hive.init(dir.path);
    final rng = Random(1);
    await Hive.openBox(
      'torcav_preferences',
      encryptionCipher: HiveAesCipher(
        List<int>.generate(32, (_) => rng.nextInt(256)),
      ),
    );
    store = DeviceNicknameStore(HiveStorageService());
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test('names round-trip regardless of MAC case', () async {
    await store.set('aa:bb:cc:dd:ee:ff', "  Ayşe'nin tableti ");
    expect(store.get('AA:BB:CC:DD:EE:FF'), "Ayşe'nin tableti");
  });

  test('an empty name clears the nickname', () async {
    await store.set('AA:BB:CC:DD:EE:FF', 'TV');
    await store.set('AA:BB:CC:DD:EE:FF', '   ');
    expect(store.get('AA:BB:CC:DD:EE:FF'), isNull);
  });

  test('names are capped at maxLength', () async {
    await store.set('AA:BB:CC:DD:EE:FF', 'x' * 100);
    expect(
      store.get('AA:BB:CC:DD:EE:FF')!.length,
      DeviceNicknameStore.maxLength,
    );
  });

  test('the hidden-MAC placeholder cannot be named', () async {
    await store.set('00:00:00:00:00:00', 'Everyone');
    expect(store.get('00:00:00:00:00:00'), isNull);
    expect(DeviceNicknameStore.canName('00:00:00:00:00:00'), isFalse);
  });

  test('clearAll removes every nickname and nothing else', () async {
    await store.set('AA:BB:CC:DD:EE:01', 'TV');
    await store.set('AA:BB:CC:DD:EE:02', 'Printer');
    await HiveStorageService().save('unrelated', 1);

    await store.clearAll();

    expect(store.get('AA:BB:CC:DD:EE:01'), isNull);
    expect(store.get('AA:BB:CC:DD:EE:02'), isNull);
    expect(HiveStorageService().get<int>('unrelated'), 1);
  });
}
