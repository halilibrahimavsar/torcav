import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/play_session/data/datasources/play_session_channel.dart';
import 'package:torcav/features/play_session/domain/entities/link_check.dart';
import 'package:torcav/features/play_session/domain/entities/play_app.dart';
import 'package:torcav/features/play_session/domain/entities/play_session.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const method = MethodChannel('torcav/play_session');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  void answer(Map<String, Object?> replies) {
    messenger.setMockMethodCallHandler(
      method,
      (call) async => replies[call.method],
    );
    addTearDown(() => messenger.setMockMethodCallHandler(method, null));
  }

  test('without a native side everything is quietly empty', () async {
    final channel = PlaySessionChannel();
    expect(await channel.apps(), isEmpty);
    expect((await channel.check()).link, CheckedLink.none);
    expect(await channel.lastSession(), isNull);
    expect((await channel.preflight()).canFloat, isFalse);
  });

  test('apps and the check are read as the native side sends them', () async {
    answer({
      'listApps': [
        {'package': 'a.game', 'label': 'Game', 'kind': 'game'},
        {'package': 'b.talk', 'label': 'Talk', 'kind': 'talk'},
        {'package': 'c.other', 'label': 'Other', 'kind': 'other'},
      ],
      'check': {
        'transport': 'wifi',
        'modemDozing': [3.0, null],
        'modemAwake': [2.0, 2.5],
        'internet': [20.0, 21.0],
        'mobile': null,
        'band': 2437,
        'phoneMbps': 17.5,
      },
    });
    final channel = PlaySessionChannel();
    expect((await channel.apps()).map((a) => a.kind), PlayAppKind.values);
    final check = await channel.check();
    expect(check.link, CheckedLink.wifi);
    expect(check.modemDozing.lost, 1);
    expect(check.mobile, isNull);
    expect(check.on24Ghz, isTrue);
    expect(check.phoneMbps, 17.5);
  });

  test('live state and summary survive the trip', () {
    expect(PlaySessionChannel.parseLive({'running': false}), isNull);
    final live = PlaySessionChannel.parseLive({
      'running': true,
      'focusLabel': 'Game',
      'startedAt': 1000,
      'pausedCount': 12,
      'latencyMs': 31.4,
      'side': 'line',
      'onWifi': true,
      'lowLatency': true,
    });
    expect(live!.side, LagSide.line);
    expect(live.pausedCount, 12);
    expect(live.onWifi, isTrue);

    final summary = PlaySessionChannel.parseSummary(
      '{"label":"Game","startedAt":0,"endedAt":600000,"answered":590,'
      '"lost":2,"medianMs":31,"p95Ms":48,"wifiSpikes":2,"lineSpikes":0}',
    );
    expect(summary!.length, const Duration(minutes: 10));
    expect(summary.spikes, {LagSide.wifi: 2});
    expect(PlaySessionChannel.parseSummary('nonsense'), isNull);
  });
}
