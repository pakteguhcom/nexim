import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../settings/app_settings.dart';

/// A reusable scaffold with a stylized header for secondary pages
/// Automatically handles safe area padding for mobile devices, including the
/// side insets of a phone in landscape
class StyledHeaderScaffold extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? subtitle;
  final Widget body;
  final bool showBackButton;
  final String? logoAsset;
  final List<Widget>? actions;
  final bool compact;
  final VoidCallback? onTitleTap;

  const StyledHeaderScaffold({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle,
    required this.body,
    this.actions,
    this.showBackButton = true,
    this.logoAsset,
    this.compact = false,
    this.onTitleTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final safePadding = MediaQuery.paddingOf(context);
    final isStock = AppSettings().themeType == AppThemeType.stock;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Column(
          children: [
            // Custom Header with safe area padding
            Container(
              padding: EdgeInsets.fromLTRB(
                12 + safePadding.left,
                (compact ? 8 : 12) + safePadding.top,
                16 + safePadding.right,
                compact ? 8 : 12,
              ),
              decoration: BoxDecoration(
                color: isStock
                    ? theme.colorScheme.surface
                    : theme.scaffoldBackgroundColor,
                border: isStock
                    ? Border(
                        bottom: BorderSide(color: theme.dividerColor, width: 1),
                      )
                    : null,
              ),
              foregroundDecoration: isStock
                  ? null
                  : _SignalHairline(isDark: isDark),
              child: Row(
                children: [
                  if (logoAsset != null) ...[
                    const NeximMark(size: 26),
                    const SizedBox(width: 12),
                  ] else if (showBackButton) ...[
                    // Back button
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.pop(context),
                        child: Ink(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isStock
                                ? null
                                : theme.colorScheme.surfaceContainer,
                            border: isStock
                                ? null
                                : Border.all(
                                    color: theme.colorScheme.outlineVariant,
                                  ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(9),
                            child: Icon(
                              Icons.arrow_back_rounded,
                              color: AppTheme.onSurfaceSubtle(context),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ] else
                    const SizedBox(width: 4),
                  // Title
                  Expanded(
                    child: GestureDetector(
                      onTap: onTitleTap,
                      behavior: HitTestBehavior.opaque,
                      child:
                          titleWidget ??
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (title != null)
                                Text(
                                  title!,
                                  style: TextStyle(
                                    fontSize: compact ? 16 : 21,
                                    fontWeight: FontWeight.w600,
                                    color: theme.colorScheme.onSurface,
                                    letterSpacing: -0.6,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              if (subtitle != null)
                                Text(
                                  subtitle!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.onSurfaceSubtle(context),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                    ),
                  ),
                  // Optional actions
                  ...?actions,
                ],
              ),
            ),
            // Body content
            Expanded(
              // The header has taken the top inset.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: SafeArea(top: false, bottom: false, child: body),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A one-pixel signal-gradient line along the bottom edge of the header that
/// fades out toward the sides.
class _SignalHairline extends Decoration {
  const _SignalHairline({required this.isDark});

  final bool isDark;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _SignalHairlinePainter(isDark);
}

class _SignalHairlinePainter extends BoxPainter {
  _SignalHairlinePainter(this.isDark);

  final bool isDark;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null) return;
    final rect = Rect.fromLTWH(offset.dx, offset.dy + size.height - 1,
        size.width, 1);
    final a = isDark ? 0.55 : 0.35;
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          NeximColors.cyan.withValues(alpha: 0),
          NeximColors.cyan.withValues(alpha: a),
          NeximColors.violet.withValues(alpha: a),
          NeximColors.violet.withValues(alpha: 0),
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(rect);
    canvas.drawRect(rect, paint);
  }
}
