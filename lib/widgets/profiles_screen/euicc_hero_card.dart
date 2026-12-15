import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/asn1/rsp_definitions.g.dart';
import '../../theme/app_theme.dart';
import '../../utils/profile_redaction.dart';
import '../../utils/size_formatter.dart';

/// The home screen's eUICC "smart card": a holographic panel that carries the
/// chip's EID, a few vitals (profiles, active line, free memory) and the
/// primary actions underneath.
///
/// Tapping the card opens the same EID context menu as the compact readout.
class EuiccHeroCard extends StatefulWidget {
  const EuiccHeroCard({
    super.key,
    required this.eid,
    required this.showFullEid,
    required this.onToggleEidVisibility,
    required this.onContextMenu,
    required this.actions,
    this.extCardResource,
    this.readerName,
    this.profileCount,
    this.activeCount,
  });

  final String eid;
  final bool showFullEid;
  final VoidCallback onToggleEidVisibility;
  final void Function(GlobalKey anchorKey) onContextMenu;
  final Widget actions;
  final ExtendedCardResource? extCardResource;
  final String? readerName;
  final int? profileCount;
  final int? activeCount;

  static const double radius = 26;

  @override
  State<EuiccHeroCard> createState() => _EuiccHeroCardState();
}

class _EuiccHeroCardState extends State<EuiccHeroCard> {
  final GlobalKey _anchorKey = GlobalKey();

  /// Groups an EID into blocks of four for easier reading.
  static String _group(String value) {
    final buf = StringBuffer();
    for (var i = 0; i < value.length; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(value[i]);
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final radius = BorderRadius.circular(EuiccHeroCard.radius);
    final eidText = _group(
      ProfileRedaction.redactEid(widget.eid, revealFull: widget.showFullEid),
    );
    final res = widget.extCardResource;
    final subtle = theme.colorScheme.onSurface.withValues(alpha: 0.55);

    final pills = <Widget>[
      if (widget.profileCount != null)
        _VitalPill(
          icon: Icons.sim_card_rounded,
          label: l10n.profileCount(widget.profileCount!),
          color: NeximColors.azure,
        ),
      if ((widget.activeCount ?? 0) > 0)
        _VitalPill(
          icon: Icons.bolt_rounded,
          label: '${widget.activeCount} ${l10n.enabled}',
          color: NeximColors.success,
          glow: true,
        ),
      if (res?.freeNonVolatileMemory != null)
        _VitalPill(
          icon: Icons.storage_rounded,
          label: SizeFormatter.format(res!.freeNonVolatileMemory!),
          color: NeximColors.violet,
        ),
    ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: (isDark ? NeximColors.azure : NeximColors.violet).withValues(
              alpha: isDark ? 0.22 : 0.14,
            ),
            blurRadius: 32,
            spreadRadius: -10,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      foregroundDecoration: const _HoloBorderDecoration(
        radius: EuiccHeroCard.radius,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            // Base gradient.
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? const [
                            Color(0xFF0D1838),
                            Color(0xFF0E1430),
                            Color(0xFF1A1140),
                          ]
                        : const [
                            Color(0xFFFFFFFF),
                            Color(0xFFF2F6FF),
                            Color(0xFFF4EEFF),
                          ],
                  ),
                ),
              ),
            ),
            // Holographic light, circuitry and contactless waves.
            Positioned.fill(
              child: CustomPaint(painter: _HoloPainter(isDark: isDark)),
            ),
            Material(
              key: _anchorKey,
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () => widget.onContextMenu(_anchorKey),
                onLongPress: () => widget.onContextMenu(_anchorKey),
                onSecondaryTapDown: (_) => widget.onContextMenu(_anchorKey),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 10, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const _ChipGlyph(),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'eUICC  ·  EID',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 2.2,
                                    color: isDark
                                        ? NeximColors.cyan
                                        : const Color(0xFF0E7490),
                                  ),
                                ),
                                if (widget.readerName != null &&
                                    widget.readerName!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    widget.readerName!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: subtle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: widget.showFullEid
                                ? l10n.hideEid
                                : l10n.showEid,
                            visualDensity: VisualDensity.compact,
                            onPressed: widget.onToggleEidVisibility,
                            icon: Icon(
                              widget.showFullEid
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              size: 20,
                              color: subtle,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            eidText,
                            maxLines: 1,
                            style: AppTheme.mono(
                              TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.6,
                                color: theme.colorScheme.onSurface,
                                shadows: isDark
                                    ? [
                                        Shadow(
                                          color: NeximColors.cyan.withValues(
                                            alpha: 0.35,
                                          ),
                                          blurRadius: 12,
                                        ),
                                      ]
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (pills.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(spacing: 6, runSpacing: 6, children: pills),
                      ],
                      const SizedBox(height: 14),
                      Container(
                        height: 1,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              NeximColors.cyan.withValues(alpha: 0.0),
                              NeximColors.cyan.withValues(alpha: 0.35),
                              NeximColors.violet.withValues(alpha: 0.35),
                              NeximColors.violet.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: widget.actions,
                      ),
                    ],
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

/// A small status capsule on the hero card.
class _VitalPill extends StatelessWidget {
  const _VitalPill({
    required this.icon,
    required this.label,
    required this.color,
    this.glow = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? color : Color.lerp(color, Colors.black, 0.35)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(7, 4, 10, 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.12 : 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: color.withValues(alpha: isDark ? 0.30 : 0.25),
        ),
        boxShadow: glow && isDark
            ? [BoxShadow(color: color.withValues(alpha: 0.25), blurRadius: 10)]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// A smart-card contact plate drawn in the signal gradient.
class _ChipGlyph extends StatelessWidget {
  const _ChipGlyph();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: 44,
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF67E8F9), Color(0xFF3B82F6), Color(0xFFA78BFA)],
        ),
        boxShadow: [
          BoxShadow(
            color: NeximColors.cyan.withValues(alpha: isDark ? 0.45 : 0.25),
            blurRadius: 14,
            spreadRadius: -3,
          ),
        ],
      ),
      child: CustomPaint(painter: _ChipContactsPainter()),
    );
  }
}

class _ChipContactsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final w = size.width, h = size.height;
    // Centre pad.
    final pad = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(w / 2, h / 2),
        width: w * 0.30,
        height: h * 0.42,
      ),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(pad, p);
    // Contact lanes.
    for (final y in [h * 0.30, h * 0.70]) {
      canvas.drawLine(Offset(w * 0.10, y), Offset(pad.left, y), p);
      canvas.drawLine(Offset(pad.right, y), Offset(w * 0.90, y), p);
    }
    canvas.drawLine(Offset(w / 2, h * 0.08), Offset(w / 2, pad.top), p);
    canvas.drawLine(Offset(w / 2, pad.bottom), Offset(w / 2, h * 0.92), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Holographic glow, faint circuit traces and contactless waves.
class _HoloPainter extends CustomPainter {
  _HoloPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final a = isDark ? 1.0 : 0.7;

    // Two soft light pools.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.95, -1.1),
          radius: 0.9,
          colors: [
            NeximColors.cyan.withValues(alpha: 0.22 * a),
            NeximColors.cyan.withValues(alpha: 0.0),
          ],
        ).createShader(rect),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-1.0, 1.2),
          radius: 1.0,
          colors: [
            NeximColors.violet.withValues(alpha: 0.20 * a),
            NeximColors.violet.withValues(alpha: 0.0),
          ],
        ).createShader(rect),
    );

    // A diagonal holographic sheen.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: const Alignment(-1, -0.4),
          end: const Alignment(1, 0.4),
          colors: [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: isDark ? 0.035 : 0.25),
            Colors.white.withValues(alpha: 0),
          ],
          stops: const [0.35, 0.5, 0.65],
        ).createShader(rect),
    );

    // Contactless waves in the top-right corner.
    final wave = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    final c = Offset(size.width - 26, 40);
    for (var i = 0; i < 4; i++) {
      final r = 30.0 + i * 16;
      wave.color = (isDark ? NeximColors.cyan : NeximColors.azure).withValues(
        alpha: (isDark ? 0.16 : 0.12) - i * 0.03,
      );
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        math.pi * 0.62,
        math.pi * 0.42,
        false,
        wave,
      );
    }

    // Circuit traces along the bottom edge.
    final trace = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = (isDark ? Colors.white : NeximColors.azure).withValues(
        alpha: isDark ? 0.05 : 0.07,
      );
    final dot = Paint()
      ..color = (isDark ? NeximColors.cyan : NeximColors.azure).withValues(
        alpha: isDark ? 0.18 : 0.14,
      );
    final baseY = size.height * 0.58;
    for (var i = 0; i < 3; i++) {
      final y = baseY + i * 10.0;
      final x0 = size.width * (0.52 + i * 0.07);
      final path = Path()
        ..moveTo(x0, y)
        ..lineTo(x0 + 26, y)
        ..lineTo(x0 + 38, y - 12)
        ..lineTo(size.width, y - 12);
      canvas.drawPath(path, trace);
      canvas.drawCircle(Offset(x0, y), 2, dot);
    }
  }

  @override
  bool shouldRepaint(_HoloPainter old) => old.isDark != isDark;
}

/// The card's iridescent hairline border.
class _HoloBorderDecoration extends Decoration {
  const _HoloBorderDecoration({required this.radius});

  final double radius;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _HoloBorderPainter(radius);
}

class _HoloBorderPainter extends BoxPainter {
  _HoloBorderPainter(this.radius);

  final double radius;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null) return;
    canvas.save();
    canvas.translate(offset.dx, offset.dy);
    GradientBorderPainter(
      radius: radius,
      strokeWidth: 1.2,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          NeximColors.cyan.withValues(alpha: 0.75),
          NeximColors.azure.withValues(alpha: 0.25),
          NeximColors.violet.withValues(alpha: 0.15),
          NeximColors.magenta.withValues(alpha: 0.55),
        ],
        stops: const [0.0, 0.35, 0.7, 1.0],
      ),
    ).paint(canvas, size);
    canvas.restore();
  }
}
