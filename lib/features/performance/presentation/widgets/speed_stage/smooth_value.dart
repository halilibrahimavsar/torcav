import 'dart:math' as math;

/// A number that follows its target without overshooting — a critically
/// damped spring, stepped exactly so any frame time is safe.
///
/// Readings arrive five times a second. Easing to each one separately makes
/// the pointer stop and start five times a second; this keeps its speed from
/// one reading to the next.
class SmoothValue {
  SmoothValue(this.value, {this.stiffness = 10}) : target = value;

  /// Higher follows faster. 10 settles in about 0.6 s.
  final double stiffness;

  double value;
  double target;
  double _velocity = 0;

  bool get settled => value == target && _velocity == 0;

  void jumpTo(double v) {
    value = target = v;
    _velocity = 0;
  }

  void step(double seconds) {
    if (settled || seconds <= 0) return;
    final offset = value - target;
    final decay = math.exp(-stiffness * seconds);
    final k = _velocity + stiffness * offset;
    value = target + (offset + k * seconds) * decay;
    _velocity = (_velocity - stiffness * k * seconds) * decay;
    final near = math.max(target.abs(), 1) * 0.004;
    if ((value - target).abs() < near && _velocity.abs() < near * stiffness) {
      value = target;
      _velocity = 0;
    }
  }
}
