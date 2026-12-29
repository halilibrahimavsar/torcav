import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/l10n/locale_cubit.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';

class _Storage extends Mock implements HiveStorageService {}

void main() {
  late _Storage storage;
  final box = <String, String>{};

  setUp(() {
    box.clear();
    storage = _Storage();
    when(
      () => storage.get<String>(any()),
    ).thenAnswer((c) => box[c.positionalArguments.first as String]);
    when(() => storage.save(any(), any<dynamic>())).thenAnswer((c) async {
      box[c.positionalArguments.first as String] =
          c.positionalArguments[1] as String;
    });
    when(() => storage.delete(any())).thenAnswer((c) async {
      box.remove(c.positionalArguments.first as String);
    });
  });

  LocaleCubit cubitOn(WidgetTester tester, String phone) {
    tester.platformDispatcher.localesTestValue = [Locale(phone)];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final cubit = LocaleCubit(storage);
    addTearDown(cubit.close);
    return cubit;
  }

  testWidgets('without a choice the app follows the phone', (tester) async {
    final cubit = cubitOn(tester, 'tr');
    expect(cubit.state.languageCode, 'tr');
    expect(box, isEmpty, reason: 'nothing was chosen, nothing is saved');

    tester.platformDispatcher.localesTestValue = const [Locale('de')];
    await tester.pump();
    expect(cubit.state.languageCode, 'de');
  });

  testWidgets('a choice stays until "system default"', (tester) async {
    final cubit = cubitOn(tester, 'tr');
    await cubit.setLocale(const Locale('ku'));
    tester.platformDispatcher.localesTestValue = const [Locale('de')];
    await tester.pump();
    expect(cubit.state.languageCode, 'ku');

    await cubit.followSystemLocale();
    expect(cubit.state.languageCode, 'de');
    expect(cubit.followsSystem, isTrue);
  });

  testWidgets('a language saved before, unlike the phone, is kept', (
    tester,
  ) async {
    box['app_locale'] = 'de';
    final cubit = cubitOn(tester, 'tr');
    expect(cubit.state.languageCode, 'de');
    expect(cubit.followsSystem, isFalse);
  });

  testWidgets('one saved as the phone language is not a choice', (
    tester,
  ) async {
    box['app_locale'] = 'tr';
    final cubit = cubitOn(tester, 'tr');
    expect(cubit.followsSystem, isTrue);
  });
}
