import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../domain/entities/user_data_category.dart';
import '../../domain/services/local_data_export_service.dart';
import '../extensions/user_data_category_extension.dart';
import 'data_category_labels.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// "Export Local Data" section on the Reports page.
///
/// Lets the user pick any single data category — or "All Categories" — and
/// share/save it as a JSON file. Identifier-bearing categories support an
/// anonymisation toggle.
class LocalDataExportCard extends StatefulWidget {
  const LocalDataExportCard({super.key});

  @override
  State<LocalDataExportCard> createState() => _LocalDataExportCardState();
}

class _LocalDataExportCardState extends State<LocalDataExportCard> {
  /// `null` = "All Categories".
  UserDataCategory? _selected = UserDataCategory.wifiScanHistory;
  ExportFormat _format = ExportFormat.json;
  bool _anonymize = true;
  bool _busy = false;

  bool get _supportsAnonymise =>
      _selected == null || _selected!.carriesIdentifiers;

  /// "All Categories" + CSV is intentionally unsupported (12 incompatible
  /// schemas can't share a single flat table).
  bool get _csvAvailable => _selected != null;

  Future<void> _export() async {
    if (_busy) return;
    setState(() => _busy = true);

    final l10n = context.l10n;
    final noDataMsg =
        _selected != null
            ? l10n.exportNoDataYet(DataCategoryLabels.resolve(l10n, _selected!))
            : '';
    final subjectMsg = l10n.exportSubject;
    final failPrefix = l10n.exportFailedError('');

    try {
      final service = getIt<LocalDataExportService>();
      final document =
          _selected == null
              ? await service.exportAll(
                format: _format,
                anonymize: _anonymize,
                nameOf: (c) => DataCategoryLabels.resolve(l10n, c),
              )
              : await service.exportCategory(
                _selected!,
                format: _format,
                anonymize: _anonymize,
              );

      // Empty-category short-circuit (only meaningful for JSON wrapper —
      // CSV/HTML render natively as empty doc).
      if (!mounted) return;
      if (_format == ExportFormat.json &&
          _selected != null &&
          _isEmptyPayload(document)) {
        context.showWarning(noDataMsg);
        return;
      }

      final dir = await getTemporaryDirectory();
      final timestamp =
          DateTime.now()
              .toIso8601String()
              .replaceAll(':', '-')
              .split('.')
              .first;
      final ext = _format.fileExtension;
      final fileName =
          _selected == null
              ? 'torcav_all_$timestamp.$ext'
              : 'torcav_${_selected!.jsonKey}_$timestamp.$ext';
      final file = File('${dir.path}/$fileName');
      await file.writeAsString(document);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: subjectMsg),
      );
    } catch (e) {
      if (!mounted) return;
      context.showError('$failPrefix$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool _isEmptyPayload(String pretty) {
    try {
      final parsed = jsonDecode(pretty);
      if (parsed is! Map) return false;
      final data = parsed['data'];
      if (data == null) return true;
      if (data is List) return data.isEmpty;
      if (data is Map) return data.isEmpty;
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.exportLocalDataDesc,
            style: context.type.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<UserDataCategory?>(
            initialValue: _selected,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.exportCategoryLabel),
            items: [
              DropdownMenuItem<UserDataCategory?>(
                child: Row(
                  children: [
                    const Icon(Icons.all_inclusive_rounded, size: 16),
                    const SizedBox(width: 10),
                    Text(l10n.allCategoriesLabel),
                  ],
                ),
              ),
              for (final cat in UserDataCategory.values)
                DropdownMenuItem<UserDataCategory?>(
                  value: cat,
                  child: Row(
                    children: [
                      Icon(cat.icon, size: 16),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          cat.localizedLabel(context),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
            onChanged:
                _busy
                    ? null
                    : (value) {
                      setState(() {
                        _selected = value;
                        // Snap CSV → JSON when switching to "All categories".
                        if (value == null && _format == ExportFormat.csv) {
                          _format = ExportFormat.json;
                        }
                      });
                    },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<ExportFormat>(
            initialValue: _format,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.exportFormatLabel),
            items: [
              DropdownMenuItem(
                value: ExportFormat.json,
                child: Row(
                  children: [
                    const Icon(Icons.data_object_rounded, size: 16),
                    const SizedBox(width: 10),
                    Text(l10n.jsonExportLabel),
                  ],
                ),
              ),
              DropdownMenuItem(
                value: ExportFormat.csv,
                enabled: _csvAvailable,
                child: Row(
                  children: [
                    Icon(
                      Icons.table_chart_rounded,
                      size: 16,
                      color:
                          _csvAvailable
                              ? null
                              : Theme.of(context).disabledColor,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _csvAvailable
                          ? l10n.csvExportLabel
                          : l10n.csvSingleCategoryOnlyLabel,
                      style: TextStyle(
                        color:
                            _csvAvailable
                                ? null
                                : Theme.of(context).disabledColor,
                      ),
                    ),
                  ],
                ),
              ),
              DropdownMenuItem(
                value: ExportFormat.html,
                child: Row(
                  children: [
                    const Icon(Icons.html_rounded, size: 16),
                    const SizedBox(width: 10),
                    Text(l10n.htmlExportLabel),
                  ],
                ),
              ),
            ],
            onChanged:
                _busy
                    ? null
                    : (value) {
                      if (value == null) return;
                      if (value == ExportFormat.csv && !_csvAvailable) return;
                      setState(() => _format = value);
                    },
          ),
          const SizedBox(height: 12),
          PlainSwitchRow(
            title: l10n.anonymizeIdentifiersLabel,
            subtitle:
                _supportsAnonymise
                    ? l10n.anonymizeIdentifiersDesc
                    : l10n.noIdentifiersToMaskDesc,
            value: _anonymize,
            onChanged:
                !_supportsAnonymise || _busy
                    ? null
                    : (v) => setState(() => _anonymize = v),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : _export,
            child: Text(
              _busy ? l10n.exportingLabel : l10n.exportAsLabel(_format.label),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.exportPrivacyNote,
            style: context.type.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
