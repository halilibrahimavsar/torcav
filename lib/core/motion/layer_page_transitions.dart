import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'layer_spec.dart';
import 'motion.dart';

/// Torcav's page transition: every pushed page is a layer laid on top of
/// the one before it.
///
/// * **Push**: the new page comes in a short way from the trailing edge and
///   fades up, while the page underneath settles back as a slightly smaller,
///   dimmer card.
/// * **Pop** (app-bar arrow, three-button Back): the same, undone.
/// * **Predictive back** (Android 14+, swipe from a screen edge): the page
///   lifts off as a card that follows the finger — shrinking, rounding its
///   corners, casting a soft shadow — while the page underneath comes
///   forward to meet it. Let go past the threshold and the card carries on
///   the way the finger was going and fades; let go early and it settles
///   back into place. With animations removed in the system settings there
///   is no preview, as on Android itself: Back happens on release.
///
/// Replaces Flutter's [PredictiveBackPageTransitionsBuilder], which (a)
/// leaves the page being revealed out of the gesture and (b) assumes opaque
/// pages: with this app's transparent scaffolds both pages showed through
/// each other while the card shrank.
class LayerPageTransitionsBuilder extends PageTransitionsBuilder {
  const LayerPageTransitionsBuilder();

  @override
  Duration get transitionDuration => Motion.pageEnter;

  @override
  Duration get reverseTransitionDuration => Motion.pageExit;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return LayerPageTransition(
      route: route,
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

enum _GesturePhase {
  /// No back gesture is moving this page.
  idle,

  /// The finger is down and the page follows it.
  dragging,

  /// The finger let go early; the page returns to full screen.
  settling,

  /// The finger let go past the threshold; the page leaves.
  committing,
}

/// The one back gesture that can be in flight.
///
/// The page being revealed needs two things its own animations cannot tell
/// it: that the finger, not a timer, is moving things (so the motion must
/// not be eased), and — after the gesture commits — how far the reveal had
/// got. On commit Flutter restarts the leaving route's animation from its
/// end (`TransitionRoute._handleDragEnd`); read naively, the page underneath
/// would snap back to "covered" for a frame and then be revealed again.
abstract final class _ActiveBackGesture {
  static _LayerPageTransitionState? owner;
}

/// One route's half of [LayerPageTransitionsBuilder]: its own arrival and
/// departure, its pose while covered by the next route, and — when it is
/// the visible top route — the predictive back gesture.
class LayerPageTransition extends StatefulWidget {
  const LayerPageTransition({
    super.key,
    required this.route,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  final PageRoute<dynamic> route;
  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  @override
  State<LayerPageTransition> createState() => _LayerPageTransitionState();
}

class _LayerPageTransitionState extends State<LayerPageTransition>
    with WidgetsBindingObserver {
  late CurvedAnimation _arrival;
  late CurvedAnimation _cover;

  _GesturePhase _phase = _GesturePhase.idle;

  /// +1 for a swipe from the left edge (the card drifts right), −1 from the
  /// right edge.
  double _edge = 1;
  double? _startY;

  /// The card's vertical drift following the finger, in logical pixels.
  double _dy = 0;

  /// Gesture progress and drift at the moment the finger let go.
  double _releaseProgress = 0;
  double _releaseDy = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void didUpdateWidget(LayerPageTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation != widget.animation ||
        oldWidget.secondaryAnimation != widget.secondaryAnimation) {
      _unbind(oldWidget.animation);
      _bind();
    }
  }

  void _bind() {
    _arrival = CurvedAnimation(
      parent: widget.animation,
      curve: Motion.enter,
      reverseCurve: Motion.enterReverse,
    );
    _cover = CurvedAnimation(
      parent: widget.secondaryAnimation,
      curve: Motion.enter,
      reverseCurve: Motion.enterReverse,
    );
    widget.animation.addStatusListener(_onStatus);
  }

  void _unbind(Animation<double> animation) {
    animation.removeStatusListener(_onStatus);
    _arrival.dispose();
    _cover.dispose();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _unbind(widget.animation);
    _release();
    super.dispose();
  }

  void _onStatus(AnimationStatus status) {
    switch (_phase) {
      // Back at full screen after a cancel.
      case _GesturePhase.settling when status == AnimationStatus.completed:
      // Gone after a commit. Only "dismissed" counts: the commit restarts the
      // animation from its end, which reports a passing "completed" first.
      case _GesturePhase.committing when status == AnimationStatus.dismissed:
        _endGesture();
      default:
        break;
    }
  }

  void _endGesture() {
    _release();
    if (mounted && _phase != _GesturePhase.idle) {
      setState(() => _phase = _GesturePhase.idle);
    } else {
      _phase = _GesturePhase.idle;
    }
  }

  void _release() {
    if (identical(_ActiveBackGesture.owner, this)) {
      _ActiveBackGesture.owner = null;
    }
  }

  void _setPhase(_GesturePhase phase) {
    if (!mounted) return;
    setState(() => _phase = phase);
  }

  // ── Predictive back ────────────────────────────────────────────────────

  /// Whether this route is the page the user is looking at and may leave.
  ///
  /// Every route of every navigator listens for the gesture, and a route is
  /// "current" in its own navigator even when nobody can see it: the top of
  /// a hidden tab, or a tab's page under a page pushed on the root
  /// navigator. Without these checks those would take the gesture too, and
  /// one swipe would pop an invisible page.
  bool get _mayTakeGesture {
    final route = widget.route;
    if (!mounted || !route.isCurrent || !route.popGestureEnabled) {
      return false;
    }
    // With animations removed Android shows no back preview either; the
    // gesture then simply goes back on release (Flutter pops the route).
    if (Motion.reduced(context)) return false;
    if (!TickerMode.getValuesNotifier(context).value.enabled) return false;
    NavigatorState? navigator = route.navigator;
    while (navigator != null) {
      final host = ModalRoute.of(navigator.context);
      if (host == null) break;
      if (!host.isCurrent) return false;
      navigator = host.navigator;
    }
    return true;
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) {
    if (backEvent.isButtonEvent || !_mayTakeGesture) return false;
    _ActiveBackGesture.owner = this;
    _edge = backEvent.swipeEdge == SwipeEdge.right ? -1 : 1;
    _startY = backEvent.touchOffset?.dy;
    _dy = 0;
    _setPhase(_GesturePhase.dragging);
    widget.route.handleStartBackGesture(progress: 1 - backEvent.progress);
    return true;
  }

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent backEvent) {
    if (_phase != _GesturePhase.dragging) return;
    // The route's animation rebuilds the card; a purely vertical move does
    // not change it, so ask for the frame here.
    setState(() => _dy = _verticalDrift(backEvent));
    widget.route.handleUpdateBackGestureProgress(
      progress: 1 - backEvent.progress,
    );
  }

  @override
  void handleCancelBackGesture() {
    if (_phase != _GesturePhase.dragging) return;
    _releaseProgress = 1 - widget.animation.value;
    _releaseDy = _dy;
    _setPhase(_GesturePhase.settling);
    widget.route.handleCancelBackGesture();
    // Already back at full screen: no animation will report the end.
    if (!widget.animation.isAnimating) _endGesture();
  }

  @override
  void handleCommitBackGesture() {
    if (_phase != _GesturePhase.dragging) return;
    _releaseProgress = 1 - widget.animation.value;
    _releaseDy = _dy;
    // Before the route restarts its animation, so the page underneath reads
    // the commit state on that very frame.
    _setPhase(_GesturePhase.committing);
    widget.route.handleCommitBackGesture();
  }

  /// The card's vertical drift for the finger's travel since the gesture
  /// began: eased, and capped at a twentieth of the screen (Android spec).
  double _verticalDrift(PredictiveBackEvent backEvent) {
    final start = _startY;
    final now = backEvent.touchOffset?.dy;
    if (start == null || now == null) return 0;
    final height = MediaQuery.sizeOf(context).height;
    if (height <= 0) return 0;
    final cap = height / 20 - 8;
    final raw = now - start;
    final eased =
        Curves.easeOut.transform((raw.abs() / height).clamp(0.0, 1.0)) *
        raw.sign *
        cap;
    return eased.clamp(-cap, cap);
  }

  // ── Pose ───────────────────────────────────────────────────────────────

  /// How far the gesture has lifted this page off, 0 → 1 — the finger's
  /// own progress while it is down, eased once it lets go.
  ///
  /// After release the route's controller runs linearly in time; easing it
  /// here gives the settle and the exit the same soft landing as a push.
  double get _lift {
    final value = widget.animation.value;
    switch (_phase) {
      case _GesturePhase.idle:
      case _GesturePhase.dragging:
        return 1 - value;
      case _GesturePhase.settling:
        return _releaseProgress * (1 - _settled(value));
      case _GesturePhase.committing:
        // The commit restarted the animation at its end: 1 - value is the
        // share of the exit already run.
        final exit = Motion.enter.transform((1 - value).clamp(0.0, 1.0));
        return _releaseProgress + (1 - _releaseProgress) * exit;
    }
  }

  /// Eased share of the settle already run, 0 → 1.
  double _settled(double value) {
    final from = _releaseProgress;
    if (from <= 0) return 1;
    final run = ((value - (1 - from)) / from).clamp(0.0, 1.0);
    return Motion.enter.transform(run);
  }

  LayerSpec _spec(BuildContext context) {
    final reduced = Motion.reduced(context);
    final size = MediaQuery.sizeOf(context);
    final value = widget.animation.value;

    switch (_phase) {
      case _GesturePhase.dragging:
        return LayerSpec.lifted(
          _lift,
          size: size,
          edge: _edge,
          dy: _dy,
          reduced: reduced,
        );
      case _GesturePhase.settling:
        return LayerSpec.lifted(
          _lift,
          size: size,
          edge: _edge,
          dy: _releaseDy * (1 - _settled(value)),
          reduced: reduced,
        );
      case _GesturePhase.committing:
        return LayerSpec.dismissed(
          _releaseProgress,
          1 - value,
          size: size,
          edge: _edge,
          dy: _releaseDy,
          reduced: reduced,
        );
      case _GesturePhase.idle:
        break;
    }

    var spec = LayerSpec.identity;
    if (value < 1) {
      final rtl = Directionality.of(context) == TextDirection.rtl;
      spec = LayerSpec.entering(
        _arrival.value,
        shown: _shown(widget.animation),
        width: size.width,
        direction: rtl ? -1 : 1,
        reduced: reduced,
      );
    }
    final covered = _coveredAmount();
    if (covered > 0) {
      spec = spec.combine(LayerSpec.covered(covered, reduced: reduced));
    }
    return spec;
  }

  /// Opacity of an arriving or leaving page, linear in time: opaque within
  /// the first third of a push, gone within the first third of a pop — the
  /// two pages are never both half-visible for long.
  static double _shown(Animation<double> animation) {
    final value = animation.value;
    if (animation.status == AnimationStatus.reverse) {
      return ((value - 0.65) / 0.35).clamp(0.0, 1.0);
    }
    return (value / 0.35).clamp(0.0, 1.0);
  }

  /// How covered this page is by the route above it, 0 → 1.
  double _coveredAmount() {
    final gesture = _ActiveBackGesture.owner;
    final revealedByGesture =
        gesture != null &&
        !identical(gesture, this) &&
        gesture.mounted &&
        gesture._phase != _GesturePhase.idle &&
        gesture.widget.route.navigator == widget.route.navigator;
    // Under a finger the reveal mirrors the card exactly, not the curve a
    // timed transition would use.
    if (revealedByGesture) return 1 - gesture._lift;
    return _cover.value;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.animation,
        widget.secondaryAnimation,
      ]),
      builder:
          (context, child) => LayerFrame(spec: _spec(context), child: child!),
      child: widget.child,
    );
  }
}
