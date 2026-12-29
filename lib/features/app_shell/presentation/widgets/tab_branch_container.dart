import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/motion/layer_spec.dart';
import '../../../../core/motion/motion.dart';

/// Holds the three tab navigators and moves between them.
///
/// * **Switching tabs** fades through: the old tab fades out quickly, the
///   new one fades in while settling from 97 % to full size (Material's
///   pattern for top-level destinations — they are siblings, not a stack, so
///   nothing slides).
/// * **Back on the Devices or Tools tab** goes to Status instead of leaving
///   the app (Android's rule for bottom navigation). With gesture navigation
///   the back swipe previews it like any other back: the tab lifts off as a
///   card and Status comes forward underneath, in the same poses a page
///   uses ([LayerSpec]).
///
/// Replaces go_router's `IndexedStack` container, which switches instantly
/// and leaves Back to exit the app from any tab.
class TabBranchContainer extends StatefulWidget {
  const TabBranchContainer({
    super.key,
    required this.navigationShell,
    required this.children,
  });

  final StatefulNavigationShell navigationShell;
  final List<Widget> children;

  /// The tab Back returns to.
  static const int homeIndex = 0;

  @override
  State<TabBranchContainer> createState() => _TabBranchContainerState();
}

enum _BackPhase { none, dragging, settling, committing }

class _TabBranchContainerState extends State<TabBranchContainer>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _switch = AnimationController(
    vsync: this,
    duration: Motion.tabSwitch,
  );

  /// Runs a released back gesture to its end: 1 → 0 for a settle,
  /// 0 → 1 for a commit.
  late final AnimationController _release = AnimationController(vsync: this);

  /// The tab on its way out: fading during a switch, leaving as a card
  /// after a committed back gesture.
  int? _from;

  _BackPhase _back = _BackPhase.none;
  double _progress = 0;
  double _edge = 1;
  double? _startY;
  double _dy = 0;
  double _releaseProgress = 0;
  double _releaseDy = 0;

  int get _current => widget.navigationShell.currentIndex;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _switch.addStatusListener((status) {
      // A back gesture owns [_from] while it runs.
      if (status == AnimationStatus.completed &&
          mounted &&
          _back == _BackPhase.none) {
        setState(() => _from = null);
      }
    });
  }

  @override
  void didUpdateWidget(TabBranchContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final was = oldWidget.navigationShell.currentIndex;
    if (was == _current) return;
    // A committed back gesture is already animating this change.
    if (_back == _BackPhase.committing) return;
    if (Motion.reduced(context)) {
      _from = null;
      _switch.value = 1;
      return;
    }
    _from = was;
    _switch.forward(from: 0);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _switch.dispose();
    _release.dispose();
    super.dispose();
  }

  // ── Back to Status ─────────────────────────────────────────────────────

  /// Whether a back gesture right now means "go to Status": a tab other
  /// than Status is showing, at its own root, with nothing on top of it.
  bool get _backGoesHome {
    if (!mounted || _back != _BackPhase.none) return false;
    if (_current == TabBranchContainer.homeIndex) return false;
    // No preview with animations removed; the shell's PopScope still turns
    // the released gesture into "go to Status".
    if (Motion.reduced(context)) return false;
    if (!TickerMode.getValuesNotifier(context).value.enabled) return false;
    final shellRoute = ModalRoute.of(context);
    if (shellRoute != null && !shellRoute.isCurrent) return false;
    final branches = widget.navigationShell.route.branches;
    final tab = branches[_current].navigatorKey.currentState;
    return tab != null && !tab.canPop();
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) {
    if (backEvent.isButtonEvent || !_backGoesHome) return false;
    // A tab switch still fading: land it, the gesture starts from rest.
    if (_switch.isAnimating) _switch.value = 1;
    _edge = backEvent.swipeEdge == SwipeEdge.right ? -1 : 1;
    _startY = backEvent.touchOffset?.dy;
    _release.stop();
    setState(() {
      _back = _BackPhase.dragging;
      _progress = backEvent.progress;
      _dy = 0;
    });
    return true;
  }

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent backEvent) {
    if (_back != _BackPhase.dragging) return;
    setState(() {
      _progress = backEvent.progress;
      _dy = _verticalDrift(backEvent);
    });
  }

  @override
  void handleCancelBackGesture() {
    if (_back != _BackPhase.dragging) return;
    _releaseProgress = _progress;
    _releaseDy = _dy;
    setState(() => _back = _BackPhase.settling);
    final duration = Motion.pageEnter * _releaseProgress;
    _release.value = 1;
    _release
        .animateBack(0, duration: duration, curve: Motion.enter)
        .whenCompleteOrCancel(() {
          if (mounted && _back == _BackPhase.settling) {
            setState(() => _back = _BackPhase.none);
          }
        });
  }

  @override
  void handleCommitBackGesture() {
    if (_back != _BackPhase.dragging) return;
    _releaseProgress = _progress;
    _releaseDy = _dy;
    setState(() {
      _back = _BackPhase.committing;
      _from = _current;
    });
    _release.value = 0;
    _release.animateTo(1, duration: Motion.pageExit).whenCompleteOrCancel(() {
      if (mounted && _back == _BackPhase.committing) {
        setState(() {
          _back = _BackPhase.none;
          _from = null;
        });
      }
    });
    HapticFeedback.selectionClick();
    widget.navigationShell.goBranch(TabBranchContainer.homeIndex);
  }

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

  // ── Poses ──────────────────────────────────────────────────────────────

  /// The pose of tab [index] right now, or null when it is hidden.
  LayerSpec? _specFor(int index, Size size, bool reduced) {
    const home = TabBranchContainer.homeIndex;
    switch (_back) {
      case _BackPhase.dragging:
      case _BackPhase.settling:
        final settling = _back == _BackPhase.settling;
        final lift = settling ? _releaseProgress * _release.value : _progress;
        final dy = settling ? _releaseDy * _release.value : _dy;
        if (index == _current) {
          return LayerSpec.lifted(
            lift,
            size: size,
            edge: _edge,
            dy: dy,
            reduced: reduced,
          );
        }
        if (index == home) {
          return LayerSpec.covered(1 - lift, reduced: reduced);
        }
        return null;
      case _BackPhase.committing:
        final exit = _release.value;
        if (index == _from) {
          return LayerSpec.dismissed(
            _releaseProgress,
            exit,
            size: size,
            edge: _edge,
            dy: _releaseDy,
            reduced: reduced,
          );
        }
        if (index == home) {
          final revealed = Motion.enter.transform(exit);
          return LayerSpec.covered(
            (1 - _releaseProgress) * (1 - revealed),
            reduced: reduced,
          );
        }
        return null;
      case _BackPhase.none:
        break;
    }

    final from = _from;
    if (from != null && _switch.isAnimating) {
      final t = _switch.value;
      if (index == from) {
        return LayerSpec(opacity: 1 - const Interval(0, 0.35).transform(t));
      }
      if (index == _current) {
        final shown = const Interval(0.35, 1, curve: Motion.enter).transform(t);
        return LayerSpec(opacity: shown, scale: 0.97 + 0.03 * shown);
      }
    }
    return index == _current ? LayerSpec.identity : null;
  }

  /// Keeps Android told that Back is ours while a tab other than Status
  /// shows.
  ///
  /// Android only sends the back gesture to the app — and otherwise plays
  /// its own "leave the app" preview — when the framework says it can
  /// handle a pop. The shell's PopScope says so, but each tab's navigator
  /// reports "nothing to pop" whenever its history changes, and the last
  /// report wins. Upgrade those reports the way [Navigator] does for its
  /// own pages.
  bool _onNavigationNotification(NavigationNotification notification) {
    if (notification.canHandlePop || _current == TabBranchContainer.homeIndex) {
      return false;
    }
    const NavigationNotification(canHandlePop: true).dispatch(context);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<NavigationNotification>(
      onNotification: _onNavigationNotification,
      child: _tabs(context),
    );
  }

  Widget _tabs(BuildContext context) {
    final reduced = Motion.reduced(context);
    return AnimatedBuilder(
      animation: Listenable.merge([_switch, _release]),
      builder: (context, _) {
        final size = MediaQuery.sizeOf(context);
        return Stack(
          fit: StackFit.expand,
          children: [
            // Index order is also paint order, and Status (0) sits first:
            // under a lifted tab is exactly where it should be.
            for (var i = 0; i < widget.children.length; i++)
              _layer(i, _specFor(i, size, reduced), widget.children[i]),
          ],
        );
      },
    );
  }

  /// The same widgets in every state — only their values change — so a tab
  /// moving between poses keeps its navigator and everything inside it.
  Widget _layer(int index, LayerSpec? spec, Widget child) {
    final active = index == _current;
    return Offstage(
      offstage: spec == null,
      child: TickerMode(
        enabled: active,
        child: IgnorePointer(
          ignoring: !active,
          child: ExcludeSemantics(
            excluding: !active,
            child: LayerFrame(
              key: ValueKey<String>('tab-layer-$index'),
              spec: spec ?? LayerSpec.identity,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
