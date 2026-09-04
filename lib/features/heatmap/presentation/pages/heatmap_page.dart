import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:torcav/core/logging/app_logger.dart';
import 'package:torcav/core/theme/theme_cubit.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/core/theme/neon_widgets.dart';
import 'package:torcav/core/services/image_watermark_service.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_point.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/presentation/bloc/heatmap_bloc.dart';
import 'package:torcav/features/heatmap/presentation/bloc/scan_phase.dart';
import 'package:torcav/features/heatmap/presentation/widgets/ar_camera_view.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/heatmap_page_models.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/heatmap_tutorial_overlay.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/heatmap_utility_widgets.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/new_session_dialog.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/session_picker_sheet.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/signal_probe_overlay.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap/survey_conclusion_overlay.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap_canvas.dart';
import 'package:torcav/core/extensions/context_extensions.dart';
import '../../domain/services/heatmap_placement_service.dart';

class HeatmapPage extends StatefulWidget {
  const HeatmapPage({super.key});

  @override
  State<HeatmapPage> createState() => _HeatmapPageState();
}

class _HeatmapPageState extends State<HeatmapPage> {
  bool _showTutorial = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstLaunch();
    });
  }

  Future<void> _checkFirstLaunch() async {
    final hive = getIt<HiveStorageService>();
    final hasSeenTutorial = hive.get<bool>('heatmap_tutorial_seen') ?? false;

    if (!hasSeenTutorial) {
      if (mounted) {
        setState(() => _showTutorial = true);
        await hive.save('heatmap_tutorial_seen', true);
      }
    }
  }

  Future<void> _dismissTutorial() async {
    if (mounted) {
      setState(() => _showTutorial = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final copy = HeatmapCopy.of(context);

    return BlocProvider(
      create: (_) => getIt<HeatmapBloc>()..loadSessions(),
      child: Stack(
        children: [
          const _HeatmapView(),
          if (_showTutorial)
            HeatmapTutorialOverlay(copy: copy, onDismiss: _dismissTutorial),
        ],
      ),
    );
  }
}

class _HeatmapView extends StatefulWidget {
  const _HeatmapView();

  @override
  State<_HeatmapView> createState() => _HeatmapViewState();
}

class _HeatmapViewState extends State<_HeatmapView> {
  final _cameraViewKey = GlobalKey();
  final _boundaryKey = GlobalKey();

  /// When not null, we show a premium 'Signal Probe' tooltip.
  Offset? _probePoint;

  @override
  Widget build(BuildContext context) {
    final copy = HeatmapCopy.of(context);

    return BlocBuilder<HeatmapBloc, HeatmapState>(
      builder: (context, state) {
        final bloc = context.read<HeatmapBloc>();
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final isLight = theme.brightness == Brightness.light;

        final isRecording = state.isRecording;
        final isScanning = isRecording && state.phase == ScanPhase.scanning;
        final isReviewing = state.phase == ScanPhase.reviewing;

        final session =
            isRecording ? state.currentSession : state.selectedSession;
        final bottomSafe = MediaQuery.viewPaddingOf(context).bottom;
        final reviewBottomPadding =
            SurveyConclusionOverlay.reservedHeight + bottomSafe + 16;

        final summary = HeatmapSummary.from(
          session:
              session ??
              HeatmapSession(
                id: 'idle',
                name: '',
                points: const [],
                createdAt: DateTime.now(),
              ),
          currentRssi: state.currentRssi,
        );

        // Adaptive RSSI range for canvas color scaling
        final points = session?.points ?? const [];
        final int minRssi =
            points.isEmpty ? -90 : points.map((p) => p.rssi).reduce(math.min);
        final int maxRssi =
            points.isEmpty ? -35 : points.map((p) => p.rssi).reduce(math.max);

        return PopScope(
          canPop: !isRecording,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;

            final l10n = context.l10n;
            final shouldPop =
                await showDialog<bool>(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        backgroundColor: colorScheme.surface,
                        title: Text(
                          l10n.endSurveyDialogTitle,
                          style: GoogleFonts.orbitron(
                            color: colorScheme.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        content: Text(
                          isRecording
                              ? l10n.endSurveyDialogBody
                              : l10n.endSurveyReviewBody,
                          style: GoogleFonts.outfit(
                            color: colorScheme.onSurface,
                            fontSize: 14,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: Text(
                              l10n.cancel,
                              style: GoogleFonts.orbitron(
                                color:
                                    isLight
                                        ? AppColors.textMutedLight
                                        : AppColors.textMuted,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          if (isRecording)
                            TextButton(
                              onPressed: () {
                                bloc.stopSession();
                                Navigator.of(context).pop(true);
                              },
                              child: Text(
                                l10n.save,
                                style: GoogleFonts.orbitron(
                                  color: theme.colorScheme.primary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          TextButton(
                            onPressed: () {
                              if (isRecording) bloc.discardSession();
                              Navigator.of(context).pop(true);
                            },
                            child: Text(
                              isRecording
                                  ? l10n.discardAction
                                  : l10n.exitAction,
                              style: GoogleFonts.orbitron(
                                color:
                                    isLight
                                        ? AppColors.inkRed
                                        : AppColors.neonRed,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                ) ??
                false;

            if (shouldPop && context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: Scaffold(
            backgroundColor: Colors.transparent,
            resizeToAvoidBottomInset: false,
            appBar:
                isScanning
                    ? null
                    : AppBar(
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                        onPressed: () async {
                          if (!isRecording) {
                            Navigator.of(context).pop();
                          } else {
                            unawaited(Navigator.of(context).maybePop());
                          }
                        },
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NeonText(
                            copy.pageTitle,
                            style: GoogleFonts.orbitron(
                              color:
                                  isLight
                                      ? AppColors.inkCyan
                                      : AppColors.neonCyan,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.6,
                            ),
                            glowRadius: isLight ? 4 : 8,
                          ),
                          Text(
                            copy.pageSubtitle,
                            style: context.type.caption.copyWith(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        IconButton(
                          icon: Icon(
                            isLight
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                          ),
                          color: colorScheme.primary,
                          tooltip: copy.themeToggleTooltip,
                          onPressed: () => getIt<ThemeCubit>().toggle(),
                        ),
                        IconButton(
                          icon: const Icon(Icons.history_rounded),
                          color: colorScheme.primary,
                          tooltip: copy.historyTooltip,
                          onPressed:
                              () => _showSessionsPicker(
                                context,
                                state.sessions,
                                copy,
                              ),
                        ),
                      ],
                    ),
            body: Stack(
              fit: StackFit.expand,
              children: [
                // 2D Result / Idle Layer
                Stack(
                  fit: StackFit.expand,
                  children: [
                    CanvasBackdrop(summary: summary),
                    if (session != null)
                      Positioned.fill(
                        child: RepaintBoundary(
                          key: _boundaryKey,
                          child: HeatmapCanvas(
                            session: session,
                            showPath: session.points.isNotEmpty,
                            minRssi: minRssi,
                            maxRssi: maxRssi,
                            coverageScore: state.coverageScore,
                            sparseRegion: state.sparseRegion,
                            padding: EdgeInsets.only(
                              bottom: isReviewing ? reviewBottomPadding : 20,
                              top: isScanning ? 100 : 20,
                              left: 20,
                              right: 20,
                            ),
                            onTap: (metric) {
                              setState(() => _probePoint = metric);
                            },
                          ),
                        ),
                      ),
                    if (_shouldShowCanvasEmptyState(state, summary))
                      CanvasEmptyState(
                        state: state,
                        copy: copy,
                        onStart:
                            () => _showNewSessionDialog(context, bloc, copy),
                      ),
                    if (isReviewing && _probePoint == null && session != null)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: SurveyConclusionOverlay(
                          summary: summary,
                          copy: copy,
                          // The coverage half of "root cause + evidence +
                          // action": the survey measured, this says what to
                          // do about it.
                          placement: getIt<HeatmapPlacementService>().analyze(
                            session.points,
                          ),
                          onRestart: () => bloc.startSession(session.name),
                          onDone: bloc.finishSession,
                          onRename:
                              () => _handleRename(context, bloc, session, copy),
                          onShare: () => _handleShare(session, copy),
                        ),
                      ),
                    if (_probePoint != null && session != null)
                      SignalProbeOverlay(
                        point: _findNearestPoint(session.points, _probePoint!),
                        onDismiss: () => setState(() => _probePoint = null),
                        copy: copy,
                      ),
                  ],
                ),

                // Camera scanning layer — shown during recording.
                if (isRecording)
                  ArCameraView(
                    key: _cameraViewKey,
                    onFinish: bloc.stopSession,
                    onDiscard: bloc.discardSession,
                  ),
              ],
            ),
            floatingActionButton:
                !isRecording
                    ? NeonButton(
                      onPressed:
                          () => _showNewSessionDialog(context, bloc, copy),
                      icon: Icons.add_rounded,
                      label: copy.startSurvey,
                    )
                    : null,
          ),
        );
      },
    );
  }

  void _showNewSessionDialog(
    BuildContext context,
    HeatmapBloc bloc,
    HeatmapCopy copy,
  ) {
    showDialog<void>(
      context: context,
      builder:
          (ctx) => BlocProvider.value(
            value: bloc,
            child: NewSessionDialog(bloc: bloc, copy: copy),
          ),
    );
  }

  void _showSessionsPicker(
    BuildContext context,
    List<HeatmapSession> sessions,
    HeatmapCopy copy,
  ) {
    final theme = Theme.of(context);
    final bloc = context.read<HeatmapBloc>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder:
          (ctx) => BlocProvider.value(
            value: bloc,
            child: SessionPickerSheet(
              sessions: sessions,
              copy: copy,
              onSelect: (session) {
                bloc.selectSession(session);
                Navigator.of(context).pop();
              },
            ),
          ),
    );
  }

  bool _shouldShowCanvasEmptyState(HeatmapState state, HeatmapSummary summary) {
    return summary.sampleCount == 0;
  }

  HeatmapPoint? _findNearestPoint(List<HeatmapPoint> points, Offset metric) {
    if (points.isEmpty) return null;
    HeatmapPoint? closest;
    double minSqDist = double.infinity;
    for (final p in points) {
      final dx = p.floorX - metric.dx;
      final dy = p.floorY - metric.dy;
      final d2 = dx * dx + dy * dy;
      if (d2 < minSqDist) {
        minSqDist = d2;
        closest = p;
      }
    }
    return minSqDist < 25.0 ? closest : null;
  }

  void _handleRename(
    BuildContext context,
    HeatmapBloc bloc,
    HeatmapSession session,
    HeatmapCopy copy,
  ) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final controller = TextEditingController(text: session.name);
    final result = showDialog<String>(
      context: context,
      builder:
          (ctx) => BlocProvider.value(
            value: bloc,
            child: AlertDialog(
              backgroundColor: theme.colorScheme.surface,
              title: Text(
                copy.renameDialogTitle,
                style: GoogleFonts.orbitron(
                  color: theme.colorScheme.onSurface,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: TextField(
                controller: controller,
                style: GoogleFonts.outfit(color: theme.colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: copy.sessionNameField,
                  hintStyle: TextStyle(
                    color:
                        isLight
                            ? AppColors.textMutedLight
                            : AppColors.textMuted,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.primary),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    copy.cancel,
                    style: TextStyle(
                      color:
                          isLight
                              ? AppColors.textMutedLight
                              : AppColors.textMuted,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, controller.text),
                  child: Text(
                    copy.save,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                ),
              ],
            ),
          ),
    );

    result.then((newName) {
      if (newName != null && newName.isNotEmpty) {
        bloc.renameSession(newName);
      }
    });
  }

  Future<void> _handleShare(HeatmapSession session, HeatmapCopy copy) async {
    try {
      // Safe type-check: `as RenderRepaintBoundary?` non-null farklı tipte
      // CastError fırlatabilir. `is!` ile explicit guard + future regression'lar
      // için log.
      final renderObject = _boundaryKey.currentContext?.findRenderObject();
      if (renderObject is! RenderRepaintBoundary) {
        if (renderObject != null) {
          AppLogger.w(
            'Heatmap share: expected RenderRepaintBoundary, '
            'got ${renderObject.runtimeType}',
          );
        }
        return;
      }
      final boundary = renderObject;

      final image = await boundary.toImage(pixelRatio: 3.0);

      // Add Torcav watermark
      final watermarkService = getIt<ImageWatermarkService>();
      final watermarkedImage = await watermarkService.addWatermark(
        image,
        titleText: copy.shareSubject,
        subtitleText: copy.shareText,
      );

      final byteData = await watermarkedImage.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) return;

      final buffer = byteData.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/torcav_heatmap_${session.id}.png');
      await file.writeAsBytes(buffer);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: copy.shareSubject,
          text: copy.shareText,
        ),
      );
    } catch (e, stack) {
      AppLogger.e('Heatmap share failed', error: e, stackTrace: stack);
    }
  }
}
