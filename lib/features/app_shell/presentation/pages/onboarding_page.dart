import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/storage/hive_storage_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';

part 'onboarding_steps.dart';

/// First-run introduction: what Torcav does, the one permission it needs,
/// the plan speed it compares against, and the agreements.
///
/// Four steps where there were six. Notification permission is asked when
/// the user turns background protection on — where its reason is obvious —
/// and the network-type question moved to the per-network details sheet.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  /// Hive key recording whether the user has finished onboarding.
  /// Read by [SplashPage] to decide initial routing.
  static const String completionKey = 'onboarding_complete';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;
  static const _totalPages = 4;
  static const _locationPage = 1;

  bool _allAccepted = false;
  double? _planMbps;

  void _next() {
    if (_page < _totalPages - 1) {
      unawaited(
        _controller.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  Future<void> _finish() async {
    await getIt<HiveStorageService>().save(OnboardingPage.completionKey, true);
    final plan = _planMbps;
    if (plan != null) {
      try {
        final store = getIt<AppSettingsStore>();
        store.update(store.value.copyWith(planDownloadMbps: plan));
      } catch (_) {
        // Onboarding must never block on settings persistence.
      }
    }
    if (mounted) context.go(AppRoutes.dashboard);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final last = _page == _totalPages - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: List.generate(_totalPages, (i) {
                  final active = i == _page;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 6),
                    width: active ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? scheme.primary : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  const _IntroStep(),
                  _LocationStep(onDone: _next),
                  _PlanStep(onChanged: (mbps) => _planMbps = mbps),
                  _AgreementsStep(
                    onAllAccepted: (v) => setState(() => _allAccepted = v),
                  ),
                ],
              ),
            ),
            // The location step carries its own buttons; a second filled
            // "Continue" under "Enable location" invited skipping it.
            if (_page != _locationPage)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child:
                      last
                          ? FilledButton(
                            onPressed: _allAccepted ? _finish : null,
                            child: Text(l10n.onboardingStart),
                          )
                          : FilledButton(
                            onPressed: _next,
                            child: Text(l10n.onboardingContinue),
                          ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
