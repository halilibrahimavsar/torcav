import 'dart:collection';

/// Turns byte arrivals into two readings: what the line carries *now*, and
/// the result of the whole transfer.
///
/// The result leaves out the first [warmUp]: connections open and TCP ramps
/// up during it, so counting it understates every line — and an understated
/// home line reads as a provider that does not deliver. A transfer too short
/// to have a steady part is averaged as a whole.
class ThroughputMeter {
  ThroughputMeter({
    this.warmUp = const Duration(milliseconds: 1500),
    this.window = const Duration(milliseconds: 1000),
    this.minSteady = const Duration(milliseconds: 1500),
  });

  final Duration warmUp;

  /// Span the live reading looks back over.
  final Duration window;

  /// Steady time needed before the warm-up is left out.
  final Duration minSteady;

  /// (time ms, bytes so far) points inside [window], plus the one before it.
  final Queue<(int, int)> _recent = Queue<(int, int)>();

  int _total = 0;
  int _lastMs = 0;
  (int, int)? _steadyFrom;

  int get totalBytes => _total;

  /// Records [bytes] that arrived [atMs] after the transfer started.
  void add(int bytes, int atMs) {
    if (bytes <= 0) return;
    _total += bytes;
    _lastMs = atMs;
    if (_steadyFrom == null && atMs >= warmUp.inMilliseconds) {
      _steadyFrom = (atMs, _total);
    }
    _recent.add((atMs, _total));
  }

  /// Mbps over the last [window], as of [nowMs]. Falls to zero when nothing
  /// arrives any more, so a stalled line looks stalled.
  double liveMbps(int nowMs) {
    final from = nowMs - window.inMilliseconds;
    while (_recent.length > 1 && _recent.elementAt(1).$1 <= from) {
      _recent.removeFirst();
    }
    if (_recent.isEmpty) return 0;
    final (firstMs, firstBytes) = _recent.first;
    if (firstMs > from) {
      // The transfer is younger than the window.
      return _mbps(_total, nowMs);
    }
    return _mbps(_total - firstBytes, nowMs - from);
  }

  /// The transfer's result, warm-up left out when there is enough after it.
  double get averageMbps {
    final steady = _steadyFrom;
    if (steady != null) {
      final (ms, bytes) = steady;
      final span = _lastMs - ms;
      if (span >= minSteady.inMilliseconds) return _mbps(_total - bytes, span);
    }
    return _mbps(_total, _lastMs);
  }

  static double _mbps(int bytes, int ms) =>
      ms <= 0 ? 0 : bytes * 8 / (ms * 1000);
}
