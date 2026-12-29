import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../domain/entities/dns_test_result.dart';
import '../bloc/security_bloc.dart';

/// Who answers this phone's DNS questions, whether the answers can be
/// trusted, and which resolver is quickest from here.
class DnsSecurityCard extends StatelessWidget {
  final SecurityState state;

  const DnsSecurityCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final loaded = state is SecurityLoaded ? state as SecurityLoaded : null;
    final result = loaded?.dnsResult;
    final running = loaded?.isDnsLoading ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Verdict(result: result, running: running),
        const SizedBox(height: 16),
        FilledButton(
          key: const ValueKey('dns-test-run'),
          onPressed:
              running
                  ? null
                  : () => context.read<SecurityBloc>().add(
                    const SecurityDnsTestRequested(),
                  ),
          child: Text(
            running
                ? l10n.dnsTesting
                : result == null
                ? l10n.dnsTestNow
                : l10n.dnsTestAgain,
          ),
        ),
        if (result != null) ...[
          const SizedBox(height: 16),
          _InfoRow(
            title: l10n.dnsCurrentDns,
            value: _orUnknown(l10n, result.currentDns),
            infoTitle: l10n.dnsInfoHijackingTitle,
            infoBody: l10n.dnsInfoHijackingDesc,
          ),
          _InfoRow(
            title: l10n.dnsIspProvider,
            value: switch (result.ispName) {
              '' => l10n.dnsUndetermined,
              'other' => l10n.dnsOwnerNetwork,
              final name => l10n.dnsOwnerPublic(name),
            },
            infoTitle: l10n.dnsInfoResolverTitle,
            infoBody: l10n.dnsInfoResolverDesc,
          ),
          _InfoRow(
            title: l10n.dnsProtocol,
            value: switch (result.encryptedProtocol) {
              DnsTestResult.protocolPrivateDns => l10n.dnsProtocolPrivate,
              DnsTestResult.protocolUnencrypted => l10n.dnsProtocolPlain,
              _ => l10n.dnsUndetermined,
            },
            infoTitle: l10n.dnsInfoEncryptedTitle,
            infoBody: l10n.dnsInfoEncryptedDesc,
          ),
          _InfoRow(
            title: l10n.dnsSsec,
            value: switch (result.dnssecSupported) {
              true => l10n.dnssecValidating,
              false => l10n.dnssecNotValidating,
              null => l10n.dnsUndetermined,
            },
            infoTitle: l10n.dnsInfoDnssecTitle,
            infoBody: l10n.dnsInfoDnssecDesc,
          ),
          _InfoRow(
            title: l10n.dnsDohLabel,
            value: result.dohReachable ? l10n.dnsReachable : l10n.dnsBlocked,
            infoTitle: l10n.dnsInfoDohTitle,
            infoBody: l10n.dnsInfoDohDesc,
          ),
          _InfoRow(
            title: l10n.dnsDotLabel,
            value: result.dotReachable ? l10n.dnsReachable : l10n.dnsBlocked,
            infoTitle: l10n.dnsInfoDotTitle,
            infoBody: l10n.dnsInfoDotDesc,
          ),
          if (!result.dohReachable && !result.dotReachable)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                l10n.dnsEncryptedBlocked,
                style: context.type.bodySmall.copyWith(color: scheme.error),
              ),
            ),
          if (result.resolverDriftDetected)
            _InfoRow(
              title: l10n.dnsInfoResolverDriftTitle,
              value: l10n.dnsStatusInconsistent,
              infoTitle: l10n.dnsInfoResolverDriftTitle,
              infoBody: l10n.dnsInfoResolverDriftDesc,
            ),
          if (result.benchmarks.isNotEmpty) ...[
            const SizedBox(height: 28),
            _Benchmarks(results: result.benchmarks),
          ],
        ],
      ],
    );
  }

  static String _orUnknown(AppLocalizations l10n, String value) =>
      value.isEmpty ? l10n.dnsUndetermined : value;
}

class _Verdict extends StatelessWidget {
  const _Verdict({required this.result, required this.running});

  final DnsTestResult? result;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final r = result;
    final (title, color) =
        r == null
            ? (l10n.dnsReadyStatus, scheme.onSurface)
            : r.isHijacked
            ? (l10n.dnsHijacked, scheme.error)
            : r.status == DnsSecurityStatus.warning
            ? (l10n.dnsWarning, scheme.onSurface)
            : (l10n.dnsSecure, scheme.onSurface);
    final at = r?.testedAt;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: context.type.hero.copyWith(color: color)),
        const SizedBox(height: 4),
        Text(
          at == null
              ? l10n.dnsIdleDescription
              : l10n.dnsLastCheck(_two(at.hour), _two(at.minute)),
          style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
        ),
        if (running) ...[
          const SizedBox(height: 14),
          const LinearProgressIndicator(),
        ],
      ],
    );
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.title,
    required this.value,
    required this.infoTitle,
    required this.infoBody,
  });

  final String title;
  final String value;
  final String infoTitle;
  final String infoBody;

  @override
  Widget build(BuildContext context) => PlainRow(
    title: title,
    value: value,
    trailing: InfoIconButton(
      title: infoTitle,
      body: infoBody,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  );
}

/// Every resolver that was timed, quickest first; a shorter bar is a
/// shorter wait.
class _Benchmarks extends StatelessWidget {
  const _Benchmarks({required this.results});

  final List<DnsBenchmarkResult> results;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final sorted = [...results]
      ..sort((a, b) => a.latencyMs.compareTo(b.latencyMs));
    final slowest = sorted.last.latencyMs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.dnsPerformanceBenchmark,
            style: context.type.title.copyWith(color: scheme.onSurface),
          ),
        ),
        for (final (i, r) in sorted.indexed)
          PlainRow(
            title: r.name,
            value: l10n.dnsResultLatency(r.latencyMs),
            subtitle:
                i == 0 ? '${r.primaryIp} · ${l10n.dnsFastest}' : r.primaryIp,
            below: ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: slowest <= 0 ? 0 : r.latencyMs / slowest,
                  minHeight: 6,
                  color: scheme.onSurface,
                  backgroundColor: scheme.surfaceContainer,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
