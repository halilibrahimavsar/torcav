import 'package:flutter/widgets.dart';

import '../../../core/di/injection.dart';
import '../../../core/settings/app_settings_store.dart';
import '../../monitoring/presentation/background_watch_enabler.dart';
import '../../performance/domain/services/scheduled_speed_probe.dart';
import '../../ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import '../../ping_stabilizer/presentation/widgets/stabilizer_start_flow.dart';
import '../domain/entities/improvement.dart';

/// Switches [kind] on through the same code its own screen uses, so the one
/// button and the settings can never disagree about what "on" means.
Future<bool> turnOnImprovement(
  BuildContext context,
  ImprovementKind kind,
) async {
  switch (kind) {
    case ImprovementKind.fasterDns:
      return startStabilizerFlow(context, cubit: getIt<PingStabilizerCubit>());
    case ImprovementKind.backgroundWatch:
      return BackgroundWatchEnabler.setEnabled(context, true);
    case ImprovementKind.evidenceProbe:
      final started = await getIt<ScheduledSpeedProbe>().start();
      if (started) _setProbe(true);
      return started;
  }
}

/// Takes [kind] back. True when it is off afterwards.
Future<bool> turnOffImprovement(
  BuildContext context,
  ImprovementKind kind,
) async {
  switch (kind) {
    case ImprovementKind.fasterDns:
      await getIt<PingStabilizerCubit>().stopStabilizer();
    case ImprovementKind.backgroundWatch:
      await BackgroundWatchEnabler.setEnabled(context, false);
    case ImprovementKind.evidenceProbe:
      await getIt<ScheduledSpeedProbe>().stop();
      _setProbe(false);
  }
  return true;
}

void _setProbe(bool on) {
  final store = getIt<AppSettingsStore>();
  store.update(store.value.copyWith(scheduledSpeedTestEnabled: on));
}
