import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/core/theme/app_typography.dart';

import '../../../../core/errors/failure_labels.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';
import '../../../security/domain/entities/security_event.dart';
import '../../../security/presentation/bloc/notification/notification_bloc.dart';

/// Security alerts, newest first. As tall as what it has to say.
class NotificationSheet extends StatelessWidget {
  const NotificationSheet({super.key});

  static Future<void> show(BuildContext context) {
    final bloc = context.read<NotificationBloc>();
    return showPlainSheet<void>(
      context,
      title: context.l10n.securityAlertsTitle,
      children:
          (_) => [
            BlocProvider.value(value: bloc, child: const NotificationSheet()),
          ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final quiet = context.type.body.copyWith(color: scheme.onSurfaceVariant);

    return BlocBuilder<NotificationBloc, NotificationState>(
      builder: (context, state) {
        if (state is NotificationLoading) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state is NotificationError) {
          // The message is an exception string; show the generic sentence
          // and leave the detail for the logs.
          return Text(FailureLabels.forKey(l10n, null), style: quiet);
        }
        if (state is! NotificationLoaded) return const SizedBox.shrink();
        if (state.notifications.isEmpty) {
          return Text(l10n.allSystemsClear, style: quiet);
        }
        final bloc = context.read<NotificationBloc>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final event in state.notifications)
              if (event.id == null)
                NotificationTile(event: event)
              else
                Dismissible(
                  key: Key('notif_${event.id}'),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => bloc.add(DismissNotification(event.id!)),
                  background: Container(
                    alignment: Alignment.centerRight,
                    color: scheme.surfaceContainer,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete_outline_rounded),
                  ),
                  child: NotificationTile(event: event),
                ),
            const SizedBox(height: 12),
            Text(
              l10n.eventsRetentionInfo(
                getIt<AppSettingsStore>().value.securityEventRetentionDays,
              ),
              style: context.type.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                if (state.unreadCount > 0)
                  TextButton(
                    onPressed: () => bloc.add(MarkAllNotificationsAsRead()),
                    child: Text(l10n.markAllRead),
                  ),
                TextButton(
                  onPressed: () => bloc.add(ClearAllNotifications()),
                  child: Text(l10n.clearAll),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// One alert: what happened, on which network, and when. An unread one is
/// marked with a dot and read with a tap.
class NotificationTile extends StatelessWidget {
  final SecurityEvent event;

  const NotificationTile({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final unread = !event.isRead;
    final quiet = context.type.bodySmall.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return Semantics(
      hint: unread ? l10n.markAsRead : null,
      child: InkWell(
        onTap:
            unread && event.id != null
                ? () => context.read<NotificationBloc>().add(
                  MarkNotificationAsRead(event.id!),
                )
                : null,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_icon(event.type), size: 24, color: scheme.onSurface),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getTypeLabel(context, event.type),
                      style: context.type.section.copyWith(
                        color: scheme.onSurface,
                        fontWeight: unread ? FontWeight.w800 : null,
                      ),
                    ),
                    Text(
                      '${event.ssid} · '
                      '${RelativeTime.format(l10n, event.timestamp)}',
                      style: quiet,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.translateSecurityEvidence(event.evidence),
                      style: context.type.bodySmall.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    if (_isHeuristicEvent(event.type)) ...[
                      const SizedBox(height: 4),
                      Text(
                        l10n.heuristicDetectionNote,
                        style: context.type.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (unread) ...[
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.error,
                      shape: BoxShape.circle,
                    ),
                    child: const SizedBox.square(dimension: 10),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  bool _isHeuristicEvent(SecurityEventType type) {
    return type == SecurityEventType.deauthBurstDetected ||
        type == SecurityEventType.deauthAttackSuspected ||
        type == SecurityEventType.arpSpoofingDetected ||
        type == SecurityEventType.evilTwinDetected ||
        type == SecurityEventType.rogueApSuspected;
  }

  static IconData _icon(SecurityEventType type) => switch (type) {
    SecurityEventType.rogueApSuspected => Icons.wifi_off_rounded,
    SecurityEventType.evilTwinDetected => Icons.copy_rounded,
    SecurityEventType.deauthAttackSuspected => Icons.radar_rounded,
    SecurityEventType.encryptionDowngraded => Icons.lock_open_rounded,
    SecurityEventType.deauthBurstDetected => Icons.warning_amber_rounded,
    SecurityEventType.captivePortalDetected => Icons.web_rounded,
    SecurityEventType.unsupportedOperation => Icons.error_outline_rounded,
    SecurityEventType.arpSpoofingDetected => Icons.security_rounded,
    SecurityEventType.dnsHijackingDetected => Icons.travel_explore_rounded,
  };

  String _getTypeLabel(BuildContext context, SecurityEventType type) {
    switch (type) {
      case SecurityEventType.rogueApSuspected:
        return context.l10n.eventTypeRogueAp;
      case SecurityEventType.evilTwinDetected:
        return context.l10n.eventTypeEvilTwin;
      case SecurityEventType.deauthAttackSuspected:
        return context.l10n.eventTypeDeauthAttack;
      case SecurityEventType.encryptionDowngraded:
        return context.l10n.eventTypeEncryptionWeakened;
      case SecurityEventType.deauthBurstDetected:
        return context.l10n.eventTypeDeauthBurst;
      case SecurityEventType.captivePortalDetected:
        return context.l10n.eventTypeCaptivePortal;
      case SecurityEventType.unsupportedOperation:
        return context.l10n.eventTypeUnsupported;
      case SecurityEventType.arpSpoofingDetected:
        return context.l10n.eventTypeArpSpoofing;
      case SecurityEventType.dnsHijackingDetected:
        return context.l10n.eventTypeDnsHijacking;
    }
  }
}
