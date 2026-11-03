// Status-tab app bar pieces: the connected-network header and the
// notification bell.
//
// `part of` the dashboard page so they stay private to it — the same split
// as the connection bar and the sections.
part of 'dashboard_page.dart';

/// "Connected network" and the SSID, in the app bar. Tapping it opens the
/// connection details; when Android hides the SSID it asks for the
/// permission instead of showing a blank.
class _NetworkHeader extends StatelessWidget {
  const _NetworkHeader({
    required this.state,
    required this.onShowDetails,
    required this.onGrantLocation,
  });

  final DashboardSuccess state;
  final VoidCallback onShowDetails;
  final VoidCallback onGrantLocation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final needsPermission = state.isConnected && state.needsLocationForSsid;
    final name =
        !state.isConnected
            ? '—'
            : needsPermission
            ? l10n.statusRevealSsid
            : state.ssid;

    return Semantics(
      button: true,
      child: InkWell(
        onTap: needsPermission ? onGrantLocation : onShowDetails,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  state.isConnected
                      ? Icons.wifi_rounded
                      : Icons.wifi_off_rounded,
                  size: 20,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.statusConnectedNetwork,
                      style: context.type.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.title.copyWith(
                        color:
                            needsPermission ? scheme.primary : scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bell with the unread-alert count.
class _NotificationBell extends StatelessWidget {
  const _NotificationBell({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return BlocConsumer<NotificationBloc, NotificationState>(
      listener: (context, state) {
        if (state is NotificationError) context.showError(state.message);
      },
      builder: (context, state) {
        final unread = state is NotificationLoaded ? state.unreadCount : 0;
        return IconButton(
          tooltip: l10n.securityAlertsTooltip,
          onPressed: onTap,
          icon: Badge(
            isLabelVisible: unread > 0,
            backgroundColor: scheme.error,
            textColor: scheme.onError,
            label: Text(unread > 9 ? '9+' : '$unread'),
            child: const Icon(Icons.notifications_none_rounded),
          ),
        );
      },
    );
  }
}
