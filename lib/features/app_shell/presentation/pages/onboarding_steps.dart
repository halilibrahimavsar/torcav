part of 'onboarding_page.dart';

// ── Shared Slide Template ───────────────────────────────────────────

class _OnboardingSlide extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Color color;

  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NeonGlowBox(
            glowColor: color,
            child: Icon(icon, size: 72, color: color),
          ),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            body,
            textAlign: TextAlign.center,
            style: GoogleFonts.rajdhani(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 1: Welcome ──────────────────────────────────────────────────

class _WelcomePage extends StatelessWidget {
  const _WelcomePage();

  @override
  Widget build(BuildContext context) {
    return _OnboardingSlide(
      icon: Icons.wifi_find_rounded,
      title: context.l10n.onboardingWelcomeTitle,
      body: context.l10n.onboardingWelcomeBody,
      color: Theme.of(context).colorScheme.primary,
    );
  }
}

// ── Step 2: Permissions ──────────────────────────────────────────────

class _PermissionsPage extends StatefulWidget {
  const _PermissionsPage();

  @override
  State<_PermissionsPage> createState() => _PermissionsPageState();
}

class _PermissionsPageState extends State<_PermissionsPage> {
  bool _granted = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    unawaited(_checkPermission());
  }

  Future<void> _checkPermission() async {
    final status = await Permission.location.status;
    if (mounted) {
      setState(() => _granted = status.isGranted);
    }
  }

  Future<void> _enable() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final res = await Permission.location.request();
      if (mounted) {
        setState(() => _granted = res.isGranted);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tertiary = Theme.of(context).colorScheme.tertiary;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final onSurfaceVariant = Theme.of(context).colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NeonGlowBox(
            glowColor: tertiary,
            child: Icon(
              _granted ? Icons.check_circle_rounded : Icons.location_on_rounded,
              size: 72,
              color: tertiary,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            context.l10n.onboardingLocationTitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: onSurface,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.onboardingLocationBody,
            textAlign: TextAlign.center,
            style: GoogleFonts.rajdhani(
              fontSize: 15,
              color: onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: (_busy || _granted) ? null : _enable,
            icon: Icon(
              _granted ? Icons.check_rounded : Icons.location_searching_rounded,
              size: 18,
            ),
            label: Text(
              _granted
                  ? context.l10n.onboardingLocationGranted
                  : context.l10n.onboardingLocationEnable,
              style: GoogleFonts.orbitron(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: tertiary,
              foregroundColor: Theme.of(context).colorScheme.onTertiary,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 3: Notifications ────────────────────────────────────────────

class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage();

  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  bool _busy = false;

  Future<void> _enable() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await getIt<NotificationService>().requestAndroidNotificationPermission();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final secondary = Theme.of(context).colorScheme.secondary;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final onSurfaceVariant = Theme.of(context).colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NeonGlowBox(
            glowColor: secondary,
            child: Icon(
              Icons.notifications_active_rounded,
              size: 72,
              color: secondary,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            context.l10n.onboardingNotificationsTitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: onSurface,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.onboardingNotificationsBody,
            textAlign: TextAlign.center,
            style: GoogleFonts.rajdhani(
              fontSize: 15,
              color: onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _busy ? null : _enable,
            icon: const Icon(Icons.notifications_rounded, size: 18),
            label: Text(
              context.l10n.onboardingNotificationsEnable,
              style: GoogleFonts.orbitron(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: secondary,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.onboardingNotificationsSkip,
            style: GoogleFonts.rajdhani(
              fontSize: 12,
              color: onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 4: Tour ─────────────────────────────────────────────────────

class _TourPage extends StatelessWidget {
  const _TourPage();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.onboardingTourTitle,
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: onSurface,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 24),
          _TourItem(
            icon: Icons.grid_view_rounded,
            label: context.l10n.onboardingTourDashboardLabel,
            desc: context.l10n.onboardingTourDashboardDesc,
            color: primary,
          ),
          _TourItem(
            icon: Icons.radar_rounded,
            label: context.l10n.onboardingTourDiscoveryLabel,
            desc: context.l10n.onboardingTourDiscoveryDesc,
            color: Theme.of(context).colorScheme.secondary,
          ),
          _TourItem(
            icon: Icons.hub_rounded,
            label: context.l10n.onboardingTourOperationsLabel,
            desc: context.l10n.onboardingTourOperationsDesc,
            color: Theme.of(context).colorScheme.tertiary,
          ),
        ],
      ),
    );
  }
}

class _TourItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;
  final Color color;

  const _TourItem({
    required this.icon,
    required this.label,
    required this.desc,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.orbitron(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  desc,
                  style: GoogleFonts.rajdhani(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 5: Network Context ──────────────────────────────────────────

class _NetworkContextPage extends StatelessWidget {
  const _NetworkContextPage({required this.selected, required this.onSelected});

  final NetworkContextType selected;
  final ValueChanged<NetworkContextType> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.onboardingContextTitle,
            style: GoogleFonts.orbitron(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
              letterSpacing: 1.6,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.onboardingContextBody,
            style: GoogleFonts.rajdhani(
              fontSize: 14,
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 22),
          _ContextChoice(
            type: NetworkContextType.home,
            icon: Icons.home_rounded,
            title: context.l10n.onboardingContextHomeTitle,
            body: context.l10n.onboardingContextHomeBody,
            isSelected: selected == NetworkContextType.home,
            onTap: () => onSelected(NetworkContextType.home),
          ),
          const SizedBox(height: 12),
          _ContextChoice(
            type: NetworkContextType.public,
            icon: Icons.coffee_rounded,
            title: context.l10n.onboardingContextPublicTitle,
            body: context.l10n.onboardingContextPublicBody,
            isSelected: selected == NetworkContextType.public,
            onTap: () => onSelected(NetworkContextType.public),
          ),
          const SizedBox(height: 12),
          _ContextChoice(
            type: NetworkContextType.guest,
            icon: Icons.group_rounded,
            title: context.l10n.onboardingContextGuestTitle,
            body: context.l10n.onboardingContextGuestBody,
            isSelected: selected == NetworkContextType.guest,
            onTap: () => onSelected(NetworkContextType.guest),
          ),
          const SizedBox(height: 12),
          _ContextChoice(
            type: NetworkContextType.unknown,
            icon: Icons.help_outline_rounded,
            title: context.l10n.onboardingContextUnknownTitle,
            body: context.l10n.onboardingContextUnknownBody,
            isSelected: selected == NetworkContextType.unknown,
            onTap: () => onSelected(NetworkContextType.unknown),
          ),
        ],
      ),
    );
  }
}

class _ContextChoice extends StatelessWidget {
  const _ContextChoice({
    required this.type,
    required this.icon,
    required this.title,
    required this.body,
    required this.isSelected,
    required this.onTap,
  });

  final NetworkContextType type;
  final IconData icon;
  final String title;
  final String body;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color:
              isSelected
                  ? accent.withValues(alpha: 0.12)
                  : theme.colorScheme.surface.withValues(alpha: 0.4),
          border: Border.all(
            color:
                isSelected
                    ? accent.withValues(alpha: 0.7)
                    : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: isSelected ? accent : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.rajdhani(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: GoogleFonts.rajdhani(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 13,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle_rounded, color: accent),
          ],
        ),
      ),
    );
  }
}

// ── Step 6: Done / Agreements ────────────────────────────────────────

class _DonePage extends StatefulWidget {
  final ValueChanged<bool> onAllAccepted;
  const _DonePage({required this.onAllAccepted});

  @override
  State<_DonePage> createState() => _DonePageState();
}

class _DonePageState extends State<_DonePage> {
  bool _tos = false;
  bool _authorized = false;
  bool _age = false;

  void _update(bool tos, bool authorized, bool age) {
    setState(() {
      _tos = tos;
      _authorized = authorized;
      _age = age;
    });
    widget.onAllAccepted(tos && authorized && age);
  }

  @override
  Widget build(BuildContext context) {
    final tertiary = Theme.of(context).colorScheme.tertiary;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final onSurfaceVariant = Theme.of(context).colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NeonGlowBox(
            glowColor: tertiary,
            child: Icon(Icons.check_circle_rounded, size: 72, color: tertiary),
          ),
          const SizedBox(height: 32),
          Text(
            context.l10n.onboardingDoneTitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: onSurface,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.onboardingDoneBody,
            textAlign: TextAlign.center,
            style: GoogleFonts.rajdhani(
              fontSize: 14,
              color: onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _AgreementCheckbox(
            value: _tos,
            onChanged: (v) => _update(v, _authorized, _age),
            content: Text.rich(
              TextSpan(
                style: GoogleFonts.rajdhani(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurface,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: context.l10n.onboardingAcceptPrefix),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: GestureDetector(
                      onTap: () => context.push(AppRoutes.termsOfService),
                      child: Text(
                        context.l10n.onboardingTosLink,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  TextSpan(text: context.l10n.onboardingAcceptAnd),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: GestureDetector(
                      onTap: () => context.push(AppRoutes.privacyPolicy),
                      child: Text(
                        context.l10n.onboardingPrivacyLink,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          _AgreementCheckbox(
            value: _authorized,
            onChanged: (v) => _update(_tos, v, _age),
            content: Text(
              context.l10n.onboardingConfirmPermission,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _AgreementCheckbox(
            value: _age,
            onChanged: (v) => _update(_tos, _authorized, v),
            content: Text(
              context.l10n.onboardingConfirmAge,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!_tos || !_authorized || !_age)
            Text(
              context.l10n.onboardingAcceptAllHint,
              style: GoogleFonts.rajdhani(
                fontSize: 12,
                color: Theme.of(
                  context,
                ).colorScheme.error.withValues(alpha: 0.8),
                letterSpacing: 0.5,
              ),
            ),
        ],
      ),
    );
  }
}

class _AgreementCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget content;

  const _AgreementCheckbox({
    required this.value,
    required this.onChanged,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: value,
                onChanged: (v) => onChanged(v ?? false),
                activeColor: Theme.of(context).colorScheme.tertiary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }
}
