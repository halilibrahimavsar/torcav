import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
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
        appBar: AppBar(title: Text(l10n.reportsTitle)),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            24,
            8,
            24,
            32 + MediaQuery.viewPaddingOf(context).bottom,
          ),
          children: [
            HomeHealthCard(onShare: (text) => _shareText(context, text)),
            PlainHeading(l10n.reportsScanSection),
            if (latest == null)
              Text(
                l10n.noSnapshotAvailable,
                style: context.type.body.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              )
            else ...[
              Text(
                '${RelativeTime.format(l10n, latest.timestamp)} · '
                '${l10n.networksCount(latest.networks.length)}',
                style: context.type.body.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              PlainSwitchRow(
                title: l10n.reportsMaskIdentifiersTitle,
                subtitle: l10n.reportsMacMaskDesc,
                value: _anonymize,
                onChanged: (v) => setState(() => _anonymize = v),
              ),
              BlocBuilder<ReportsBloc, ReportsState>(
                builder: (context, state) {
                  final busy = state is ReportsLoading;
                  final snapshot = _maybeAnonymize(latest);
                  return Column(
                    children: [
                      for (final (format, label) in [
                        (ReportFormat.pdf, l10n.exportPdf),
                        (ReportFormat.html, l10n.exportHtml),
                        (ReportFormat.csv, l10n.exportCsvLabel),
                        (ReportFormat.json, l10n.exportJson),
                      ])
                        PlainRow(
                          title: label,
                          onTap:
                              busy
                                  ? null
                                  : () => context.read<ReportsBloc>().add(
                                    GenerateReport(
                                      snapshot,
                                      format,
                                      _getReportLabels(context),
                                    ),
                                  ),
                        ),
                      PlainRow(
                        title: l10n.printPdf,
                        onTap: busy ? null : () => _printPdf(context, snapshot),
                      ),
                    ],
                  );
                },
              ),
              PdfPasswordField(
                value: _pdfPassword,
                onChanged: (v) => setState(() => _pdfPassword = v),
              ),
            ],
            const SizedBox(height: 12),
            PlainFold(
              title: l10n.exportLocalDataTitle,
              child: const LocalDataExportCard(),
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
      disclaimerTitle: l10n.reportDisclaimerTitle,
      disclaimerBody: l10n.reportDisclaimerBody,
      openSecurity: l10n.wifiSecurityOpen,
      androidScan: l10n.scanSourceAndroid,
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
      final shared = await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: l10n.saveReportDialog),
      );
      // The file sits in the app's cache, where nobody can open it: only a
      // completed share is worth announcing.
      if (context.mounted && shared.status == ShareResultStatus.success) {
        _toast(context, l10n.reportShared);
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
      final shared = await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: l10n.savePdfReportDialog,
        ),
      );
      if (context.mounted && shared.status == ShareResultStatus.success) {
        _toast(context, l10n.reportShared);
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
