import 'package:torcav/features/dashboard/domain/entities/status_summary.dart';
import 'package:torcav/features/dashboard/presentation/status_wording.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_field.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_state.dart';

/// A [StatusField] with everything but the verdict filled in.
StatusField statusFieldFor(
  StatusSummary summary, {
  void Function(StatusAction action)? onAction,
  void Function()? onMeasure,
  void Function()? onStop,
  DiagnosticsState check = const DiagnosticsState(),
  bool measuring = false,
  DateTime? asOf,
}) => StatusField(
  summary: summary,
  networkName: 'Lab AP',
  radioReadings: const [(label: 'Signal', value: '-55 dBm')],
  lineReadings: const [(label: 'Ping', value: '12 ms')],
  onAction: onAction ?? (_) {},
  onMeasure: onMeasure ?? () {},
  onStop: onStop ?? () {},
  actions: (_) => const [],
  check: check,
  measuring: measuring,
  atHome: true,
  asOf: asOf,
);
