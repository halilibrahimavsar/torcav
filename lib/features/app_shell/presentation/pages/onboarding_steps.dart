part of 'onboarding_page.dart';

// ── Shared step layout ──────────────────────────────────────────────

/// Icon tile, headline, body, then whatever the step adds below.
class _StepScaffold extends StatelessWidget {
  const _StepScaffold({
    required this.icon,
    required this.title,
    required this.body,
    this.children = const [],
  });

  final IconData icon;
  final String title;
  final String body;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(icon, size: 40, color: scheme.primary),
          ),
        ),
        const SizedBox(height: 28),
        Text(title, style: context.type.hero.copyWith(color: scheme.onSurface)),
        const SizedBox(height: 10),
        Text(
          body,
          style: context.type.body.copyWith(
            fontSize: 17,
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        ...children,
      ],
    );
  }
}

class _Promise extends StatelessWidget {
  const _Promise(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.semantic.fillOf(SemanticTone.good),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.check_rounded,
              size: 18,
              color: context.semantic.good,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                text,
                style: context.type.body.copyWith(
                  fontSize: 16,
                  color: scheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 1: what it does ────────────────────────────────────────────

class _IntroStep extends StatelessWidget {
  const _IntroStep();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _StepScaffold(
      icon: Icons.wifi_rounded,
      title: l10n.onboardingIntroTitle,
      body: l10n.onboardingIntroBody,
      children: [
        _Promise(l10n.onboardingPromisePlain),
        _Promise(l10n.onboardingPromiseSteps),
        _Promise(l10n.onboardingPromisePrivate),
      ],
    );
  }
}

// ── Step 2: the one permission ──────────────────────────────────────

class _LocationStep extends StatefulWidget {
  const _LocationStep({required this.onDone});

  /// Moves on once the user answered, whichever way.
  final VoidCallback onDone;

  @override
  State<_LocationStep> createState() => _LocationStepState();
}

class _LocationStepState extends State<_LocationStep> {
  bool _granted = false;
  bool _busy = false;

  /// Android no longer shows the permission dialog; only its settings can
  /// grant it now.
  bool _blocked = false;

  /// Re-reads the permission when the user comes back from those settings.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(_check()));
    unawaited(_check());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    final status = await Permission.location.status;
    if (mounted) setState(() => _granted = status.isGranted);
  }

  Future<void> _request() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final result = await Permission.location.request();
      if (!mounted) return;
      setState(() {
        _granted = result.isGranted;
        _blocked = result.isPermanentlyDenied;
      });
      if (result.isGranted) widget.onDone();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return _StepScaffold(
      icon: _granted ? Icons.check_rounded : Icons.location_on_outlined,
      title: l10n.onboardingLocationWhyTitle,
      body: l10n.onboardingLocationWhyBody,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.shield_outlined, color: context.semantic.good),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.onboardingLocationPromise,
                  style: context.type.body.copyWith(color: scheme.onSurface),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // This step owns its buttons (the page hides its own Continue here):
        // one primary action, so "Continue" can't be mistaken for "allow".
        if (_granted) ...[
          Row(
            children: [
              Icon(Icons.check_circle_rounded, color: context.semantic.good),
              const SizedBox(width: 8),
              Text(
                l10n.onboardingLocationGranted,
                style: context.type.section.copyWith(
                  color: context.semantic.good,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: widget.onDone,
            child: Text(l10n.onboardingContinue),
          ),
        ] else ...[
          if (_blocked) ...[
            Text(
              l10n.onboardingLocationBlocked,
              style: context.type.body.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: 12),
          ],
          FilledButton(
            key: const ValueKey('onboarding-enable-location'),
            onPressed: _busy ? null : (_blocked ? openAppSettings : _request),
            child: Text(
              _blocked ? l10n.openSettingsLabel : l10n.onboardingLocationEnable,
            ),
          ),
          TextButton(onPressed: widget.onDone, child: Text(l10n.notNowLabel)),
        ],
      ],
    );
  }
}

// ── Step 3: plan speed (optional) ───────────────────────────────────

class _PlanStep extends StatefulWidget {
  const _PlanStep({required this.onChanged});

  /// The parsed speed, or null while empty/invalid ("I don't know").
  final ValueChanged<double?> onChanged;

  @override
  State<_PlanStep> createState() => _PlanStepState();
}

class _PlanStepState extends State<_PlanStep> {
  static const _presets = [25, 50, 100, 200, 1000];
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _report() {
    final value = double.tryParse(_controller.text.replaceAll(',', '.'));
    widget.onChanged(
      (value == null || value <= 0 || value > 10000) ? null : value,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return _StepScaffold(
      icon: Icons.speed_rounded,
      title: l10n.onboardingPlanTitle,
      body: l10n.onboardingPlanBody,
      children: [
        TextField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: context.type.title.copyWith(fontSize: 20),
          decoration: InputDecoration(
            labelText: l10n.onboardingPlanField,
            suffixText: 'Mbps',
          ),
          onChanged: (_) => _report(),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final mbps in _presets)
              ChoiceChip(
                label: Text('$mbps'),
                selected: _controller.text == '$mbps',
                onSelected: (_) {
                  _controller.text = '$mbps';
                  _report();
                },
              ),
          ],
        ),
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: () {
              _controller.clear();
              _report();
              FocusScope.of(context).unfocus();
            },
            child: Text(
              l10n.onboardingPlanSkip,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Step 4: agreements ──────────────────────────────────────────────

class _AgreementsStep extends StatefulWidget {
  const _AgreementsStep({required this.onAllAccepted});

  final ValueChanged<bool> onAllAccepted;

  @override
  State<_AgreementsStep> createState() => _AgreementsStepState();
}

class _AgreementsStepState extends State<_AgreementsStep> {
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
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final linkStyle = TextStyle(
      color: scheme.primary,
      decoration: TextDecoration.underline,
      fontWeight: FontWeight.w600,
    );

    return _StepScaffold(
      icon: Icons.verified_user_outlined,
      title: l10n.onboardingAgreeTitle,
      body: l10n.onboardingDoneBody,
      children: [
        _AgreementCheckbox(
          value: _tos,
          onChanged: (v) => _update(v, _authorized, _age),
          content: Text.rich(
            TextSpan(
              style: context.type.body.copyWith(color: scheme.onSurface),
              children: [
                TextSpan(text: l10n.onboardingAcceptPrefix),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: () => context.push(AppRoutes.termsOfService),
                    child: Text(l10n.onboardingTosLink, style: linkStyle),
                  ),
                ),
                TextSpan(text: l10n.onboardingAcceptAnd),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: () => context.push(AppRoutes.privacyPolicy),
                    child: Text(l10n.onboardingPrivacyLink, style: linkStyle),
                  ),
                ),
              ],
            ),
          ),
        ),
        _AgreementCheckbox(
          value: _authorized,
          onChanged: (v) => _update(_tos, v, _age),
          content: Text(
            l10n.onboardingConfirmPermission,
            style: context.type.body.copyWith(color: scheme.onSurface),
          ),
        ),
        _AgreementCheckbox(
          value: _age,
          onChanged: (v) => _update(_tos, _authorized, v),
          content: Text(
            l10n.onboardingConfirmAge,
            style: context.type.body.copyWith(color: scheme.onSurface),
          ),
        ),
        if (!_tos || !_authorized || !_age)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.onboardingAcceptAllHint,
              style: context.type.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class _AgreementCheckbox extends StatelessWidget {
  const _AgreementCheckbox({
    required this.value,
    required this.onChanged,
    required this.content,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget content;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(value: value, onChanged: (v) => onChanged(v ?? false)),
            const SizedBox(width: 4),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: content,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
