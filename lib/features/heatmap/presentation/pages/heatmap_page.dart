import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/logging/app_logger.dart';
import 'package:torcav/core/services/image_watermark_service.dart';
import 'package:torcav/core/theme/prominent_disclosure_dialog.dart';
import 'package:torcav/core/theme/widgets/plain_row.dart';
import 'package:torcav/core/theme/widgets/plain_sheet.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_point.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/domain/services/heatmap_placement_service.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tier.dart';
import 'package:torcav/features/heatmap/presentation/bloc/heatmap_bloc.dart';
import 'package:torcav/features/heatmap/presentation/bloc/scan_phase.dart';
import 'package:torcav/features/heatmap/presentation/signal_tier_label.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/heatmap_intro.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/heatmap_legend.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap_canvas.dart';
import 'package:torcav/features/heatmap/presentation/widgets/walk_result_panel.dart';
import 'package:torcav/features/heatmap/presentation/widgets/walk_view.dart';

/// "It doesn't reach one room": walk the home, see where it is weak, read the
/// one thing to do about it.
class HeatmapPage extends StatelessWidget {
  const HeatmapPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<HeatmapBloc>()..loadSessions(),
    child: const HeatmapView(),
  );
}

enum _ResultAction { rename, again }

@visibleForTesting
class HeatmapView extends StatefulWidget {
  const HeatmapView({super.key});

  @override
  State<HeatmapView> createState() => _HeatmapViewState();
}

class _HeatmapViewState extends State<HeatmapView> {
  final _mapKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HeatmapBloc, HeatmapState>(
      builder: (context, state) {
        final bloc = context.read<HeatmapBloc>();
        final result =
            state.phase == ScanPhase.reviewing ? state.selectedSession : null;
        return PopScope(
          canPop: !state.isRecording,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) unawaited(_leaveWalk(context, bloc));
          },
          child: Scaffold(
            backgroundColor: Colors.transparent,
            resizeToAvoidBottomInset: false,
            appBar:
                state.isRecording
                    ? null
                    : AppBar(
                      title: Text(
                        result?.name ?? context.l10n.heatmapPageTitle,
                      ),
                      actions:
                          result == null
                              ? _introActions(context, state)
                              : _resultActions(context, bloc, result),
                    ),
            body:
                state.isRecording
                    ? WalkView(onFinish: bloc.stopSession)
                    : result == null
                    ? _intro(context, bloc)
                    : _result(context, bloc, result),
          ),
        );
      },
    );
  }

  Widget _intro(BuildContext context, HeatmapBloc bloc) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Expanded(child: HeatmapIntro()),
      SafeArea(
        top: false,
        minimum: EdgeInsets.only(
          bottom: MediaQuery.viewPaddingOf(context).bottom,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: FilledButton(
            key: const ValueKey('heatmap-start'),
            onPressed: () => unawaited(_startWalk(context, bloc)),
            child: Text(context.l10n.heatmapStartSurvey),
          ),
        ),
      ),
    ],
  );

  Widget _result(
    BuildContext context,
    HeatmapBloc bloc,
    HeatmapSession session,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        flex: 5,
        child: RepaintBoundary(
          key: _mapKey,
          child: HeatmapCanvas(
            session: session,
            showPath: true,
            padding: const EdgeInsets.all(20),
            onTap: (spot) => _showSpot(context, session.points, spot),
          ),
        ),
      ),
      const Padding(
        padding: EdgeInsets.fromLTRB(24, 12, 24, 0),
        child: HeatmapLegend(),
      ),
      Flexible(
        flex: 5,
        child: WalkResultPanel(
          suggestion: getIt<HeatmapPlacementService>().analyze(session.points),
          onDone: bloc.finishSession,
        ),
      ),
    ],
  );

  List<Widget> _introActions(BuildContext context, HeatmapState state) => [
    if (state.sessions.isNotEmpty)
      IconButton(
        icon: const Icon(Icons.history_rounded),
        tooltip: context.l10n.heatmapHistoryTooltip,
        onPressed: () => _showEarlierWalks(context),
      ),
  ];

  List<Widget> _resultActions(
    BuildContext context,
    HeatmapBloc bloc,
    HeatmapSession session,
  ) {
    final l10n = context.l10n;
    return [
      IconButton(
        icon: const Icon(Icons.share_rounded),
        tooltip: l10n.heatmapShareHeatmap,
        onPressed: () => unawaited(_share(context, session)),
      ),
      PopupMenuButton<_ResultAction>(
        onSelected:
            (action) => switch (action) {
              _ResultAction.rename => unawaited(
                _rename(context, bloc, session),
              ),
              _ResultAction.again => unawaited(_startWalk(context, bloc)),
            },
        itemBuilder:
            (_) => [
              PopupMenuItem(
                value: _ResultAction.rename,
                child: Text(l10n.heatmapRenameSurvey),
              ),
              PopupMenuItem(
                value: _ResultAction.again,
                child: Text(l10n.heatmapRestartSurvey),
              ),
            ],
      ),
    ];
  }

  /// The walk names itself after the moment and can be renamed once it is
  /// worth keeping. What location is for is said before Android asks — and
  /// only if it still has to.
  Future<void> _startWalk(BuildContext context, HeatmapBloc bloc) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    if (!await Permission.location.isGranted) {
      if (!context.mounted) return;
      final proceed = await showDialog<bool>(
        context: context,
        builder:
            (ctx) => ProminentDisclosureDialog(
              title: l10n.heatmapPermissionsTitle,
              description: l10n.newSessionPermLocation,
              icon: Icons.map_rounded,
              privacyPoints: [l10n.consentNoTracking],
              actionLabel: l10n.continueLabel,
              onAccept: () => Navigator.of(ctx).pop(true),
              onCancel: () => Navigator.of(ctx).pop(false),
            ),
      );
      if (proceed != true) return;
      // Step detection runs on the raw accelerometer stream, which needs no
      // runtime permission — ACTIVITY_RECOGNITION is not requested and is
      // stripped in the manifest.
      await Permission.location.request();
    }
    if (!context.mounted) return;
    bloc.startSession(_moment(DateTime.now(), locale));
  }

  static String _moment(DateTime at, String locale) {
    // Kurdish has no date symbols of its own in intl.
    final known = DateFormat.localeExists(locale) ? locale : 'en';
    return DateFormat.MMMd(known).add_Hm().format(at);
  }

  Future<void> _leaveWalk(BuildContext context, HeatmapBloc bloc) async {
    final l10n = context.l10n;
    if (bloc.state.currentSession?.points.isNotEmpty ?? false) {
      final leave = await showDialog<bool>(
        context: context,
        builder:
            (ctx) => AlertDialog(
              title: Text(l10n.endSurveyDialogTitle),
              content: Text(l10n.endSurveyDialogBody),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(ctx).colorScheme.error,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: Text(l10n.walkDiscard),
                ),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(l10n.walkKeepGoing),
                ),
              ],
            ),
      );
      if (leave != true) return;
    }
    bloc.discardSession();
  }

  void _showEarlierWalks(BuildContext context) {
    final bloc = context.read<HeatmapBloc>();
    final l10n = context.l10n;
    unawaited(
      showPlainSheet<void>(
        context,
        title: l10n.heatmapSavedSurveysTitle,
        children:
            (sheet) => [
              BlocBuilder<HeatmapBloc, HeatmapState>(
                bloc: bloc,
                builder: (_, state) {
                  if (state.sessions.isEmpty) {
                    return Text(l10n.heatmapNoSavedSurveys);
                  }
                  return Column(
                    children: [
                      for (final session in state.sessions)
                        PlainRow(
                          title: session.name,
                          subtitle: placementText(
                            l10n,
                            getIt<HeatmapPlacementService>()
                                .analyze(session.points)
                                .headlineKey,
                          ),
                          divider: session != state.sessions.last,
                          onTap: () {
                            Navigator.of(sheet).pop();
                            bloc.selectSession(session);
                          },
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline_rounded),
                            tooltip: l10n.heatmapDeleteSurveyTooltip,
                            onPressed:
                                () => unawaited(bloc.deleteSession(session.id)),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
      ),
    );
  }

  /// How the signal was where the map was touched. Touching where nobody
  /// walked says nothing, because nothing was measured there.
  void _showSpot(BuildContext context, List<HeatmapPoint> points, Offset at) {
    HeatmapPoint? nearest;
    var best = 4.0; // within two metres
    for (final p in points) {
      final distance = (Offset(p.floorX, p.floorY) - at).distanceSquared;
      if (distance < best) {
        best = distance;
        nearest = p;
      }
    }
    if (nearest == null) return;
    final l10n = context.l10n;
    final spot = nearest;
    unawaited(
      showPlainSheet<void>(
        context,
        title: l10n.walkSpotTitle(signalTierFor(spot.rssi).label(l10n)),
        children:
            (_) => [
              PlainRow(title: l10n.rssiLabel, value: '${spot.rssi} dBm'),
              if (spot.ssid.isNotEmpty)
                PlainRow(title: l10n.networkLabel, value: spot.ssid),
              PlainRow(
                title: l10n.capturedLabel,
                value: DateFormat('HH:mm').format(spot.timestamp),
                divider: false,
              ),
            ],
      ),
    );
  }

  Future<void> _rename(
    BuildContext context,
    HeatmapBloc bloc,
    HeatmapSession session,
  ) async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _RenameDialog(initial: session.name),
    );
    if (name != null && name.trim().isNotEmpty) {
      await bloc.renameSession(name.trim());
    }
  }

  Future<void> _share(BuildContext context, HeatmapSession session) async {
    final l10n = context.l10n;
    try {
      final map = _mapKey.currentContext?.findRenderObject();
      if (map is! RenderRepaintBoundary) return;
      final marked = await getIt<ImageWatermarkService>().addWatermark(
        await map.toImage(pixelRatio: 3),
        titleText: l10n.heatmapShareSubject,
        subtitleText: l10n.heatmapShareText,
      );
      final png = await marked.toByteData(format: ui.ImageByteFormat.png);
      if (png == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/torcav_heatmap_${session.id}.png');
      await file.writeAsBytes(png.buffer.asUint8List());
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: l10n.heatmapShareSubject,
          text: l10n.heatmapShareText,
        ),
      );
    } catch (e, stack) {
      AppLogger.e('Heatmap share failed', error: e, stackTrace: stack);
    }
  }
}

class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.initial});

  final String initial;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final _name = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.heatmapRenameDialogTitle),
      content: TextField(
        controller: _name,
        autofocus: true,
        decoration: InputDecoration(labelText: l10n.heatmapSessionNameField),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_name.text),
          child: Text(l10n.heatmapSave),
        ),
      ],
    );
  }
}
