import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/help_links.dart';

import '../../l10n/app_localizations.dart';
import '../../settings/app_settings.dart';
import '../../theme/app_theme.dart';
import '../../widgets/styled_header_scaffold.dart';

/// Who builds the app and how to reach them.
class DeveloperInfo {
  DeveloperInfo._();

  static const String name = 'Teguh Wiryanto';
  static const String initials = 'TW';
  static const String website = 'www.pakteguh.com';
  static const String email = 'admin@pakteguh.com';
  static const String whatsAppDisplay = '0852-2644-7000';

  /// International form for wa.me (Indonesia, leading 0 dropped).
  static const String whatsAppIntl = '6285226447000';

  static Uri get websiteUri => Uri.parse('https://$website');
  static Uri get emailUri => Uri(scheme: 'mailto', path: email);
  static Uri get whatsAppUri => Uri.parse('https://wa.me/$whatsAppIntl');
}

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StyledHeaderScaffold(
      title: l10n.aboutDeveloper,
      subtitle: l10n.aboutDeveloperSubtitle,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _HeroCard(),
                    const SizedBox(height: 28),
                    _SectionLabel(l10n.getInTouch),
                    const SizedBox(height: 12),
                    _ContactTile(
                      icon: Icons.support_agent_rounded,
                      label: l10n.helpCenter,
                      value: Uri.parse(HelpLinks.home).host,
                      gradient: const [NeximColors.violet, NeximColors.magenta],
                      uri: Uri.parse(HelpLinks.home),
                      copyText: HelpLinks.home,
                    ),
                    const SizedBox(height: 12),
                    _ContactTile(
                      icon: Icons.language_rounded,
                      label: l10n.contactWebsite,
                      value: DeveloperInfo.website,
                      gradient: const [NeximColors.cyan, NeximColors.azure],
                      uri: DeveloperInfo.websiteUri,
                      copyText: 'https://${DeveloperInfo.website}',
                    ),
                    const SizedBox(height: 12),
                    _ContactTile(
                      icon: Icons.alternate_email_rounded,
                      label: l10n.contactEmail,
                      value: DeveloperInfo.email,
                      gradient: const [NeximColors.azure, NeximColors.violet],
                      uri: DeveloperInfo.emailUri,
                      copyText: DeveloperInfo.email,
                    ),
                    const SizedBox(height: 12),
                    _ContactTile(
                      icon: Icons.forum_rounded,
                      label: l10n.contactWhatsApp,
                      value: DeveloperInfo.whatsAppDisplay,
                      gradient: const [Color(0xFF25D366), Color(0xFF0F9F8F)],
                      uri: DeveloperInfo.whatsAppUri,
                      copyText: DeveloperInfo.whatsAppDisplay,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.contactHint,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.onSurfaceVerySubtle(context),
                      ),
                    ),
                    const SizedBox(height: 28),
                    _SectionLabel(l10n.thisApp),
                    const SizedBox(height: 12),
                    const _AppCard(),
                    const SizedBox(height: 32),
                    const _Footer(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Hero
// ---------------------------------------------------------------------------

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomPaint(
      foregroundPainter: GradientBorderPainter(
        radius: NeximRadii.xl,
        gradient: NeximGradients.signal,
        strokeWidth: 1.2,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(NeximRadii.xl),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [NeximColors.voidRaised, NeximColors.voidSurface]
                  : const [Colors.white, NeximColors.lightRaised],
            ),
          ),
          child: Stack(
            children: [
              const Positioned.fill(child: NeximAurora(intensity: 0.9)),
              Positioned.fill(
                child: CustomPaint(painter: _GridPainter(isDark: isDark)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
                child: Column(
                  children: [
                    const _AvatarRing(size: 120),
                    const SizedBox(height: 20),
                    Text(
                      DeveloperInfo.name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _RoleChip(text: l10n.developerRole),
                    const SizedBox(height: 16),
                    Text(
                      l10n.developerTagline,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: AppTheme.onSurfaceSubtle(context),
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

/// Monogram inside a slowly turning signal ring.
class _AvatarRing extends StatefulWidget {
  const _AvatarRing({required this.size});

  final double size;

  @override
  State<_AvatarRing> createState() => _AvatarRingState();
}

class _AvatarRingState extends State<_AvatarRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = widget.size;
    return Semantics(
      label: DeveloperInfo.name,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glow
            Container(
              width: size * 0.86,
              height: size * 0.86,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: NeximColors.azure.withValues(
                      alpha: isDark ? 0.45 : 0.25,
                    ),
                    blurRadius: 36,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
            RotationTransition(
              turns: _spin,
              child: CustomPaint(
                size: Size.square(size),
                painter: _RingPainter(),
              ),
            ),
            Container(
              width: size * 0.78,
              height: size * 0.78,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? NeximColors.voidBg : Colors.white,
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : NeximColors.lightLine,
                ),
              ),
              alignment: Alignment.center,
              child: GradientText(
                DeveloperInfo.initials,
                style: TextStyle(
                  fontSize: size * 0.3,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = size.width / 2 - 3;

    // Main sweep ring
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [
          NeximColors.cyan,
          NeximColors.azure,
          NeximColors.violet,
          Color(0x008B5CF6),
          NeximColors.cyan,
        ],
        stops: [0.0, 0.35, 0.62, 0.8, 1.0],
      ).createShader(rect);
    canvas.drawCircle(center, radius, ring);

    // Tick marks, like a dial
    final tick = Paint()
      ..color = NeximColors.cyan.withValues(alpha: 0.35)
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 24; i++) {
      final a = i * math.pi / 12;
      final inner = radius - (i % 6 == 0 ? 9 : 6);
      canvas.drawLine(
        center + Offset(math.cos(a), math.sin(a)) * inner,
        center + Offset(math.cos(a), math.sin(a)) * (radius - 3),
        tick,
      );
    }

    // A bright node riding the ring
    canvas.drawCircle(
      center + Offset(radius, 0),
      4,
      Paint()..color = NeximColors.cyan,
    );
    canvas.drawCircle(
      center + Offset(radius, 0),
      9,
      Paint()
        ..color = NeximColors.cyan.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) => false;
}

/// Faint engineering grid, fading out from the centre.
class _GridPainter extends CustomPainter {
  _GridPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..strokeWidth = 1
      ..shader = RadialGradient(
        radius: 0.9,
        colors: [
          (isDark ? Colors.white : NeximColors.azure).withValues(
            alpha: isDark ? 0.06 : 0.07,
          ),
          Colors.transparent,
        ],
      ).createShader(rect);
    const step = 22.0;
    for (var x = 0.0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => oldDelegate.isDark != isDark;
}

class _RoleChip extends StatelessWidget {
  const _RoleChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      foregroundPainter: GradientBorderPainter(
        radius: 999,
        gradient: NeximGradients.signalHorizontal,
        strokeWidth: 1,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: (isDark ? NeximColors.azure : NeximColors.azure).withValues(
            alpha: isDark ? 0.10 : 0.06,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: NeximColors.success,
                boxShadow: [
                  BoxShadow(
                    color: NeximColors.success.withValues(alpha: 0.6),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                  color: isDark ? NeximColors.voidText : NeximColors.lightText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Sections
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.6,
            color: NeximColors.primaryFor(isDark),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: NeximGradients.hairline(isDark),
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
    required this.uri,
    required this.copyText,
  });

  final IconData icon;
  final String label;
  final String value;
  final List<Color> gradient;
  final Uri uri;
  final String copyText;

  Future<void> _open(BuildContext context) async {
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!ok && context.mounted) await _copy(context);
  }

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: copyText));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.contactCopied(copyText)),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(NeximRadii.lg);

    return Semantics(
      button: true,
      label: '$label: $value',
      child: Material(
        color: isDark ? NeximColors.voidRaised : Colors.white,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () => _open(context),
          onLongPress: () => _copy(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.07)
                    : NeximColors.lightLine,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(NeximRadii.md),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradient,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.first.withValues(
                          alpha: isDark ? 0.35 : 0.25,
                        ),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                          color: AppTheme.onSurfaceSubtle(context),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.mono(
                          TextStyle(
                            fontSize: 15,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gradient.last.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: isDark ? gradient.first : gradient.last,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppCard extends StatelessWidget {
  const _AppCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = AppSettings();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(NeximRadii.lg),
        color: isDark ? NeximColors.voidRaised : Colors.white,
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.07)
              : NeximColors.lightLine,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const NeximMark(size: 40),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GradientText(
                      settings.appName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'v${settings.version} · build ${settings.buildNumber}',
                      style: AppTheme.mono(
                        TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.onSurfaceSubtle(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l10n.builtOnNekokoLpa,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: AppTheme.onSurfaceSubtle(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Indonesian flag, drawn rather than an emoji so it renders anywhere.
        Container(
          width: 18,
          height: 12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFE70011),
                Color(0xFFE70011),
                Colors.white,
                Colors.white,
              ],
              stops: [0, 0.5, 0.5, 1],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          l10n.craftedInIndonesia,
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 0.3,
            color: AppTheme.onSurfaceVerySubtle(context),
          ),
        ),
      ],
    );
  }
}
