import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../domain/entities/home_health_report.dart';
import '../bloc/home_health_cubit.dart';
import 'home_health_labels.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// One page that rolls Wi-Fi, security, internet and LAN exposure into four
/// scores plus the single thing worth doing about the worst one.
///
/// Composed from what the other tools already measured — it runs no probes of
/// its own, so it is safe to show whenever a scan exists.
class HomeHealthCard extends StatelessWidget {
  const HomeHealthCard({super.key, required this.onShare});

  /// Hands the rendered report text to the caller's share sheet.
  final void Function(String text) onShare;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeHealthCubit>()..load(),
      child: _Body(onShare: onShare),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.onShare});

  final void Function(String text) onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<HomeHealthCubit, HomeHealthState>(
      builder: (context, state) {
        final report = state.report;
        final heading = Semantics(
          header: true,
          child: Text(
            l10n.healthReportTitle,
            style: context.type.hero.copyWith(color: scheme.onSurface),
          ),
        );
        final quiet = context.type.body.copyWith(
          color: scheme.onSurfaceVariant,
        );
        if (report == null) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              heading,
              const SizedBox(height: 4),
              if (state.loading)
                const LinearProgressIndicator()
              else
                Text(l10n.healthReportEmpty, style: quiet),
            ],
          );
        }
        final overall = report.overallScore;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            heading,
            const SizedBox(height: 4),
            Text(
              '${_overallText(l10n, report)}. '
              '${HomeHealthLabels.headline(l10n, report)}',
              style: quiet.copyWith(
                color:
                    overall != null && overall < 60
                        ? scheme.error
                        : scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            for (final (dial, score) in [
              (HealthDial.wifi, report.wifiScore),
              (HealthDial.security, report.securityScore),
              (HealthDial.internet, report.internetScore),
              (HealthDial.lanExposure, report.lanScore),
            ])
              PlainRow(
                title: HomeHealthLabels.dial(l10n, dial),
                value: score == null ? l10n.healthDialNotMeasured : '$score',
              ),
            for (final action in report.topActions)
              if (HomeHealthLabels.action(l10n, action) case final text?)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(text, style: context.type.body),
                ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => onShare(_asText(l10n, report)),
              child: Text(l10n.healthReportShare),
            ),
          ],
        );
      },
    );
  }

  /// Plain text, matching `IspEvidenceComposer`'s reasoning: every support
  /// channel accepts it and the user can read exactly what leaves the device.
  String _asText(AppLocalizations l10n, HomeHealthReport r) {
    final buffer =
        StringBuffer()
          ..writeln(l10n.healthReportTitle)
          ..writeln(_overallText(l10n, r))
          ..writeln()
          ..writeln(HomeHealthLabels.headline(l10n, r))
          ..writeln()
          ..writeln(_dialLine(l10n, HealthDial.wifi, r.wifiScore))
          ..writeln(_dialLine(l10n, HealthDial.security, r.securityScore))
          ..writeln(_dialLine(l10n, HealthDial.internet, r.internetScore))
          ..writeln(_dialLine(l10n, HealthDial.lanExposure, r.lanScore))
          ..writeln();
    for (final action in r.topActions) {
      final text = HomeHealthLabels.action(l10n, action);
      if (text != null) buffer.writeln('- $text');
    }
    return buffer.toString();
  }

  static String _overallText(AppLocalizations l10n, HomeHealthReport r) =>
      r.overallScore == null
          ? l10n.healthOverallIncomplete(r.measuredCount)
          : '${r.overallScore} / 100';

  static String _dialLine(AppLocalizations l10n, HealthDial dial, int? score) =>
      '${HomeHealthLabels.dial(l10n, dial)}: '
      '${score ?? l10n.healthDialNotMeasured}';
}
