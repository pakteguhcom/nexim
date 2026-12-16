import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../settings/app_settings.dart';
import 'nexim_brand.dart';

export 'nexim_brand.dart';

const Color kPrimaryColor = Color(0xFF2563EB);
const Color kPrimaryColor2 = NeximColors.cyan;
const Color kErrorColor = Color(0xFFE11D48);
const Color kSuccessColor = Color(0xFF10B981);

class AppTheme {
  static ThemeData theme(bool isDark, [AppThemeType? type]) {
    final themeType = type ?? AppSettings().themeType;

    if (themeType == AppThemeType.stock) {
      return ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: NeximColors.azure,
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(
          isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
        ),
        // Eliminating borders for MD3 stock theme as requested
        inputDecorationTheme: const InputDecorationTheme(
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: true,
        ),
        dropdownMenuTheme: const DropdownMenuThemeData(
          inputDecorationTheme: InputDecorationTheme(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: true,
          ),
        ),
        popupMenuTheme: const PopupMenuThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            side: BorderSide.none,
          ),
        ),
      );
    }

    // -------------------------------------------------------------------------
    // Nexim theme (default): deep-space surfaces, cyan→violet signal accent,
    // hairline borders and glass chrome. See theme/nexim_brand.dart.
    // -------------------------------------------------------------------------
    final primary = NeximColors.primaryFor(isDark);
    final bg = isDark ? NeximColors.voidBg : NeximColors.lightBg;
    final surface = isDark ? NeximColors.voidSurface : NeximColors.lightSurface;
    final raised = isDark ? NeximColors.voidRaised : NeximColors.lightRaised;
    final overlay = isDark ? NeximColors.voidOverlay : NeximColors.lightOverlay;
    final line = isDark ? NeximColors.voidLine : NeximColors.lightLine;
    final text = isDark ? NeximColors.voidText : NeximColors.lightText;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: NeximColors.azure,
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: primary,
      onPrimary: isDark ? NeximColors.voidBg : Colors.white,
      primaryContainer: isDark
          ? const Color(0xFF0C2A46)
          : const Color(0xFFDCE8FF),
      onPrimaryContainer: isDark
          ? const Color(0xFFBAE6FD)
          : const Color(0xFF0B2A6B),
      secondary: isDark ? const Color(0xFFA78BFA) : NeximColors.violet,
      onSecondary: Colors.white,
      secondaryContainer: isDark
          ? const Color(0xFF221A45)
          : const Color(0xFFEDE7FF),
      onSecondaryContainer: isDark
          ? const Color(0xFFDDD6FE)
          : const Color(0xFF2E1065),
      tertiary: isDark ? NeximColors.cyan : const Color(0xFF0E7490),
      error: isDark ? const Color(0xFFFB7185) : const Color(0xFFE11D48),
      errorContainer: isDark
          ? const Color(0xFF3B0A18)
          : const Color(0xFFFFE4E8),
      surface: surface,
      onSurface: text,
      onSurfaceVariant: text.withValues(alpha: isDark ? 0.62 : 0.68),
      surfaceContainerLowest: bg,
      surfaceContainerLow: surface,
      surfaceContainer: raised,
      surfaceContainerHigh: overlay,
      surfaceContainerHighest: isDark
          ? const Color(0xFF1A2447)
          : const Color(0xFFE8EDF7),
      outline: line,
      outlineVariant: line.withValues(alpha: 0.6),
      shadow: Colors.black,
    );

    final baseText = isDark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: colorScheme,
      dividerColor: isDark
          ? Colors.white.withValues(alpha: 0.07)
          : const Color(0xFF0B1020).withValues(alpha: 0.07),
      scaffoldBackgroundColor: bg,
      canvasColor: bg,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) => Colors.white),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primary;
          return isDark
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.black.withValues(alpha: 0.1);
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      textTheme: AppTheme.defaultFontTextTheme(baseText).apply(
        bodyColor: text,
        displayColor: text,
      ),

      cardTheme: CardThemeData(
        color: raised,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.lg),
          side: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : line,
          ),
        ),
      ),

      dividerTheme: DividerThemeData(
        color: isDark
            ? Colors.white.withValues(alpha: 0.07)
            : const Color(0xFF0B1020).withValues(alpha: 0.07),
        thickness: 1,
        space: 1,
      ),

      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.md),
        ),
        iconColor: text.withValues(alpha: 0.7),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: primary.withValues(alpha: 0.12),
        circularTrackColor: primary.withValues(alpha: 0.12),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: overlay,
        selectedColor: primary.withValues(alpha: 0.18),
        side: BorderSide(color: line),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.sm),
        ),
        labelStyle: AppTheme.defaultFont(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: text,
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? NeximColors.voidOverlay : NeximColors.lightText,
        contentTextStyle: AppTheme.defaultFont(
          color: isDark ? NeximColors.voidText : Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.md),
          side: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.transparent,
          ),
        ),
        elevation: 0,
      ),

      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? NeximColors.voidOverlay : NeximColors.lightText,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.transparent,
          ),
        ),
        textStyle: AppTheme.defaultFont(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isDark ? NeximColors.voidText : Colors.white,
        ),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: surface,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(NeximRadii.xl),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : const Color(0xFFF1F4FA),
        hintStyle: TextStyle(color: text.withValues(alpha: 0.4)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NeximRadii.md),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NeximRadii.md),
          borderSide: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NeximRadii.md),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          backgroundBuilder: NeximButtons.gradientBackground,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
          ),
          textStyle: AppTheme.defaultFont(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          backgroundBuilder: NeximButtons.gradientBackground,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
          ),
          textStyle: AppTheme.defaultFont(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
          ),
          side: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.12) : line,
            width: 1,
          ),
          textStyle: AppTheme.defaultFont(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
          ),
          textStyle: AppTheme.defaultFont(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.lg),
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
        titleTextStyle: AppTheme.defaultFont(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
          color: text,
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: bg,
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        ),
      ),

      dialogTheme: DialogThemeData(
        barrierColor: isDark
            ? const Color(0xC403050B)
            : const Color(0x7304081A),
        backgroundColor: raised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.xl),
          side: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
          ),
        ),
        titleTextStyle: AppTheme.defaultFont(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
          color: colorScheme.onSurface,
        ),
        contentTextStyle: AppTheme.defaultFont(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: text.withValues(alpha: 0.85),
          height: 1.5,
        ),
      ),

      popupMenuTheme: PopupMenuThemeData(
        color: raised,
        surfaceTintColor: Colors.transparent,
        elevation: 12,
        shadowColor: Colors.black.withValues(alpha: isDark ? 0.6 : 0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NeximRadii.lg),
          side: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
          ),
        ),
        textStyle: AppTheme.defaultFont(
          fontSize: 14,
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),

      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: AppTheme.defaultFont(
          fontSize: 14,
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(raised),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(12),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(NeximRadii.lg),
              side: BorderSide(
                color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
              ),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
            borderSide: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
            borderSide: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(NeximRadii.md),
            borderSide: BorderSide(color: primary, width: 1.5),
          ),
        ),
      ),

      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(raised),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(12),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(NeximRadii.lg),
              side: BorderSide(
                color: isDark ? Colors.white.withValues(alpha: 0.08) : line,
              ),
            ),
          ),
        ),
      ),

      // Forward-fading page transitions everywhere, so screens glide rather
      // than slide in from the platform default.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        },
      ),

      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? primary.withValues(alpha: isDark ? 0.18 : 0.12)
                : Colors.transparent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? primary
                : text.withValues(alpha: 0.75),
          ),
          side: WidgetStatePropertyAll(
            BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.12) : line,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(NeximRadii.md),
            ),
          ),
          textStyle: WidgetStatePropertyAll(
            AppTheme.defaultFont(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? primary
              : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(colorScheme.onPrimary),
        side: BorderSide(
          color: isDark ? Colors.white.withValues(alpha: 0.3) : line,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? primary
              : text.withValues(alpha: 0.4),
        ),
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: isDark
            ? Colors.white.withValues(alpha: 0.1)
            : const Color(0xFF0B1020).withValues(alpha: 0.08),
        thumbColor: primary,
        overlayColor: primary.withValues(alpha: 0.14),
        trackHeight: 4,
      ),

      tabBarTheme: TabBarThemeData(
        labelColor: primary,
        unselectedLabelColor: text.withValues(alpha: 0.55),
        indicatorColor: primary,
        dividerColor: Colors.transparent,
        labelStyle: AppTheme.defaultFont(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
        unselectedLabelStyle: AppTheme.defaultFont(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),

      expansionTileTheme: ExpansionTileThemeData(
        iconColor: primary,
        collapsedIconColor: text.withValues(alpha: 0.5),
        shape: const Border(),
        collapsedShape: const Border(),
      ),

      scrollbarTheme: ScrollbarThemeData(
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(4),
        thumbColor: WidgetStatePropertyAll(primary.withValues(alpha: 0.45)),
      ),

    );
  }

  // Semantic helpers
  static Color surface(BuildContext context) =>
      Theme.of(context).colorScheme.surface;
  static Color onSurface(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;
  static Color surfaceVariant(BuildContext context) =>
      Theme.of(context).colorScheme.surfaceContainerHighest;
  static Color primary(BuildContext context) =>
      Theme.of(context).colorScheme.primary;
  static Color error(BuildContext context) =>
      Theme.of(context).colorScheme.error;
  static Color divider(BuildContext context) => Theme.of(context).dividerColor;

  // Custom semantic colors that bridge Material 3 and our design
  static Color surfaceSubtle(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.05)
      : Colors.black.withValues(alpha: 0.03);

  static Color onSurfaceSubtle(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.6)
      // 0.6 keeps body text >= 4.5:1 (WCAG AA) on every light surface.
      : Colors.black.withValues(alpha: 0.6);

  static Color onSurfaceVerySubtle(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.4)
      // Icons and hints: >= 3:1 on light surfaces.
      : Colors.black.withValues(alpha: 0.45);

  static Color surfaceVerySubtle(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.02)
      : Colors.black.withValues(alpha: 0.015);

  static Color cardBackground(BuildContext context) {
    if (AppSettings().themeType == AppThemeType.stock) {
      return Theme.of(context).colorScheme.surfaceContainerLow;
    }
    return Theme.of(context).brightness == Brightness.dark
        ? NeximColors.voidRaised
        : NeximColors.lightSurface;
  }

  static BoxDecoration highlightedCardDecoration(
    BuildContext context, {
    bool enabled = false,
  }) {
    final theme = Theme.of(context);
    final isStock = AppSettings().themeType == AppThemeType.stock;

    if (isStock) {
      // MD3: No visible borders, rely on tonal elevation and colors
      return BoxDecoration(
        color: enabled
            ? theme.colorScheme.secondaryContainer
            : theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.transparent, width: 0),
      );
    }

    // Nexim: raised glass with a hairline; the live (enabled) profile gets a
    // tinted fill and a soft signal glow. The gradient ring itself is painted
    // by the card (see ProfileCard) so it can follow the clip.
    final isDark = theme.brightness == Brightness.dark;
    final base = isDark ? NeximColors.voidRaised : NeximColors.lightSurface;
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: enabled
            ? [
                Color.alphaBlend(
                  NeximColors.cyan.withValues(alpha: isDark ? 0.14 : 0.08),
                  base,
                ),
                Color.alphaBlend(
                  NeximColors.azure.withValues(alpha: isDark ? 0.10 : 0.05),
                  base,
                ),
                Color.alphaBlend(
                  NeximColors.violet.withValues(alpha: isDark ? 0.16 : 0.08),
                  base,
                ),
              ]
            : isDark
            ? const [Color(0xFF151E3C), NeximColors.voidRaised, Color(0xFF0E142B)]
            : const [Colors.white, Colors.white, Color(0xFFF8FAFF)],
      ),
      borderRadius: BorderRadius.circular(NeximRadii.lg),
      border: Border.all(
        color: enabled
            ? Colors.transparent
            : (isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : NeximColors.lightLine),
        width: 1,
      ),
      boxShadow: [
        if (enabled)
          BoxShadow(
            color: NeximColors.azure.withValues(alpha: isDark ? 0.28 : 0.16),
            blurRadius: 24,
            spreadRadius: -6,
            offset: const Offset(0, 8),
          )
        else
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.04),
            blurRadius: 16,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
      ],
    );
  }

  static BoxDecoration bannerDecoration(BuildContext context) {
    final theme = Theme.of(context);
    if (AppSettings().themeType == AppThemeType.stock) {
      // MD3: Filled container, no border
      return BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.transparent, width: 0),
      );
    }

    // Nexim
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          NeximColors.cyan.withValues(alpha: 0.10),
          NeximColors.violet.withValues(alpha: 0.10),
        ],
      ),
      borderRadius: BorderRadius.circular(NeximRadii.md),
      border: Border.all(
        color: theme.colorScheme.primary.withValues(alpha: 0.22),
      ),
    );
  }

  static BoxDecoration badgeDecoration(BuildContext context, Color baseColor) {
    if (AppSettings().themeType == AppThemeType.stock) {
      // MD3: Tonal container, no border (like FilterChip/AssistChip)
      return BoxDecoration(
        color: baseColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.transparent, width: 0),
      );
    }

    // Nexim
    return BoxDecoration(
      color: baseColor.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: baseColor.withValues(alpha: 0.35), width: 0.8),
    );
  }

  static TextStyle badgeTextStyle(BuildContext context, Color baseColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: isDark ? baseColor : Color.lerp(baseColor, Colors.black, 0.4),
    );
  }

  static Color bluetoothIconColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.blue[300]!
      : Colors.blue[600]!;

  static Color simCardIconColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.green[300]!
      : Colors.green[600]!;

  static Color smdpAddress(BuildContext context) {
    if (AppSettings().themeType == AppThemeType.stock) {
      return Theme.of(context).colorScheme.onSurface;
    }
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF60A5FA) // Blue 400
        : const Color(0xFF2563EB); // Blue 600
  }

  static Color matchingId(BuildContext context) {
    if (AppSettings().themeType == AppThemeType.stock) {
      return Theme.of(context).colorScheme.onSurface;
    }
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF4ADE80) // Green 400
        : const Color(0xFF16A34A); // Green 600
  }

  static Color smdpOid(BuildContext context) {
    if (AppSettings().themeType == AppThemeType.stock) {
      return Theme.of(context).colorScheme.onSurface;
    }
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2DD4BF) // Teal 400
        : const Color(0xFF0D9488); // Teal 600
  }

  static Color confirmationCode(BuildContext context) {
    if (AppSettings().themeType == AppThemeType.stock) {
      return Theme.of(context).colorScheme.onSurface;
    }
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFFB923C) // Orange 400
        : const Color(0xFFEA580C); // Orange 600
  }

  static TextStyle defaultFont({
    TextStyle? textStyle,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.googleSans(
      textStyle: textStyle,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextTheme defaultFontTextTheme(TextTheme base) {
    return GoogleFonts.googleSansTextTheme(base);
  }

  static TextStyle mono([TextStyle? base]) =>
      GoogleFonts.ibmPlexMono(textStyle: base);
}
