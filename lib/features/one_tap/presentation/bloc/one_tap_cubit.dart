import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/settings/app_settings_store.dart';
import '../../../diagnostics/domain/entities/diagnosis_result.dart';
import '../../../ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import '../../../ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import '../../domain/entities/improvement.dart';
import '../../domain/services/one_tap_planner.dart';
import 'one_tap_state.dart';

/// Turns [improvement] on (or off); returns whether it took effect. Lives in
/// the UI because Android's permission prompts need a screen.
typedef ImprovementRunner = Future<bool> Function(ImprovementKind improvement);

/// Plans what the one button does and runs it, one improvement at a time.
@injectable
class OneTapCubit extends Cubit<OneTapState> {
  OneTapCubit(this._stabilizer, this._settings) : super(const OneTapState());

  final PingStabilizerCubit _stabilizer;
  final AppSettingsStore _settings;

  /// Measures the DNS and builds the plan for [diagnosis]. With [only], the
  /// plan is limited to those improvements — and nothing is measured when
  /// none of them needs it.
  Future<void> prepare(
    DiagnosisResult diagnosis, {
    Set<ImprovementKind> only = const {...ImprovementKind.values},
  }) async {
    emit(const OneTapState());
    if (only.contains(ImprovementKind.fasterDns)) {
      await _stabilizer.refreshDnsVerdict();
      if (isClosed) return;
    }
    final dnsActive = _stabilizer.state.status == StabilizerStatus.active;
    final plan = const OneTapPlanner().plan(
      diagnosis: diagnosis,
      dns: _stabilizer.state.dnsVerdict,
      dnsActive: dnsActive,
      settings: _settings.value,
    );
    emit(
      OneTapState(
        preparing: false,
        dnsActive: dnsActive,
        items: [
          for (final improvement in plan)
            if (only.contains(improvement.kind))
              OneTapItem(improvement, selected: improvement.preselected),
        ],
      ),
    );
  }

  void toggle(ImprovementKind kind) {
    if (state.applying) return;
    _update(kind, (i) => i.open ? i.copyWith(selected: !i.selected) : i);
  }

  /// Applies everything selected. One that fails does not stop the others.
  Future<void> apply(ImprovementRunner run) async {
    if (!state.canApply) return;
    final chosen = [
      for (final i in state.items)
        if (i.open && i.selected) i.kind,
    ];
    for (final kind in chosen) {
      await _run(kind, run, ImprovementStatus.applied);
      if (isClosed) return;
    }
  }

  Future<void> undo(ImprovementKind kind, ImprovementRunner run) =>
      _run(kind, run, ImprovementStatus.pending);

  Future<void> _run(
    ImprovementKind kind,
    ImprovementRunner run,
    ImprovementStatus onSuccess,
  ) async {
    final before = state.items.firstWhere((i) => i.kind == kind).status;
    _update(kind, (i) => i.copyWith(status: ImprovementStatus.applying));
    var ok = false;
    try {
      ok = await run(kind);
    } catch (_) {
      // Shown as failed; the feature logs its own details.
    }
    if (isClosed) return;
    final failed =
        before == ImprovementStatus.applied ? before : ImprovementStatus.failed;
    _update(kind, (i) => i.copyWith(status: ok ? onSuccess : failed));
  }

  void _update(ImprovementKind kind, OneTapItem Function(OneTapItem) change) {
    emit(
      state.copyWith(
        items: [for (final i in state.items) i.kind == kind ? change(i) : i],
      ),
    );
  }
}
