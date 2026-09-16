import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import 'export_action_card.dart';

/// 2-column grid offering export formats (JSON, HTML, PDF, CSV, Print).
class ReportExportGrid extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onExportJson;
  final VoidCallback onExportHtml;
  final VoidCallback onExportPdf;
  final VoidCallback onExportCsv;
  final VoidCallback onPrintPdf;

  const ReportExportGrid({
    super.key,
    required this.isLoading,
    required this.onExportJson,
    required this.onExportHtml,
    required this.onExportPdf,
    required this.onExportCsv,
    required this.onPrintPdf,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        ExportActionCard(
          icon: Icons.data_object_rounded,
          label: l10n.exportJson,
          color: theme.colorScheme.primary,
          isLoading: isLoading,
          onTap: onExportJson,
          delay: const Duration(milliseconds: 400),
        ),
        ExportActionCard(
          icon: Icons.html_rounded,
          label: l10n.exportHtml,
          color: theme.colorScheme.secondary,
          isLoading: isLoading,
          onTap: onExportHtml,
          delay: const Duration(milliseconds: 450),
        ),
        ExportActionCard(
          icon: Icons.picture_as_pdf_rounded,
          label: l10n.exportPdf,
          color: theme.colorScheme.error,
          isLoading: isLoading,
          onTap: onExportPdf,
          delay: const Duration(milliseconds: 500),
        ),
        ExportActionCard(
          icon: Icons.table_chart_rounded,
          label: l10n.exportCsvLabel,
          color: theme.colorScheme.tertiary,
          isLoading: isLoading,
          onTap: onExportCsv,
          delay: const Duration(milliseconds: 550),
        ),
        ExportActionCard(
          icon: Icons.print_rounded,
          label: l10n.printPdf,
          color: theme.colorScheme.onSurfaceVariant,
          isLoading: isLoading,
          onTap: onPrintPdf,
          delay: const Duration(milliseconds: 600),
        ),
      ],
    );
  }
}
