import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../settings/app_settings.dart';
import '../theme/app_theme.dart';
import '../utils/help_links.dart';

/// First-start introduction: insert the card, choose the slot, and what
/// "Access Denied" means. Shown once; Settings → About can open it again.
class OnboardingPage extends StatefulWidget {
  /// Called after the last page or Skip. Defaults to popping the route.
  final VoidCallback? onFinished;

  const OnboardingPage({super.key, this.onFinished});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  static const _pageCount = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await AppSettings().setOnboardingSeen(true);
    if (!mounted) return;
    if (widget.onFinished != null) {
      widget.onFinished!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _next() {
    if (_page >= _pageCount - 1) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isLast = _page == _pageCount - 1;

    final pages = [
      _OnboardingStep(
        icon: Icons.sim_card_rounded,
        accent: NeximColors.cyan,
        step: 1,
        title: l10n.onboardingWelcomeTitle,
        body: l10n.onboardingWelcomeBody(AppConfig.appName),
      ),
      _OnboardingStep(
        icon: Icons.swap_horiz_rounded,
        accent: NeximColors.azure,
        step: 2,
        title: l10n.onboardingSlotTitle,
        body: l10n.onboardingSlotBody,
      ),
      _OnboardingStep(
        icon: Icons.lock_person_outlined,
        accent: NeximColors.violet,
        step: 3,
        title: l10n.onboardingAccessTitle,
        body: l10n.onboardingAccessBody,
        extra: TextButton.icon(
          onPressed: () => HelpLinks.open(HelpLinks.accessDenied),
          icon: const Icon(Icons.help_outline_rounded, size: 18),
          label: Text(l10n.helpCenter),
        ),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isLast ? 0 : 1,
                  child: TextButton(
                    key: const Key('onboardingSkip'),
                    onPressed: isLast ? null : _finish,
                    child: Text(l10n.onboardingSkip),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Row(
                children: [
                  Semantics(
                    label: '${_page + 1} / $_pageCount',
                    child: Row(
                      children: List.generate(_pageCount, (i) {
                        final active = i == _page;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          margin: const EdgeInsetsDirectional.only(end: 6),
                          width: active ? 22 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: active
                                ? NeximGradients.signalHorizontal
                                : null,
                            color: active
                                ? null
                                : theme.colorScheme.onSurface.withValues(
                                    alpha: 0.2,
                                  ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    key: const Key('onboardingNext'),
                    clipBehavior: Clip.antiAlias,
                    onPressed: _next,
                    iconAlignment: IconAlignment.end,
                    icon: Icon(
                      isLast
                          ? Icons.check_rounded
                          : Icons.arrow_forward_rounded,
                      size: 18,
                    ),
                    label: Text(
                      isLast ? l10n.onboardingStart : l10n.onboardingNext,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingStep extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final int step;
  final String title;
  final String body;
  final Widget? extra;

  const _OnboardingStep({
    required this.icon,
    required this.accent,
    required this.step,
    required this.title,
    required this.body,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: _Emblem(icon: icon, accent: accent)),
                  const SizedBox(height: 40),
                  Text(
                    step.toString().padLeft(2, '0'),
                    style: AppTheme.mono(theme.textTheme.labelLarge).copyWith(
                      letterSpacing: 2,
                      color: isDark ? accent : Color.lerp(accent, Colors.black, 0.35),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    body,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.5,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (extra != null) ...[
                    const SizedBox(height: 12),
                    extra!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Emblem extends StatelessWidget {
  final IconData icon;
  final Color accent;

  const _Emblem({required this.icon, required this.accent});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: 180,
        height: 180,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    accent.withValues(alpha: 0.28),
                    accent.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
            Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(NeximRadii.xl),
                gradient: NeximGradients.signal,
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.45),
                    blurRadius: 32,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Icon(icon, size: 52, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
