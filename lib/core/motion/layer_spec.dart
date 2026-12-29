import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'motion.dart';

/// Where one layer — a page, or a whole tab — sits at one instant of a
/// transition: how far it has moved, how small it is, how rounded, how lit.
///
/// The app moves in a single spatial model: a new page is laid on top of the
/// old one, and going back lifts it off again. The same few poses build every
/// transition (push, pop, the predictive back gesture, the back gesture
/// between tabs), so they can never disagree about what "on top" looks like.
@immutable
class LayerSpec {
  const LayerSpec({
    this.opacity = 1,
    this.offset = Offset.zero,
    this.scale = 1,
    this.radius = 0,
    this.shadow = 0,
    this.dim = 0,
  });

  static const LayerSpec identity = LayerSpec();

  /// How far an arriving page travels in, as a share of the screen width.
  static const double enterShift = 0.18;

  /// How much a covered page shrinks as it settles back.
  static const double coveredShrink = 0.05;

  /// How much a page lifted by the back gesture shrinks at full drag
  /// (Android's predictive back spec: 90 %).
  static const double liftedShrink = 0.10;

  /// Corner radius of a page while it is a card.
  static const double cardRadius = 28;

  /// A page arriving on top: [t] is its eased position, 0 → 1, and
  /// [shown] its opacity.
  ///
  /// Opacity is kept apart from the position curve on purpose: the curve
  /// has a long soft tail, and a fade riding on it lingers as a ghost of the
  /// page over the one underneath (most visible when popping).
  /// [direction] is +1 when the page should come in from the right (left to
  /// right text), −1 from the left.
  factory LayerSpec.entering(
    double t, {
    required double shown,
    required double width,
    required double direction,
    required bool reduced,
  }) {
    final at = t.clamp(0.0, 1.0);
    final opacity = shown.clamp(0.0, 1.0);
    if (reduced) return LayerSpec(opacity: opacity);
    return LayerSpec(
      opacity: opacity,
      offset: Offset(direction * (1 - at) * width * enterShift, 0),
      radius: cardRadius * (1 - at),
    );
  }

  /// The page underneath one that is arriving; [s] is how covered it is,
  /// 0 (fully in front) → 1 (fully covered).
  ///
  /// It settles back as a rounded, slightly dimmed card. Dimming the page
  /// itself, rather than laying a scrim over the whole screen, keeps the
  /// strip under the status bar (outside every page) the same colour as the
  /// margin the shrinking page reveals — no seam at the top.
  factory LayerSpec.covered(double s, {required bool reduced}) {
    final k = s.clamp(0.0, 1.0);
    if (reduced || k == 0) return identity;
    return LayerSpec(
      scale: 1 - coveredShrink * k,
      radius: cardRadius * k,
      dim: k,
    );
  }

  /// A page following a back gesture; [progress] runs 0 → 1 as the finger
  /// travels.
  ///
  /// It becomes a card that shrinks, drifts the way the finger moves
  /// ([edge] is +1 for a swipe from the left edge, −1 from the right) and
  /// follows the finger's vertical travel by [dy].
  factory LayerSpec.lifted(
    double progress, {
    required Size size,
    required double edge,
    required double dy,
    required bool reduced,
  }) {
    final p = progress.clamp(0.0, 1.0);
    // With less motion asked for, the gesture still shows where Back leads —
    // by fading through to it — without moving anything.
    if (reduced) return LayerSpec(opacity: 1 - p);
    // Corners and shadow arrive within the first few percent of travel: the
    // page visibly becomes a card the moment it starts to follow the finger.
    final lift = (p / 0.12).clamp(0.0, 1.0);
    return LayerSpec(
      scale: 1 - liftedShrink * p,
      offset: Offset(edge * math.max(0, size.width / 20 - 8) * p, dy),
      radius: cardRadius * lift,
      shadow: lift,
    );
  }

  /// The lifted card leaving once the gesture commits; [commit] runs 0 → 1
  /// over the exit, [progress] is where the finger let go.
  ///
  /// It keeps going the way the finger was going, a little smaller, and
  /// fades out on the way.
  factory LayerSpec.dismissed(
    double progress,
    double commit, {
    required Size size,
    required double edge,
    required double dy,
    required bool reduced,
  }) {
    final c = commit.clamp(0.0, 1.0);
    if (reduced) {
      return LayerSpec(opacity: (1 - progress.clamp(0.0, 1.0)) * (1 - c));
    }
    final from = LayerSpec.lifted(
      progress,
      size: size,
      edge: edge,
      dy: dy,
      reduced: false,
    );
    final travel = Motion.enter.transform(c);
    return LayerSpec(
      // Gone within the first half: the card flicks away rather than
      // lingering as a double exposure over the page it revealed.
      opacity: 1 - const Interval(0, 0.4, curve: Curves.easeOut).transform(c),
      scale: from.scale - 0.04 * travel,
      offset: from.offset + Offset(edge * size.width * 0.22 * travel, 0),
      radius: from.radius,
      shadow: from.shadow * (1 - c),
    );
  }

  final double opacity;
  final Offset offset;
  final double scale;
  final double radius;

  /// 0 → 1: the card's drop shadow.
  final double shadow;

  /// 0 → 1: how far the page is dimmed (covered pages).
  final double dim;

  /// Both poses at once — a page that is still arriving while the next one
  /// already covers it.
  LayerSpec combine(LayerSpec other) => LayerSpec(
    opacity: opacity * other.opacity,
    offset: offset + other.offset,
    scale: scale * other.scale,
    radius: math.max(radius, other.radius),
    shadow: math.max(shadow, other.shadow),
    dim: math.max(dim, other.dim),
  );

  @override
  bool operator ==(Object other) =>
      other is LayerSpec &&
      other.opacity == opacity &&
      other.offset == offset &&
      other.scale == scale &&
      other.radius == radius &&
      other.shadow == shadow &&
      other.dim == dim;

  @override
  int get hashCode => Object.hash(opacity, offset, scale, radius, shadow, dim);

  @override
  String toString() =>
      'LayerSpec(opacity: ${opacity.toStringAsFixed(2)}, '
      'offset: $offset, scale: ${scale.toStringAsFixed(3)}, '
      'radius: ${radius.toStringAsFixed(1)}, '
      'shadow: ${shadow.toStringAsFixed(2)}, dim: ${dim.toStringAsFixed(2)})';
}

/// Paints [child] in the pose [spec] describes.
///
/// The widget tree is the same in every pose — only values change — so a
/// layer moving between poses never rebuilds the page inside it. At rest it
/// costs one rectangle: the app ground behind the page, which keeps pages
/// opaque while they move (scaffolds are transparent by design).
class LayerFrame extends StatelessWidget {
  const LayerFrame({super.key, required this.spec, required this.child});

  final LayerSpec spec;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final dark = brightness == Brightness.dark;
    final radius = BorderRadius.circular(spec.radius);
    return Opacity(
      opacity: spec.opacity.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: spec.offset,
        child: Transform.scale(
          scale: spec.scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow:
                  spec.shadow > 0
                      ? [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: (dark ? 0.55 : 0.16) * spec.shadow,
                          ),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        ),
                      ]
                      : null,
            ),
            child: ClipRRect(
              borderRadius: radius,
              clipBehavior: spec.radius > 0 ? Clip.antiAlias : Clip.none,
              child: DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(
                    alpha: (dark ? 0.4 : 0.07) * spec.dim,
                  ),
                ),
                child: ColoredBox(
                  color: AppTheme.groundOf(brightness),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
