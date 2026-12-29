part of 'speed_dial.dart';

/// What the dial looks like at this instant. The painter listens to it, so a
/// frame repaints the canvas without rebuilding any widget.
class _DialFrame extends ChangeNotifier {
  /// The measured direction, Mbps.
  final SmoothValue main = SmoothValue(0);

  /// The other direction's result, on the thin inner arc.
  final SmoothValue other = SmoothValue(0, stiffness: 8);

  /// 0 = the main arc is the download, 1 = the upload.
  final SmoothValue uploadShare = SmoothValue(0, stiffness: 12);

  /// How much data is moving, 0..1.
  final SmoothValue flow = SmoothValue(0, stiffness: 5);

  bool inwards = true;
  SpeedScale scale = SpeedScale.home;

  /// Travel of the streaks. Integrated from [flow], so a change of speed
  /// changes how fast they move, never where they are.
  double travel = 0;

  /// Age of each ripple, seconds.
  final List<double> ripples = [];
  static const rippleLife = 1.1;

  bool get settled =>
      main.settled &&
      other.settled &&
      uploadShare.settled &&
      flow.settled &&
      ripples.isEmpty;

  void step(double seconds) {
    main.step(seconds);
    other.step(seconds);
    uploadShare.step(seconds);
    flow.step(seconds);
    travel += seconds * (0.18 + 0.9 * flow.value);
    for (var i = 0; i < ripples.length; i++) {
      ripples[i] += seconds;
    }
    ripples.removeWhere((age) => age > rippleLife);
    notifyListeners();
  }

  /// Everything at its target, nothing in motion.
  void settle() {
    main.jumpTo(main.target);
    other.jumpTo(other.target);
    uploadShare.jumpTo(uploadShare.target);
    flow.jumpTo(0);
    ripples.clear();
    notifyListeners();
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({
    required this.frame,
    required this.download,
    required this.upload,
    required this.ink,
    required this.surface,
    required this.planMbps,
    required this.labelStyle,
  }) : super(repaint: frame);

  final _DialFrame frame;
  final Color download;
  final Color upload;
  final Color ink;
  final Color surface;
  final double? planMbps;
  final TextStyle labelStyle;

  static const _start = math.pi * 0.75;
  static const _sweep = math.pi * 1.5;
  static const _track = 12.0;
  static const _thin = 4.0;

  static const _streaks = 72;
  static const _goldenAngle = 2.399963229728653;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.width / 2);
    final radius = size.width / 2 - _track / 2 - 4;
    final share = frame.uploadShare.value.clamp(0.0, 1.0);
    final mainColor = Color.lerp(download, upload, share)!;
    final otherColor = Color.lerp(upload, download, share)!;

    _paintRipples(canvas, center, radius, mainColor);
    _paintStreaks(canvas, center, radius, mainColor);
    _paintTrack(canvas, center, radius);
    _paintMarks(canvas, center, radius);
    _paintThinArc(canvas, center, radius, otherColor);
    _paintMainArc(canvas, center, radius, mainColor);
    _paintPlan(canvas, center, radius);
  }

  Paint _stroke(Color color, double width) =>
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round;

  static Offset _at(Offset c, double r, double angle) =>
      c + Offset(math.cos(angle), math.sin(angle)) * r;

  void _paintTrack(Canvas canvas, Offset c, double r) {
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      _start,
      _sweep,
      false,
      _stroke(ink.withValues(alpha: 0.08), _track),
    );
  }

  /// Scale figures; the ones the pointer has passed stand out.
  void _paintMarks(Canvas canvas, Offset c, double r) {
    final marks = frame.scale.marks;
    final reached = frame.scale.fractionOf(frame.main.value);
    for (var i = 0; i < marks.length; i++) {
      final f = i / (marks.length - 1);
      final passed = ((reached - f) * 14 + 0.5).clamp(0.0, 1.0);
      final on = frame.main.value > 0 ? passed : 0.0;
      final text = TextPainter(
        text: TextSpan(
          text: SpeedScale.label(marks[i]),
          style: labelStyle.copyWith(
            color: ink.withValues(alpha: 0.5 + 0.45 * on),
            fontWeight: on > 0.5 ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final at = _at(c, r - _track / 2 - 21, _start + _sweep * f);
      text.paint(canvas, at - Offset(text.width / 2, text.height / 2));
      text.dispose();
    }
  }

  void _paintMainArc(Canvas canvas, Offset c, double r, Color color) {
    final f = frame.scale.fractionOf(frame.main.value);
    if (f <= 0.001) return;
    final rect = Rect.fromCircle(center: c, radius: r);
    // The gradient starts a little before the arc: its round cap reaches
    // back past the start and would otherwise wrap to the full colour.
    const lead = 0.12;
    canvas.drawArc(
      rect,
      _start,
      _sweep * f,
      false,
      Paint()
        ..shader = SweepGradient(
          endAngle: lead + _sweep * f,
          colors: [color.withValues(alpha: 0.35), color],
          transform: const GradientRotation(_start - lead),
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = _track
        ..strokeCap = StrokeCap.round,
    );
    // The pointer: a bead on the ring, so nothing crosses the number.
    final head = _at(c, r, _start + _sweep * f);
    canvas
      ..drawCircle(
        head,
        11 + 5 * frame.flow.value,
        Paint()..color = color.withValues(alpha: 0.18),
      )
      ..drawCircle(head, 9, Paint()..color = color)
      ..drawCircle(head, 4.5, Paint()..color = surface);
  }

  void _paintThinArc(Canvas canvas, Offset c, double r, Color color) {
    final f = frame.scale.fractionOf(frame.other.value);
    if (f <= 0.001) return;
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r - _track / 2 - _thin / 2 - 3),
      _start,
      _sweep * f,
      false,
      _stroke(color, _thin),
    );
  }

  /// A notch across the ring at the speed the user pays for.
  void _paintPlan(Canvas canvas, Offset c, double r) {
    final plan = planMbps;
    if (plan == null || plan <= 0) return;
    final angle = _start + _sweep * frame.scale.fractionOf(plan);
    final from = _at(c, r - _track / 2 - 1, angle);
    final to = _at(c, r + _track / 2 + 1, angle);
    canvas
      ..drawLine(from, to, _stroke(surface, 7))
      ..drawLine(from, to, _stroke(ink, 3));
  }

  /// Data in motion between the scale and the number.
  void _paintStreaks(Canvas canvas, Offset c, double r, Color color) {
    final flow = frame.flow.value;
    if (flow <= 0.01) return;
    final outer = r - _track / 2 - 34;
    final inner = r * 0.5;
    final span = outer - inner;
    if (span <= 0) return;
    final shown = _streaks * flow;
    final paint = _stroke(color, 2.5);
    for (var i = 0; i < _streaks; i++) {
      final presence = (shown - i).clamp(0.0, 1.0);
      if (presence <= 0) break;
      // Spread by the golden angle: even at every count, never in rows.
      final angle = i * _goldenAngle;
      final pace = 0.7 + 0.6 * ((i * 0.618034) % 1);
      final along = (i * 0.754877 + frame.travel * pace) % 1;
      final head = frame.inwards ? outer - span * along : inner + span * along;
      final length = 6 + 20 * flow;
      final tail =
          frame.inwards
              ? math.min(head + length, outer)
              : math.max(head - length, inner);
      // Appears and leaves softly at both ends of its run.
      final fade = math.sin(along * math.pi);
      paint.color = color.withValues(alpha: 0.7 * fade * presence);
      canvas.drawLine(_at(c, head, angle), _at(c, tail, angle), paint);
    }
  }

  void _paintRipples(Canvas canvas, Offset c, double r, Color color) {
    for (final age in frame.ripples) {
      final t = (age / _DialFrame.rippleLife).clamp(0.0, 1.0);
      final eased = Curves.easeOutCubic.transform(t);
      canvas.drawCircle(
        c,
        r * (0.42 + 0.5 * eased),
        _stroke(color.withValues(alpha: 0.35 * (1 - t)), 2),
      );
    }
  }

  @override
  bool shouldRepaint(_DialPainter old) =>
      old.frame != frame ||
      old.download != download ||
      old.upload != upload ||
      old.ink != ink ||
      old.surface != surface ||
      old.planMbps != planMbps;
}
