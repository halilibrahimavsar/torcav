import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../domain/wifi_qr_payload.dart';
import '../widgets/qr_code_view.dart';

/// Lets guests join the home Wi-Fi by scanning a QR code instead of typing
/// the password.
///
/// Android does not let apps read saved Wi-Fi passwords, so the user types
/// it once here. It stays in this screen's memory only: never stored, never
/// sent anywhere, and it leaves the device only if the user shares the image.
class WifiSharePage extends StatefulWidget {
  final NetworkInfo? networkInfo;

  const WifiSharePage({super.key, this.networkInfo});

  @override
  State<WifiSharePage> createState() => _WifiSharePageState();
}

class _WifiSharePageState extends State<WifiSharePage> {
  final _ssid = TextEditingController();
  final _password = TextEditingController();
  final _qrKey = GlobalKey();
  var _security = WifiQrSecurity.wpa;
  var _hidden = false;
  var _obscure = true;

  @override
  void initState() {
    super.initState();
    _ssid.addListener(_rebuild);
    _password.addListener(_rebuild);
    _prefillSsid();
  }

  void _rebuild() => setState(() {});

  Future<void> _prefillSsid() async {
    try {
      final info = widget.networkInfo ?? getIt<NetworkInfo>();
      final raw = await info.getWifiName();
      final ssid = raw?.replaceAll('"', '').trim() ?? '';
      if (!mounted || ssid.isEmpty || ssid == '<unknown ssid>') return;
      if (_ssid.text.isEmpty) _ssid.text = ssid;
    } catch (_) {
      // No permission / not on Wi-Fi: the user types the name.
    }
  }

  /// The copy the share sheet made. Left until the page closes: the app that
  /// received it may still be reading it when the sheet returns.
  Future<void> _deleteSharedCopy() async {
    try {
      final dir = await getTemporaryDirectory();
      final copy = File('${dir.path}/share_plus/wifi_qr.png');
      if (await copy.exists()) await copy.delete();
    } catch (_) {}
  }

  @override
  void dispose() {
    unawaited(_deleteSharedCopy());
    _ssid.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _problemText(WifiQrProblem? problem) => switch (problem) {
    null => null,
    WifiQrProblem.missingSsid => context.l10n.wifiShareMissingSsid,
    WifiQrProblem.passwordTooShort => context.l10n.wifiSharePasswordShort,
    WifiQrProblem.passwordTooLong => context.l10n.wifiSharePasswordLong,
  };

  Future<void> _share(String ssid) async {
    final message = context.l10n.wifiShareMessage(ssid);
    try {
      final boundary =
          _qrKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/wifi_qr.png');
      await file.writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
      try {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(file.path, mimeType: 'image/png')],
            text: message,
          ),
        );
      } finally {
        // The image carries the password; the share sheet has its own copy.
        await file.delete();
      }
    } catch (e) {
      if (mounted) context.showError('${context.l10n.errorLabel}: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final ssid = _ssid.text.trim();
    final password = _password.text;
    final problem = WifiQrPayload.validate(
      ssid: ssid,
      password: password,
      security: _security,
    );
    final payload =
        problem == null
            ? WifiQrPayload.build(
              ssid: ssid,
              password: password,
              security: _security,
              hidden: _hidden,
            )
            : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wifiShareTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.wifiShareIntro,
            style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          NeonCard(
            child: Column(
              children: [
                TextField(
                  controller: _ssid,
                  decoration: InputDecoration(
                    labelText: l10n.wifiShareSsidLabel,
                    prefixIcon: const Icon(Icons.wifi_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<WifiQrSecurity>(
                  initialValue: _security,
                  decoration: InputDecoration(
                    labelText: l10n.wifiShareSecurityLabel,
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: WifiQrSecurity.wpa,
                      child: Text(l10n.wifiShareSecurityWpa),
                    ),
                    DropdownMenuItem(
                      value: WifiQrSecurity.wep,
                      child: Text(l10n.wifiShareSecurityWep),
                    ),
                    DropdownMenuItem(
                      value: WifiQrSecurity.open,
                      child: Text(l10n.wifiShareSecurityOpen),
                    ),
                  ],
                  onChanged: (v) => setState(() => _security = v!),
                ),
                if (_security != WifiQrSecurity.open) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _password,
                    obscureText: _obscure,
                    autocorrect: false,
                    enableSuggestions: false,
                    decoration: InputDecoration(
                      labelText: l10n.wifiSharePasswordLabel,
                      prefixIcon: const Icon(Icons.key_rounded),
                      suffixIcon: IconButton(
                        tooltip: l10n.wifiShareTogglePassword,
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                ],
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.wifiShareHiddenLabel),
                  value: _hidden,
                  onChanged: (v) => setState(() => _hidden = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child:
                payload == null
                    ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Text(
                        _problemText(problem)!,
                        textAlign: TextAlign.center,
                        style: context.type.body.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    )
                    : RepaintBoundary(
                      key: _qrKey,
                      child: QrCodeView(data: payload),
                    ),
          ),
          if (payload != null) ...[
            const SizedBox(height: 12),
            Text(
              l10n.wifiShareScanHint,
              textAlign: TextAlign.center,
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => _share(ssid),
              icon: const Icon(Icons.share_rounded),
              label: Text(l10n.wifiShareButton),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.privacy_tip_outlined,
                size: 16,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.wifiSharePrivacyNote,
                  style: context.type.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
