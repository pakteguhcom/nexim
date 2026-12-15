import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Nexim design tokens.
///
/// The visual language is "quiet sci‑fi": deep space surfaces, a single
/// cyan → violet signal gradient used sparingly for state and emphasis, thin
/// luminous hairlines instead of heavy shadows, and monospaced readouts for
/// identifiers (EID, ICCID) so the app reads like an instrument panel.
class NeximColors {
  NeximColors._();

  // Signal gradient
  static const Color cyan = Color(0xFF22D3EE);
  static const Color azure = Color(0xFF3B82F6);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color magenta = Color(0xFFD946EF);

  // Status
  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFBBF24);
  static const Color danger = Color(0xFFF43F5E);

  // Dark ("void") surfaces
  static const Color voidBg = Color(0xFF05070D);
  static const Color voidSurface = Color(0xFF0B1020);
  static const Color voidRaised = Color(0xFF111831);
  static const Color voidOverlay = Color(0xFF161F3D);
  static const Color voidLine = Color(0xFF1E2A4A);
  static const Color voidText = Color(0xFFE6EBFF);

  // Light ("porcelain") surfaces
  static const Color lightBg = Color(0xFFF4F6FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightRaised = Color(0xFFF8FAFF);
  static const Color lightOverlay = Color(0xFFEDF1FA);
  static const Color lightLine = Color(0xFFE1E6F2);
  static const Color lightText = Color(0xFF0B1020);

  /// Primary accent as used on each brightness (keeps contrast >= 4.5:1 on
  /// text-sized use).
  static Color primaryFor(bool isDark) =>
      isDark ? const Color(0xFF38BDF8) : const Color(0xFF2563EB);
}

class NeximGradients {
  NeximGradients._();

  static const LinearGradient signal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [NeximColors.cyan, NeximColors.azure, NeximColors.violet],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient signalHorizontal = LinearGradient(
    colors: [NeximColors.cyan, NeximColors.azure, NeximColors.violet],
    stops: [0.0, 0.5, 1.0],
  );

  /// Hairline gradient for borders of raised glass.
  static LinearGradient hairline(bool isDark) => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: isDark
        ? [
            Colors.white.withValues(alpha: 0.14),
            Colors.white.withValues(alpha: 0.03),
          ]
        : [
            Colors.white.withValues(alpha: 0.9),
            const Color(0xFFDDE3F0).withValues(alpha: 0.9),
          ],
  );
}

class NeximRadii {
  NeximRadii._();
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 28;
}

/// Paints a gradient border around a rounded rectangle. Used for the "live"
/// state of a profile card and for focused/primary controls.
class GradientBorderPainter extends CustomPainter {
  GradientBorderPainter({
    required this.radius,
    required this.gradient,
    this.strokeWidth = 1.5,
  });

  final double radius;
  final Gradient gradient;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(strokeWidth / 2),
      Radius.circular(radius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = gradient.createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(GradientBorderPainter oldDelegate) =>
      oldDelegate.radius != radius ||
      oldDelegate.gradient != gradient ||
      oldDelegate.strokeWidth != strokeWidth;
}

/// A soft aurora of the signal colours behind content. Cheap: two radial
/// gradients, no blur filters.
class NeximAurora extends StatelessWidget {
  const NeximAurora({super.key, this.child, this.intensity = 1.0});

  final Widget? child;
  final double intensity;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final a = (isDark ? 0.16 : 0.10) * intensity;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-1.1, -1.2),
                  radius: 1.1,
                  colors: [
                    NeximColors.cyan.withValues(alpha: a),
                    NeximColors.cyan.withValues(alpha: 0),
                  ],
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(1.2, -0.9),
                    radius: 1.0,
                    colors: [
                      NeximColors.violet.withValues(alpha: a * 0.9),
                      NeximColors.violet.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        ?child,
      ],
    );
  }
}

/// The Nexim mark: a chip contact pad inside a rounded hexagon, drawn in the
/// signal gradient. Vector, so it stays crisp at every size and needs no
/// asset.
class NeximMark extends StatelessWidget {
  const NeximMark({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _NeximMarkPainter(isDark: isDark)),
    );
  }
}

class _NeximMarkPainter extends CustomPainter {
  _NeximMarkPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rect = Offset.zero & size;
    final center = rect.center;
    final shader = NeximGradients.signal.createShader(rect);

    // Rounded hexagon
    final hex = _roundedHexagon(center, s * 0.48, s * 0.09);
    canvas.drawPath(
      hex,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.fill,
    );

    // Inner chip: contact pads
    final inner = Paint()
      ..color = isDark ? NeximColors.voidBg : Colors.white
      ..style = PaintingStyle.fill;
    final chip = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: s * 0.44, height: s * 0.50),
      Radius.circular(s * 0.08),
    );
    canvas.drawRRect(chip, inner);

    final line = Paint()
      ..shader = shader
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.045
      ..strokeCap = StrokeCap.round;
    // An "N" trace across the contacts
    final l = chip.left + s * 0.09;
    final r = chip.right - s * 0.09;
    final t = chip.top + s * 0.10;
    final b = chip.bottom - s * 0.10;
    final path = Path()
      ..moveTo(l, b)
      ..lineTo(l, t)
      ..lineTo(r, b)
      ..lineTo(r, t);
    canvas.drawPath(path, line);
  }

  Path _roundedHexagon(Offset c, double r, double corner) {
    final pts = List.generate(6, (i) {
      final ang = math.pi / 6 + i * math.pi / 3;
      return Offset(c.dx + r * math.cos(ang), c.dy + r * math.sin(ang));
    });
    final path = Path();
    for (var i = 0; i < 6; i++) {
      final p = pts[i];
      final prev = pts[(i + 5) % 6];
      final next = pts[(i + 1) % 6];
      final a = Offset.lerp(p, prev, corner / r)!;
      final b = Offset.lerp(p, next, corner / r)!;
      if (i == 0) {
        path.moveTo(a.dx, a.dy);
      } else {
        path.lineTo(a.dx, a.dy);
      }
      path.quadraticBezierTo(p.dx, p.dy, b.dx, b.dy);
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(_NeximMarkPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}

/// Text painted with the signal gradient (used for the wordmark).
class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.style,
    this.gradient,
  });

  final String text;
  final TextStyle style;

  /// Defaults to the signal gradient, deepened on light backgrounds so the
  /// wordmark keeps its contrast.
  final Gradient? gradient;

  static const LinearGradient _deepSignal = LinearGradient(
    colors: [Color(0xFF0891B2), Color(0xFF2563EB), Color(0xFF7C3AED)],
    stops: [0.0, 0.5, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradient =
        this.gradient ??
        (isDark ? NeximGradients.signalHorizontal : _deepSignal);
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style, maxLines: 1),
    );
  }
}

/// Frosted panel used for floating chrome (navigation, headers).
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = NeximRadii.xl,
    this.padding,
    this.blur = 18,
    this.opacity,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final double blur;
  final double? opacity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final fill = isDark
        ? NeximColors.voidRaised.withValues(alpha: opacity ?? 0.72)
        : Colors.white.withValues(alpha: opacity ?? 0.78);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : NeximColors.lightLine,
            ),
          ),
          child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
        ),
      ),
    );
  }
}

/// Background builders for Material buttons. The Nexim theme paints filled and
/// elevated buttons with the deep signal gradient; a button with its own
/// colour (destructive, neutral, tonal) opts out with [plainBackground].
class NeximButtons {
  NeximButtons._();

  /// Deep enough for white labels to stay legible end to end.
  static const LinearGradient deepSignal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0891B2), Color(0xFF2563EB), Color(0xFF7C3AED)],
    stops: [0.0, 0.55, 1.0],
  );

  static Widget gradientBackground(
    BuildContext context,
    Set<WidgetState> states,
    Widget? child,
  ) {
    if (states.contains(WidgetState.disabled)) {
      return child ?? const SizedBox.shrink();
    }
    // Buttons using this builder must pass clipBehavior: Clip.antiAlias;
    // a theme-level builder does not switch clipping on by itself.
    // The gradient sits above the ink layer, so press/hover feedback is
    // carried by the gradient itself.
    final pressed = states.contains(WidgetState.pressed);
    final lifted =
        states.contains(WidgetState.hovered) ||
        states.contains(WidgetState.focused);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: pressed ? _pressed : (lifted ? _lifted : deepSignal),
      ),
      child: child,
    );
  }

  static const LinearGradient _pressed = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0E7490), Color(0xFF1D4ED8), Color(0xFF6D28D9)],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient _lifted = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF06A3C4), Color(0xFF3B74F0), Color(0xFF8B4CF0)],
    stops: [0.0, 0.55, 1.0],
  );

  static Widget plainBackground(
    BuildContext context,
    Set<WidgetState> states,
    Widget? child,
  ) => child ?? const SizedBox.shrink();
}
