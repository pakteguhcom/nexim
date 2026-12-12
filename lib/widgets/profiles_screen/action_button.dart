import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../common/loading_spinner.dart';
import '../../settings/app_settings.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final Widget? iconWidget;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final String label;
  final bool isPrimary;
  final bool isDestructive;
  final bool isLoading;
  final int badgeCount;

  const ActionButton({
    super.key,
    required this.icon,
    this.iconWidget,
    this.onPressed,
    this.onLongPress,
    required this.label,
    this.isPrimary = false,
    this.isDestructive = false,
    this.isLoading = false,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSmall = MediaQuery.of(context).size.width < 300;
    final buttonSize = isSmall ? 40.0 : 52.0;
    final isStock = AppSettings().themeType == AppThemeType.stock;
    final isDark = theme.brightness == Brightness.dark;
    final enabled = onPressed != null || onLongPress != null;
    final useGradient = isPrimary && !isStock && enabled;

    return SizedBox(
      width: buttonSize,
      height: buttonSize,
      child: Container(
        decoration: BoxDecoration(
          gradient: useGradient ? NeximGradients.signal : null,
          color: useGradient
              ? null
              : isDestructive
              ? theme.colorScheme.error.withValues(alpha: isDark ? 0.12 : 0.08)
              : (isPrimary
                    ? (enabled
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface.withValues(alpha: 0.08))
                    : (isStock
                          ? theme.colorScheme.surface
                          : theme.colorScheme.surfaceContainer)),
          borderRadius: BorderRadius.circular(isStock ? 14 : 16),
          border: isPrimary
              ? null
              : Border.all(
                  color: isDestructive
                      ? theme.colorScheme.error.withValues(alpha: 0.25)
                      : (isStock
                            ? theme.dividerColor
                            : theme.colorScheme.outlineVariant),
                ),
          boxShadow: [
            if (isPrimary && enabled)
              BoxShadow(
                color: (useGradient
                        ? NeximColors.azure
                        : theme.colorScheme.primary)
                    .withValues(alpha: isDark ? 0.45 : 0.30),
                blurRadius: 18,
                spreadRadius: -4,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Tooltip(
          message: label,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(isStock ? 14 : 16),
              onTap: isLoading ? null : onPressed,
              onLongPress: isLoading ? null : onLongPress,
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    isLoading
                        ? LoadingSpinner(
                            size: 20,
                            strokeWidth: 2,
                            color: isPrimary
                                ? Colors.white
                                : theme.colorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                          )
                        : (iconWidget ??
                              Icon(
                                icon,
                                color: isDestructive
                                    ? theme.colorScheme.error
                                    : (isPrimary
                                          ? (enabled
                                                ? Colors.white
                                                : AppTheme.onSurfaceVerySubtle(
                                                    context,
                                                  ))
                                          : AppTheme.onSurfaceSubtle(context)),
                                size: 22,
                              )),
                    if (badgeCount > 0 && !isLoading)
                      Positioned(
                        top: -5,
                        right: -5,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [NeximColors.danger, NeximColors.magenta],
                            ),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: theme.scaffoldBackgroundColor,
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: NeximColors.danger.withValues(
                                  alpha: 0.5,
                                ),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Center(
                            child: Text(
                              badgeCount > 99 ? '99+' : '$badgeCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
