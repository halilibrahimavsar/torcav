import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../wifi_scan/domain/entities/scan_snapshot.dart';
import '../../../wifi_scan/domain/entities/wifi_observation.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../../domain/entities/report_labels.dart';
import '../../domain/services/pdf_lock_service.dart';
import '../../domain/usecases/generate_report_usecase.dart';
import '../bloc/reports_bloc.dart';
import '../widgets/home_health_card.dart';
import '../widgets/local_data_export_card.dart';
import '../widgets/pdf_password_field.dart';
import '../widgets/report_anonymization_tile.dart';
import '../widgets/report_export_grid.dart';
import '../widgets/session_summary_card.dart';

/// Reports page allowing scanning snapshots export, PDF security locking,
/// local data backup, and health analysis.
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReportsBloc>(),
      child: const ReportsView(),
    );
  }
}

class ReportsView extends StatefulWidget {
  const ReportsView({super.key});

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  bool _anonymize = true;
  String _pdfPassword = '';

  /// Returns a copy of [snapshot] with the last 3 BSSID octets and SSID masked.
  ScanSnapshot _maybeAnonymize(ScanSnapshot snapshot) {
    if (!_anonymize) return snapshot;
    final redacted =
        snapshot.networks.map((obs) {
          final parts = obs.bssid.split(':');
          final maskedBssid =
              parts.length == 6
                  ? '${parts[0]}:${parts[1]}:${parts[2]}:XX:XX:XX'
                  : obs.bssid;
          final maskedSsid =
              obs.ssid.isEmpty
                  ? obs.ssid
                  : '${obs.ssid[0]}${'*' * (obs.ssid.length - 1).clamp(1, 12)}';
          return WifiObservation(
            ssid: maskedSsid,
            bssid: maskedBssid,
            signalDbmSamples: obs.signalDbmSamples,
            avgSignalDbm: obs.avgSignalDbm,
            signalStdDev: obs.signalStdDev,
            channel: obs.channel,
            frequency: obs.frequency,
            security: obs.security,
            vendor: obs.vendor,
            isHidden: obs.isHidden,
            seenCount: obs.seenCount,
            channelWidthMhz: obs.channelWidthMhz,
            wifiStandard: obs.wifiStandard,
            hasWps: obs.hasWps,
            hasPmf: obs.hasPmf,
            rawCapabilities: obs.rawCapabilities,
            apMldMac: obs.apMldMac,
            estimatedMaxThroughputMbps: obs.estimatedMaxThroughputMbps,
            spatialStreams: obs.spatialStreams,
            isRandomizedBssid: obs.isRandomizedBssid,
          );
        }).toList();
    return ScanSnapshot(
      timestamp: snapshot.timestamp,
      backendUsed: snapshot.backendUsed,
      interfaceName: snapshot.interfaceName,
      networks: redacted,
      channelStats: snapshot.channelStats,
      bandStats: snapshot.bandStats,
    );
  }

  @override
  Widget build(BuildContext context) {
    final latest = getIt<ScanSessionStore>().latest;
    final l10n = context.l10n;

    return BlocListener<ReportsBloc, ReportsState>(
      listener: (context, state) {
        if (state is ReportGenerated) {
          _handleGeneratedReport(context, state);
        } else if (state is ReportsFailure) {
          context.showError('${l10n.errorLabel}: ${state.message}');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: NeonText(
            l10n.reportsTitle.toUpperCase(),
            style: GoogleFonts.orbitron(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
            glowRadius: 8,
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            // ── Header Section ──
            StaggeredEntry(
              delay: const Duration(milliseconds: 100),
              child: NeonSectionHeader(
                label: l10n.sectionStatus,
                icon: Icons.analytics_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            StaggeredEntry(
              delay: const Duration(milliseconds: 150),
              child: Text(
                l10n.reportsSubtitle,
                style: GoogleFonts.rajdhani(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 15,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Session Snapshot ──
            if (latest == null)
              StaggeredEntry(
                delay: const Duration(milliseconds: 200),
                child: NeonCard(
                  glowColor: Theme.of(context).colorScheme.outline,
                  glowIntensity: 0.04,
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.1),
                        ),
                        child: Icon(
                          Icons.info_outline_rounded,
                          color: Theme.of(context).colorScheme.outline,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          l10n.noSnapshotAvailable,
                          style: GoogleFonts.rajdhani(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              StaggeredEntry(
                delay: const Duration(milliseconds: 200),
                child: SessionSummaryCard(
                  networksCount: latest.networks.length,
                  backend: latest.backendUsed,
                  timestamp: latest.timestamp,
                ),
              ),
              const SizedBox(height: 24),

              // ── Privacy / Redaction Toggle ──
              ReportAnonymizationTile(
                value: _anonymize,
                onChanged: (v) => setState(() => _anonymize = v),
              ),
              const SizedBox(height: 16),

              // ── PDF password (optional, applied post-export) ──
              PdfPasswordField(
                value: _pdfPassword,
                onChanged: (v) => setState(() => _pdfPassword = v),
              ),
              const SizedBox(height: 16),

              // ── Export Options ──
              StaggeredEntry(
                delay: const Duration(milliseconds: 300),
                child: NeonSectionHeader(
                  label: l10n.exportOptionsTitle,
                  icon: Icons.ios_share_rounded,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 16),
              BlocBuilder<ReportsBloc, ReportsState>(
                builder: (context, state) {
                  final isLoading = state is ReportsLoading;
                  final exportSnapshot = _maybeAnonymize(latest);
                  final labels = _getReportLabels(context);

                  return ReportExportGrid(
                    isLoading: isLoading,
                    onExportJson:
                        () => context.read<ReportsBloc>().add(
                          GenerateReport(
                            exportSnapshot,
                            ReportFormat.json,
                            labels,
                          ),
                        ),
                    onExportHtml:
                        () => context.read<ReportsBloc>().add(
                          GenerateReport(
                            exportSnapshot,
                            ReportFormat.html,
                            labels,
                          ),
                        ),
                    onExportPdf:
                        () => context.read<ReportsBloc>().add(
                          GenerateReport(
                            exportSnapshot,
                            ReportFormat.pdf,
                            labels,
                          ),
                        ),
                    onExportCsv:
                        () => context.read<ReportsBloc>().add(
                          GenerateReport(
                            exportSnapshot,
                            ReportFormat.csv,
                            labels,
                          ),
                        ),
                    onPrintPdf: () => _printPdf(context, exportSnapshot),
                  );
                },
              ),
            ],
            const SizedBox(height: 24),

            // ── Home health ──
            StaggeredEntry(
              delay: const Duration(milliseconds: 660),
              child: HomeHealthCard(
                onShare: (text) => _shareText(context, text),
              ),
            ),
            const SizedBox(height: 24),

            // ── Export Local Data ──
            const StaggeredEntry(
              delay: Duration(milliseconds: 700),
              child: LocalDataExportCard(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleGeneratedReport(
    BuildContext context,
    ReportGenerated state,
  ) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    if (state.format == ReportFormat.json) {
      await _saveTextFile(
        context: context,
        suggestedName: 'torcav_scan_$timestamp.json',
        contents: state.content as String,
      );
    } else if (state.format == ReportFormat.html) {
      await _saveTextFile(
        context: context,
        suggestedName: 'torcav_scan_$timestamp.html',
        contents: state.content as String,
      );
    } else if (state.format == ReportFormat.pdf) {
      var bytes = state.content as Uint8List;
      var name = 'torcav_scan_$timestamp.pdf';
      if (_pdfPassword.isNotEmpty) {
        bytes = const PdfLockService().lock(
          payload: bytes,
          password: _pdfPassword,
        );
        name = 'torcav_scan_$timestamp.torcav-pdf';
      }
      await _savePdfFile(context: context, suggestedName: name, bytes: bytes);
    } else if (state.format == ReportFormat.csv) {
      await _saveTextFile(
        context: context,
        suggestedName: 'torcav_scan_$timestamp.csv',
        contents: state.content as String,
      );
    }
  }

  Future<void> _printPdf(BuildContext context, ScanSnapshot snapshot) async {
    await Printing.layoutPdf(
      onLayout: (_) async {
        final result = await getIt<GenerateReportUseCase>()(
          snapshot,
          ReportFormat.pdf,
          _getReportLabels(context),
        );
        return result.fold(
          (failure) => Uint8List(0),
          (content) => content as Uint8List,
        );
      },
      name: context.l10n.reportsShareSubject,
    );
  }

  ReportLabels _getReportLabels(BuildContext context) {
    final l10n = context.l10n;
    return ReportLabels(
      reportTitle: l10n.scanReportTitle,
      timeLabel: l10n.reportTime,
      backendLabel: l10n.backendLabel,
      interfaceLabel: l10n.interfaceLabel,
      networksTitle: l10n.networksLabel,
      ssidHeader: l10n.ssidHeader,
      bssidHeader: l10n.bssidHeader,
      dbmHeader: l10n.dbmHeader,
      securityHeader: l10n.securityLabel,
      channelHeader: l10n.channelHeader,
      hiddenLabel: l10n.hiddenLabel,
    );
  }

  Future<void> _shareText(BuildContext context, String text) async {
    final l10n = context.l10n;
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}/torcav_health_${DateTime.now().millisecondsSinceEpoch}.txt',
      );
      await file.writeAsString(text);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: l10n.healthReportTitle),
      );
    } catch (e) {
      if (context.mounted) _toast(context, '${l10n.errorLabel}: $e');
    }
  }

  Future<void> _saveTextFile({
    required BuildContext context,
    required String suggestedName,
    required String contents,
  }) async {
    final l10n = context.l10n;
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$suggestedName');
      await file.writeAsString(contents);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: l10n.saveReportDialog),
      );
      if (context.mounted) {
        _toast(context, l10n.savedToast(file.path));
      }
    } catch (e) {
      if (context.mounted) {
        _toast(context, '${l10n.errorLabel}: $e');
      }
    }
  }

  Future<void> _savePdfFile({
    required BuildContext context,
    required String suggestedName,
    required Uint8List bytes,
  }) async {
    final l10n = context.l10n;
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$suggestedName');
      await file.writeAsBytes(bytes);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: l10n.savePdfReportDialog,
        ),
      );
      if (context.mounted) {
        _toast(context, l10n.savedToast(file.path));
      }
    } catch (e) {
      if (context.mounted) {
        _toast(context, '${l10n.errorLabel}: $e');
      }
    }
  }

  void _toast(BuildContext context, String message) {
    context.showInfo(message);
  }
}
