import 'package:flutter/material.dart';

import '../../../../core/motion/motion.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/services/path_verdict.dart';

/// The way to the internet, drawn: phone, router (or cell tower), internet,
/// and between them two pipes whose shape is their verdict — full, pinched,
/// cut, or dashed when nobody has looked.
///
/// While a check runs the pipes fill with its real progress. Nothing here
/// moves on its own.
class ConnectionPath extends StatelessWidget {
  const ConnectionPath({
    super.key,
    required this.verdict,
    required this.color,
    required this.ground,
    required this.phoneLabel,
    required this.middleLabel,
    required this.internetLabel,
    required this.semanticsLabel,
    this.overMobile = false,
    this.radioFill,
    this.lineFill,
  });

  final PathVerdict verdict;
  final Color color;

  /// The field behind, for the details cut out of the glyphs.
  final Color ground;
  final String phoneLabel;
  final String middleLabel;
  final String internetLabel;
  final String semanticsLabel;

  /// A cell tower instead of the router.
  final bool overMobile;

  /// 0..1 while that stretch is being checked; null shows its verdict.
  final double? radioFill;
  final double? lineFill;

  static const double _drawingHeight = 84;
  static const double maxWidth = 420;

  @override
  Widget build(BuildContext context) {
    final labelStyle = context.type.label.copyWith(fontSize: 14, color: color);
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.5);
    Widget label(String text, TextAlign align) => Expanded(
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: align,
        textScaler: scaler,
        style: labelStyle,
      ),
    );

    return Semantics(
      label: semanticsLabel,
      image: true,
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxWidth),
          child: Column(
            children: [
              TweenAnimationBuilder<_Fills>(
                tween: _FillsTween(end: _Fills(radioFill ?? 1, lineFill ?? 1)),
                // Progress arrives in steps; the pipe glides between them.
                duration: Motion.of(context, Motion.medium),
                builder:
                    (context, fills, _) => CustomPaint(
                      size: const Size(double.infinity, _drawingHeight),
                      painter: _PathPainter(
                        radio:
                            radioFill == null ? verdict.radio : LegCondition.ok,
                        line: lineFill == null ? verdict.line : LegCondition.ok,
                        radioFill: radioFill == null ? 1 : fills.radio,
                        lineFill: lineFill == null ? 1 : fills.line,
                        color: color,
                        ground: ground,
                        overMobile: overMobile,
                      ),
                    ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  label(phoneLabel, TextAlign.start),
                  label(middleLabel, TextAlign.center),
                  label(internetLabel, TextAlign.end),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

@immutable
class _Fills {
  const _Fills(this.radio, this.line);

  final double radio;
  final double line;

  @override
  bool operator ==(Object other) =>
      other is _Fills && other.radio == radio && other.line == line;

  @override
  int get hashCode => Object.hash(radio, line);
}

class _FillsTween extends Tween<_Fills> {
  _FillsTween({super.end});

  @override
  _Fills lerp(double t) {
    final a = begin ?? end!;
    return _Fills(
      a.radio + (end!.radio - a.radio) * t,
      a.line + (end!.line - a.line) * t,
    );
  }
}

class _PathPainter extends CustomPainter {
  const _PathPainter({
    required this.radio,
    required this.line,
    required this.radioFill,
    required this.lineFill,
    required this.color,
    required this.ground,
    required this.overMobile,
  });

  final LegCondition radio;
  final LegCondition line;
  final double radioFill;
  final double lineFill;
  final Color color;
  final Color ground;
  final bool overMobile;

  static const _phoneWidth = 35.0;
  static const _routerWidth = 76.0;
  static const _globeRadius = 29.0;
  static const _gap = 8.0;

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = color;
    final cut = Paint()..color = ground;

    final globe = Offset(size.width - _globeRadius - 1, 52);
    const phoneEnd = 1 + _phoneWidth;
    final middle = size.width / 2;
    final middleHalf = overMobile ? 22.0 : _routerWidth / 2;

    _leg(
      canvas,
      ink,
      phoneEnd + _gap,
      middle - middleHalf - _gap,
      radio,
      radioFill,
    );
    _leg(
      canvas,
      ink,
      middle + middleHalf + _gap,
      globe.dx - _globeRadius - _gap - 1,
      line,
      lineFill,
    );
    _phone(canvas, ink, cut);
    if (overMobile) {
      _tower(canvas, middle);
    } else {
      _router(canvas, ink, cut, middle);
    }
    _globe(canvas, ink, globe);
  }

  /// One stretch from [a] to [b], 16 high when whole.
  void _leg(
    Canvas canvas,
    Paint ink,
    double a,
    double b,
    LegCondition condition,
    double fill,
  ) {
    if (b - a < 24) return;
    switch (condition) {
      case LegCondition.ok:
        final end = a + (b - a) * fill.clamp(0.0, 1.0);
        if (fill < 1) {
          // The part still to come, so the filling has somewhere to go.
          _dashes(canvas, Paint()..color = color.withValues(alpha: 0.35), a, b);
          canvas.drawRect(
            Rect.fromLTRB(a, 44, end, 60),
            Paint()..color = ground,
          );
        }
        canvas.drawRect(Rect.fromLTRB(a, 44, end, 60), ink);
      case LegCondition.slow:
        final path =
            Path()
              ..moveTo(a, 44)
              ..cubicTo(a + 22, 44, a + 18, 50, a + 34, 50)
              ..lineTo(b, 50)
              ..lineTo(b, 54)
              ..lineTo(a + 34, 54)
              ..cubicTo(a + 18, 54, a + 22, 60, a, 60)
              ..close();
        canvas.drawPath(path, ink);
      case LegCondition.off:
        final stub = (b - a) * 0.36;
        canvas
          ..drawPath(
            Path()
              ..moveTo(a, 44)
              ..lineTo(a + stub, 44)
              ..lineTo(a + stub - 8, 60)
              ..lineTo(a, 60)
              ..close(),
            ink,
          )
          ..drawPath(
            Path()
              ..moveTo(b, 44)
              ..lineTo(b - stub + 8, 44)
              ..lineTo(b - stub, 60)
              ..lineTo(b, 60)
              ..close(),
            ink,
          );
      case LegCondition.unknown:
      case LegCondition.hidden:
        _dashes(canvas, ink, a, b);
    }
  }

  void _dashes(Canvas canvas, Paint paint, double a, double b) {
    for (var x = a; x < b - 6; x += 16) {
      canvas.drawRect(Rect.fromLTWH(x, 49, 7, 6), paint);
    }
  }

  void _phone(Canvas canvas, Paint ink, Paint cut) {
    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(1, 20, _phoneWidth, 64),
          const Radius.circular(8),
        ),
        ink,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 27, 25, 46),
          const Radius.circular(3),
        ),
        cut,
      )
      ..drawCircle(const Offset(18.5, 78.5), 2, cut);
  }

  void _router(Canvas canvas, Paint ink, Paint cut, double cx) {
    final antenna =
        Paint()
          ..color = color
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(Offset(cx - 25, 42), Offset(cx - 25, 16), antenna)
      ..drawLine(Offset(cx + 25, 42), Offset(cx + 25, 16), antenna)
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cx - 38, 38, _routerWidth, 30),
          const Radius.circular(8),
        ),
        ink,
      )
      ..drawRect(Rect.fromLTWH(cx - 33, 68, 10, 5), ink)
      ..drawRect(Rect.fromLTWH(cx + 23, 68, 10, 5), ink);
    for (final dx in const [-24.0, -12.0, 0.0]) {
      canvas.drawCircle(Offset(cx + dx, 53), 3.5, cut);
    }
  }

  void _tower(Canvas canvas, double cx) {
    final beam =
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(
        Path()
          ..moveTo(cx - 16, 81)
          ..lineTo(cx, 34)
          ..lineTo(cx + 16, 81)
          ..moveTo(cx - 9.5, 62)
          ..lineTo(cx + 9.5, 62),
        beam,
      )
      ..drawCircle(Offset(cx, 28), 6, Paint()..color = color);
    for (final r in const [14.0, 23.0]) {
      final box = Rect.fromCircle(center: Offset(cx, 28), radius: r);
      canvas
        ..drawArc(box, -0.6, 1.2, false, beam)
        ..drawArc(box, 3.1416 - 0.6, 1.2, false, beam);
    }
  }

  void _globe(Canvas canvas, Paint ink, Offset c) {
    final lines =
        Paint()
          ..color = ground
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3;
    canvas
      ..drawCircle(c, _globeRadius, ink)
      ..drawPath(
        Path()
          ..moveTo(c.dx - 28, c.dy)
          ..lineTo(c.dx + 28, c.dy)
          ..moveTo(c.dx, c.dy - 28)
          ..cubicTo(c.dx - 16, c.dy - 12, c.dx - 16, c.dy + 12, c.dx, c.dy + 28)
          ..moveTo(c.dx, c.dy - 28)
          ..cubicTo(
            c.dx + 16,
            c.dy - 12,
            c.dx + 16,
            c.dy + 12,
            c.dx,
            c.dy + 28,
          ),
        lines,
      );
  }

  @override
  bool shouldRepaint(_PathPainter old) =>
      old.radio != radio ||
      old.line != line ||
      old.radioFill != radioFill ||
      old.lineFill != lineFill ||
      old.color != color ||
      old.ground != ground ||
      old.overMobile != overMobile;
}
