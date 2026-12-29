import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/dashboard_cubit.dart';

/// Keeps [DashboardCubit]'s live loops (signal, scans, network changes)
/// running only while its page is on screen and the app is in the
/// foreground.
///
/// The tab shell and the navigator mute tickers of hidden pages
/// ([TickerMode]); that same signal says "not visible" here, so a covered
/// or backgrounded Status screen costs no radio reads or scans.
class LiveWhileVisible extends StatefulWidget {
  const LiveWhileVisible({super.key, required this.child});

  final Widget child;

  @override
  State<LiveWhileVisible> createState() => _LiveWhileVisibleState();
}

class _LiveWhileVisibleState extends State<LiveWhileVisible> {
  late final AppLifecycleListener _lifecycle;
  bool _resumed = true;
  bool _onScreen = true;

  @override
  void initState() {
    super.initState();
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _resumed = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        _resumed = state == AppLifecycleState.resumed;
        _sync();
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _onScreen = TickerMode.valuesOf(context).enabled;
    _sync();
  }

  void _sync() {
    if (!mounted) return;
    context.read<DashboardCubit>().setActive(_resumed && _onScreen);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
