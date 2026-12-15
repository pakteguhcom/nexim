// Shared building blocks of the Nexim interface: section labels, section
// cards and icon badges. Every settings-style page uses these so the whole
// app reads as one system.
import 'package:flutter/material.dart';

import '../../theme/nexim_brand.dart';

/// The small set of hues an icon badge may take. Arbitrary Material colours
/// are mapped onto these so screens stay within the Nexim palette while
/// keeping meaning (green = OK, amber = caution, rose = destructive...).
enum NeximTone {
  cyan,
  azure,
  violet,
  magenta,
  success,
  warning,
  danger,
  neutral,
}

extension NeximToneColors on NeximTone {
  /// Main hue (icons on dark, gradient start).
  Color get color => switch (this) {
    NeximTone.cyan => NeximColors.cyan,
    NeximTone.azure => const Color(0xFF60A5FA),
    NeximTone.violet => const Color(0xFFA78BFA),
    NeximTone.magenta => const Color(0xFFE879F9),
    NeximTone.success => NeximColors.success,
    NeximTone.warning => NeximColors.warning,
    NeximTone.danger => const Color(0xFFFB7185),
    NeximTone.neutral => const Color(0xFF94A3B8),
  };

  /// Deeper hue with enough contrast on light surfaces.
  Color get deep => switch (this) {
    NeximTone.cyan => const Color(0xFF0891B2),
    NeximTone.azure => const Color(0xFF2563EB),
    NeximTone.violet => const Color(0xFF7C3AED),
    NeximTone.magenta => const Color(0xFFC026D3),
    NeximTone.success => const Color(0xFF059669),
    NeximTone.warning => const Color(0xFFD97706),
    NeximTone.danger => const Color(0xFFE11D48),
    NeximTone.neutral => const Color(0xFF64748B),
  };

  /// Second gradient stop: the next hue along the signal spectrum.
  Color get partner => switch (this) {
    NeximTone.cyan => NeximColors.azure,
    NeximTone.azure => NeximColors.violet,
    NeximTone.violet => NeximColors.magenta,
    NeximTone.magenta => NeximColors.violet,
    NeximTone.success => NeximColors.cyan,
    NeximTone.warning => const Color(0xFFF97316),
    NeximTone.danger => NeximColors.magenta,
    NeximTone.neutral => NeximColors.azure,
  };

  /// Maps any colour onto the nearest tone by hue.
  static NeximTone of(Color c) {
    final hsv = HSVColor.fromColor(c);
    if (hsv.saturation < 0.22) return NeximTone.neutral;
    final h = hsv.hue;
    if (h < 15 || h >= 340) return NeximTone.danger;
    if (h < 65) return NeximTone.warning;
    if (h < 160) return NeximTone.success;
    if (h < 195) return NeximTone.cyan;
    if (h < 245) return NeximTone.azure;
    if (h < 290) return NeximTone.violet;
    return NeximTone.magenta;
  }
}

/// A rounded-square icon chip with a faint gradient fill and a luminous edge.
class NeximIconBadge extends StatelessWidget {
  const NeximIconBadge(
    this.icon, {
    super.key,
    this.tone = NeximTone.azure,
    this.size = 40,
  });

  /// Same badge, tone derived from an arbitrary colour.
  NeximIconBadge.fromColor(
    this.icon, {
    super.key,
    required Color color,
    this.size = 40,
  }) : tone = NeximToneColors.of(color);

  final IconData icon;
  final NeximTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = tone.color;
    final iconColor = isDark ? base : tone.deep;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.32),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            base.withValues(alpha: isDark ? 0.24 : 0.16),
            tone.partner.withValues(alpha: isDark ? 0.08 : 0.06),
          ],
        ),
        border: Border.all(
          color: base.withValues(alpha: isDark ? 0.30 : 0.28),
          width: 1,
        ),
        boxShadow: isDark
            ? [
                BoxShadow(
                  color: base.withValues(alpha: 0.16),
                  blurRadius: 12,
                  spreadRadius: -2,
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: size * 0.5, color: iconColor),
    );
  }
}

/// Uppercase section caption followed by a fading signal hairline.
class NeximSectionLabel extends StatelessWidget {
  const NeximSectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 2, bottom: 12),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              gradient: NeximGradients.signal,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              text.toUpperCase(),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
                color: NeximColors.primaryFor(isDark),
              ),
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
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

/// The card that groups a section's rows: hairline border, a lit top edge and
/// inset dividers between children.
class NeximSectionCard extends StatelessWidget {
  const NeximSectionCard({
    super.key,
    required this.children,
    this.dividerIndent = 72,
  });

  final List<Widget> children;
  final double dividerIndent;

  static const double radius = 22;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final border = isDark
        ? Colors.white.withValues(alpha: 0.07)
        : NeximColors.lightLine;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [Color(0xFF0F1630), NeximColors.voidSurface]
              : const [Colors.white, Color(0xFFFBFCFF)],
        ),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.35)
                : const Color(0xFF1E3A8A).withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -6,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < children.length; i++) ...[
                  RepaintBoundary(child: children[i]),
                  if (i < children.length - 1)
                    Padding(
                      padding: EdgeInsets.only(left: dividerIndent),
                      child: Container(height: 1, color: border),
                    ),
                ],
              ],
            ),
            // Lit top edge.
            Positioned(
              top: 0,
              left: 24,
              right: 24,
              child: IgnorePointer(
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        NeximColors.cyan.withValues(
                          alpha: isDark ? 0.45 : 0.35,
                        ),
                        NeximColors.violet.withValues(
                          alpha: isDark ? 0.35 : 0.25,
                        ),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Label + card, the standard settings section.
class NeximSection extends StatelessWidget {
  const NeximSection({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.dividerIndent = 72,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final double dividerIndent;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NeximSectionLabel(title),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(left: 6, right: 6, bottom: 12),
              child: Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
          NeximSectionCard(dividerIndent: dividerIndent, children: children),
        ],
      ),
    );
  }
}
