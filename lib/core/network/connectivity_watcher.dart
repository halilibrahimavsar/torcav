import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

/// The kind of network the phone is using right now.
enum LinkTransport { wifi, cellular, ethernet, other, none }

/// The default network as the OS sees it — no SSID/BSSID, so no location
/// access is needed.
class LinkState extends Equatable {
  const LinkState({
    required this.transport,
    required this.validated,
    this.captivePortal = false,
  });

  final LinkTransport transport;

  /// The OS confirmed this network reaches the internet.
  final bool validated;

  /// The network wants a sign-in page first.
  final bool captivePortal;

  static LinkState fromMap(Map<Object?, Object?> raw) {
    final transport = switch (raw['transport']) {
      'wifi' => LinkTransport.wifi,
      'cellular' => LinkTransport.cellular,
      'ethernet' => LinkTransport.ethernet,
      'none' => LinkTransport.none,
      _ => LinkTransport.other,
    };
    return LinkState(
      transport: transport,
      validated: raw['validated'] == true,
      captivePortal: raw['captivePortal'] == true,
    );
  }

  @override
  List<Object?> get props => [transport, validated, captivePortal];
}

/// Default-network changes from Android's connectivity callback, so open
/// screens refresh when the phone joins, leaves or switches networks.
///
/// Emits the current state on listen, then only real changes. On platforms
/// without the native side the stream simply stays silent.
@lazySingleton
class ConnectivityWatcher {
  static const _channel = EventChannel('torcav/connectivity');

  Stream<LinkState>? _changes;
  // Lives as long as the app: the watcher is a singleton.
  // ignore: cancel_subscriptions
  StreamSubscription<LinkState>? _tracking;
  LinkState? _last;

  /// The default network right now, or null when it cannot be read within
  /// [timeout] (no native side, or no network event yet).
  ///
  /// Not `changes.first`: [changes] is shared, and the native side reports
  /// the current state only to the first listener — a later `first` waits
  /// for the *next* change and usually times out. The watcher keeps the
  /// last state itself instead.
  Future<LinkState?> current({
    Duration timeout = const Duration(milliseconds: 800),
  }) async {
    _tracking ??= changes.listen((state) => _last = state);
    final known = _last;
    if (known != null) return known;
    try {
      return await changes.first.timeout(timeout);
    } catch (_) {
      return _last;
    }
  }

  Stream<LinkState> get changes =>
      _changes ??=
          _channel
              .receiveBroadcastStream()
              .where((event) => event is Map)
              .map((event) => LinkState.fromMap(event as Map<Object?, Object?>))
              .transform(
                StreamTransformer<LinkState, LinkState>.fromHandlers(
                  // MissingPluginException off-Android, PlatformException if the
                  // callback cannot be registered: no updates, not an error.
                  handleError: (_, _, _) {},
                ),
              )
              .asBroadcastStream();
}
