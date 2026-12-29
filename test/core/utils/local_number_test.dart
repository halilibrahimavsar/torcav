import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/utils/local_number.dart';

void main() {
  tearDown(() => LocalNumber.language = 'en');

  test('numbers and percents follow the language', () {
    String shown(String language) {
      LocalNumber.language = language;
      return '${1.5.fixed(1)} ${53.percent()} ${2.5.percent(1)}';
    }

    expect(shown('en'), '1.5 53% 2.5%');
    expect(shown('tr'), '1,5 %53 %2,5');
    expect(shown('ku'), '1,5 %53 %2,5');
    expect(shown('de'), '1,5 53\u00A0% 2,5\u00A0%');
  });
}
