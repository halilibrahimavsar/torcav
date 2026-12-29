import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Drives Android's predictive back gesture the way the engine does: as
/// messages on the `flutter/backgesture` channel.
class BackGesture {
  const BackGesture(this.tester);

  final WidgetTester tester;

  static const int leftEdge = 0;
  static const int rightEdge = 1;

  Future<void> _send(String method, [Map<String, Object?>? arguments]) {
    final message = const StandardMethodCodec().encodeMethodCall(
      MethodCall(method, arguments),
    );
    return tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/backgesture',
      message,
      (_) {},
    );
  }

  Future<void> start({double y = 300, int edge = leftEdge}) async {
    await _send('startBackGesture', {
      'touchOffset': <double>[5, y],
      'progress': 0.0,
      'swipeEdge': edge,
    });
    await tester.pump();
  }

  Future<void> update(
    double progress, {
    double y = 300,
    int edge = leftEdge,
  }) async {
    await _send('updateBackGestureProgress', {
      'touchOffset': <double>[5 + 300 * progress, y],
      'progress': progress,
      'swipeEdge': edge,
    });
    await tester.pump();
  }

  Future<void> commit() async {
    await _send('commitBackGesture');
    await tester.pump();
  }

  Future<void> cancel() async {
    await _send('cancelBackGesture');
    await tester.pump();
  }
}
