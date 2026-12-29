import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../domain/services/pdf_lock_service.dart';

/// Folded row that allows protecting exported PDF reports with AES encryption
/// and unlocking previously encrypted `.torcav-pdf` files.
class PdfPasswordField extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const PdfPasswordField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<PdfPasswordField> createState() => _PdfPasswordFieldState();
}

class _PdfPasswordFieldState extends State<PdfPasswordField> {
  bool _obscure = true;

  Future<void> _openLockedReport() async {
    final l10n = context.l10n;
    try {
      final picked = await FilePicker.platform.pickFiles(withData: true);
      if (picked == null || picked.files.isEmpty) return;

      final file = picked.files.single;
      final bytes =
          file.bytes ??
          (file.path != null ? await File(file.path!).readAsBytes() : null);
      if (bytes == null) {
        if (mounted) context.showWarning(l10n.unlockFailed);
        return;
      }

      if (!mounted) return;
      final password = await _askUnlockPassword();
      if (password == null || password.isEmpty) return;

      final plain = const PdfLockService().unlock(
        locked: bytes,
        password: password,
      );
      if (plain == null) {
        if (mounted) context.showWarning(l10n.unlockFailed);
        return;
      }

      final dir = await getTemporaryDirectory();
      final baseName =
          file.name.endsWith('.torcav-pdf')
              ? file.name.substring(0, file.name.length - '.torcav-pdf'.length)
              : file.name;
      final out = File('${dir.path}/$baseName.pdf');
      await out.writeAsBytes(plain);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(out.path)],
          subject: l10n.savePdfReportDialog,
        ),
      );
      if (mounted) context.showInfo(l10n.unlockedToast(out.path));
    } catch (e) {
      if (mounted) context.showWarning('${l10n.errorLabel}: $e');
    }
  }

  Future<String?> _askUnlockPassword() {
    final controller = TextEditingController();
    var obscure = true;
    return showDialog<String>(
      context: context,
      builder:
          (ctx) => StatefulBuilder(
            builder: (ctx, setLocal) {
              final l10n = ctx.l10n;
              return AlertDialog(
                title: Text(l10n.openLockedReport),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.unlockDialogBody),
                    const SizedBox(height: 12),
                    TextField(
                      controller: controller,
                      obscureText: obscure,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: l10n.unlockPasswordHint,
                        isDense: true,
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          tooltip:
                              obscure
                                  ? l10n.showPasswordTooltip
                                  : l10n.hidePasswordTooltip,
                          icon: Icon(
                            obscure
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                          ),
                          onPressed: () => setLocal(() => obscure = !obscure),
                        ),
                      ),
                      onSubmitted: (value) => Navigator.of(ctx).pop(value),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: Text(l10n.cancelLabel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(controller.text),
                    child: Text(l10n.openLabel),
                  ),
                ],
              );
            },
          ),
    ).whenComplete(controller.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return PlainFold(
      title: widget.value.isEmpty ? l10n.protectPdfTitle : l10n.pdfLockedLabel,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.pdfLockedHint,
              style: context.type.bodySmall.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: l10n.pdfPasswordHint,
                isDense: true,
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  tooltip:
                      _obscure
                          ? l10n.showPasswordTooltip
                          : l10n.hidePasswordTooltip,
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              onChanged: widget.onChanged,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.pdfPasswordWarning,
              style: context.type.caption.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _openLockedReport,
              icon: const Icon(Icons.lock_open_rounded, size: 18),
              label: Text(l10n.openLockedReport),
            ),
          ],
        ),
      ),
    );
  }
}
