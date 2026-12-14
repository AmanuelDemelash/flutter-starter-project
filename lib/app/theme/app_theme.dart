import 'package:flutter/material.dart';
import 'package:flutter_starter_app/app/theme/app_theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';

/// AppTheme provides light and dark theme configurations with Material 3 support
/// Generated with Flutter Theme Generator - Clean, modular, and maintainable
///
/// Features:
/// ✅ Uses AppThemeConstants for consistent design tokens
/// ✅ Modular structure with separate theme components
/// ✅ Material 3 compliant color schemes
/// ✅ Support for 6 contrast modes (light, dark, medium/high contrast variants)
/// ✅ Production-ready with proper type declarations
class AppTheme {
  AppTheme._(); // Private constructor to prevent instantiation

  // ═══════════════════════════════════════════════════════════════════════════════
  // 🎨 PUBLIC THEME GETTERS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Light theme configuration
  static ThemeData get lightTheme => theme(lightScheme());

  /// Dark theme configuration
  static ThemeData get darkTheme => theme(darkScheme());

  /// Light medium contrast theme
  static ThemeData get lightMediumContrast =>
      theme(lightMediumContrastScheme());

  /// Light high contrast theme
  static ThemeData get lightHighContrast => theme(lightHighContrastScheme());

  /// Dark medium contrast theme
  static ThemeData get darkMediumContrast => theme(darkMediumContrastScheme());

  /// Dark high contrast theme
  static ThemeData get darkHighContrast => theme(darkHighContrastScheme());

  // ═══════════════════════════════════════════════════════════════════════════════
  // 🌈 COLOR SCHEMES - Material 3 compliant
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Light color scheme
  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF047857),
      surfaceTint: Color(0xFF047857),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFD1FAE5),
      onPrimaryContainer: Color(0xFF064E3B),
      secondary: Color(0xFF0F766E),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFCCFBF1),
      onSecondaryContainer: Color(0xFF115E59),
      tertiary: Color(0xFF0284C7),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFE0F2FE),
      onTertiaryContainer: Color(0xFF0369A1),
      error: Color(0xFFDC2626),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFEE2E2),
      onErrorContainer: Color(0xFF991B1B),
      surface: Color(0xFFF8FAFC),
      onSurface: Color(0xFF0F172A),
      onSurfaceVariant: Color(0xFF475569),
      outline: Color(0xFF94A3B8),
      outlineVariant: Color(0xFFE2E8F0),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF1E293B),
      onInverseSurface: Color(0xFFF8FAFC),
      inversePrimary: Color(0xFF34D399),
      primaryFixed: Color(0xFFD1FAE5),
      onPrimaryFixed: Color(0xFF064E3B),
      primaryFixedDim: Color(0xFFA7F3D0),
      onPrimaryFixedVariant: Color(0xFF047857),
      secondaryFixed: Color(0xFFCCFBF1),
      onSecondaryFixed: Color(0xFF115E59),
      secondaryFixedDim: Color(0xFF99F6E4),
      onSecondaryFixedVariant: Color(0xFF0F766E),
      tertiaryFixed: Color(0xFFE0F2FE),
      onTertiaryFixed: Color(0xFF0369A1),
      tertiaryFixedDim: Color(0xFFBAE6FD),
      onTertiaryFixedVariant: Color(0xFF0284C7),
      surfaceDim: Color(0xFFE2E8F0),
      surfaceBright: Color(0xFFFFFFFF),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFF1F5F9),
      surfaceContainer: Color(0xFFE8EEF5),
      surfaceContainerHigh: Color(0xFFDFE6F0),
      surfaceContainerHighest: Color(0xFFD5DFEC),
    );
  }

  /// Dark color scheme
  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF047857),
      surfaceTint: Color(0xFF047857),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF065F46),
      onPrimaryContainer: Color(0xFFA7F3D0),
      secondary: Color(0xFF2DD4BF),
      onSecondary: Color(0xFF042F2E),
      secondaryContainer: Color(0xFF115E59),
      onSecondaryContainer: Color(0xFF99F6E4),
      tertiary: Color(0xFF38BDF8),
      onTertiary: Color(0xFF082F49),
      tertiaryContainer: Color(0xFF075985),
      onTertiaryContainer: Color(0xFFBAE6FD),
      error: Color(0xFFF87171),
      onError: Color(0xFF450A0A),
      errorContainer: Color(0xFF991B1B),
      onErrorContainer: Color(0xFFFEE2E2),
      surface: Color(0xFF0B0F17),
      onSurface: Color(0xFFF8FAFC),
      onSurfaceVariant: Color(0xFF94A3B8),
      outline: Color(0xFF64748B),
      outlineVariant: Color(0xFF334155),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFF8FAFC),
      onInverseSurface: Color(0xFF0F172A),
      inversePrimary: Color(0xFF047857),
      primaryFixed: Color(0xFFD1FAE5),
      onPrimaryFixed: Color(0xFF064E3B),
      primaryFixedDim: Color(0xFFA7F3D0),
      onPrimaryFixedVariant: Color(0xFF047857),
      secondaryFixed: Color(0xFFCCFBF1),
      onSecondaryFixed: Color(0xFF115E59),
      secondaryFixedDim: Color(0xFF99F6E4),
      onSecondaryFixedVariant: Color(0xFF0F766E),
      tertiaryFixed: Color(0xFFE0F2FE),
      onTertiaryFixed: Color(0xFF0369A1),
      tertiaryFixedDim: Color(0xFFBAE6FD),
      onTertiaryFixedVariant: Color(0xFF0284C7),
      surfaceDim: Color(0xFF0B0F17),
      surfaceBright: Color(0xFF242F40),
      surfaceContainerLowest: Color(0xFF06090E),
      surfaceContainerLow: Color(0xFF111827),
      surfaceContainer: Color(0xFF162031),
      surfaceContainerHigh: Color(0xFF1E293B),
      surfaceContainerHighest: Color(0xFF293548),
    );
  }

  /// Light medium contrast color scheme
  static ColorScheme lightMediumContrastScheme() {
    return lightScheme().copyWith(
      primary: const Color(0xFF065625),
      surface: const Color(0xFFF1F5F9),
    );
  }

  /// Light high contrast color scheme
  static ColorScheme lightHighContrastScheme() {
    return lightScheme().copyWith(
      primary: const Color(0xFF02441E),
      surface: const Color(0xFFFFFFFF),
      outline: const Color(0xFF000000),
    );
  }

  /// Dark medium contrast color scheme
  static ColorScheme darkMediumContrastScheme() {
    return darkScheme().copyWith(
      primary: const Color(0xFF4ADE80),
      surface: const Color(0xFF0F172A),
    );
  }

  /// Dark high contrast color scheme
  static ColorScheme darkHighContrastScheme() {
    return darkScheme().copyWith(
      primary: const Color(0xFF86EFAC),
      surface: const Color(0xFF020617),
      outline: const Color(0xFFFFFFFF),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // 🎯 MAIN THEME BUILDER - Clean and modular structure
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Main theme function that combines all theme components
  /// Uses clean, modular structure with proper AppThemeConstants integration
  static ThemeData theme(ColorScheme colorScheme) {
    final fallbackFamily = GoogleFonts.notoSansEthiopic().fontFamily;
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      fontFamilyFallback: fallbackFamily != null ? [fallbackFamily] : null,
      textTheme: GoogleFonts.plusJakartaSansTextTheme(_textTheme),
      appBarTheme: colorScheme.brightness == Brightness.light
          ? _lightAppBarTheme
          : _darkAppBarTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      textButtonTheme: _textButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      inputDecorationTheme: _inputDecorationTheme(colorScheme),
      cardTheme: _cardTheme,
      chipTheme: _chipTheme,
      progressIndicatorTheme: _progressIndicatorTheme,
      dividerTheme: _dividerTheme,
      bottomNavigationBarTheme: _bottomNavigationBarTheme(colorScheme),
      tabBarTheme: _tabBarTheme,
      switchTheme: _switchTheme(colorScheme),
      checkboxTheme: _checkboxTheme,
      radioTheme: _radioTheme,
      sliderTheme: _sliderTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // 🎨 THEME COMPONENTS - All using AppThemeConstants for consistency
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Text theme using AppThemeConstants for consistent font sizes
  static TextTheme get _textTheme => TextTheme(
        displayLarge: TextStyle(
          fontSize: AppThemeConstants.fontSizeDisplayLarge,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          height: 1.1228070175438596,
        ),
        displayMedium: TextStyle(
          fontSize: AppThemeConstants.fontSizeDisplayMedium,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.1555555555555554,
        ),
        displaySmall: TextStyle(
          fontSize: AppThemeConstants.fontSizeDisplaySmall,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.2222222222222223,
        ),
        headlineLarge: TextStyle(
          fontSize: AppThemeConstants.fontSizeHeadlineLarge,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.25,
        ),
        headlineMedium: TextStyle(
          fontSize: AppThemeConstants.fontSizeHeadlineMedium,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.2857142857142858,
        ),
        headlineSmall: TextStyle(
          fontSize: AppThemeConstants.fontSizeHeadlineSmall,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.3333333333333333,
        ),
        titleLarge: TextStyle(
          fontSize: AppThemeConstants.fontSizeTitleLarge,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.2727272727272727,
        ),
        titleMedium: TextStyle(
          fontSize: AppThemeConstants.fontSizeTitleMedium,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          height: 1.5,
        ),
        titleSmall: TextStyle(
          fontSize: AppThemeConstants.fontSizeTitleSmall,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.4285714285714286,
        ),
        labelLarge: TextStyle(
          fontSize: AppThemeConstants.fontSizeLabelLarge,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.4285714285714286,
        ),
        labelMedium: TextStyle(
          fontSize: AppThemeConstants.fontSizeLabelMedium,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.3333333333333333,
        ),
        labelSmall: TextStyle(
          fontSize: AppThemeConstants.fontSizeLabelSmall,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.4545454545454546,
        ),
        bodyLarge: TextStyle(
          fontSize: AppThemeConstants.fontSizeBodyLarge,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.15,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: AppThemeConstants.fontSizeBodyMedium,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          height: 1.4285714285714286,
        ),
        bodySmall: TextStyle(
          fontSize: AppThemeConstants.fontSizeBodySmall,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          height: 1.3333333333333333,
        ),
      );

  /// Elevated button theme
  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppThemeConstants.elevationLevel2,
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeConstants.spacingLG,
            vertical: AppThemeConstants.spacingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
          ),
        ),
      );

  /// Text button theme
  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeConstants.spacingLG,
            vertical: AppThemeConstants.spacingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
          ),
        ),
      );

  /// Outlined button theme
  static OutlinedButtonThemeData get _outlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeConstants.spacingLG,
            vertical: AppThemeConstants.spacingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
          ),
        ),
      );

  /// Input decoration theme
  static InputDecorationTheme _inputDecorationTheme(ColorScheme colorScheme) {
    final isDark = colorScheme.brightness == Brightness.dark;
    final defaultBorderSide = BorderSide(
      color: isDark ? colorScheme.outlineVariant : const Color(0xFFE5E7EB),
      width: 0.5,
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: isDark ? colorScheme.surfaceContainer : Colors.white,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppThemeConstants.spacingMD,
        vertical: AppThemeConstants.spacingSM,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
        borderSide: defaultBorderSide,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
        borderSide: defaultBorderSide,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
        borderSide: BorderSide(
          color: colorScheme.primary,
          width: AppThemeConstants.borderWidthMedium,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppThemeConstants.radiusMD),
      ),
    );
  }

  /// App bar theme for light mode
  static AppBarTheme get _lightAppBarTheme => AppBarTheme(
        elevation: AppThemeConstants.elevationLevel0,
        centerTitle: false,
        backgroundColor: const Color(0xFFFFFFFF),
        titleSpacing: AppThemeConstants.spacingMD,
        scrolledUnderElevation: AppThemeConstants.elevationLevel0,
      );

  /// App bar theme for dark mode
  static AppBarTheme get _darkAppBarTheme => AppBarTheme(
        elevation: AppThemeConstants.elevationLevel0,
        centerTitle: false,
        titleSpacing: AppThemeConstants.spacingMD,
        scrolledUnderElevation: AppThemeConstants.elevationLevel0,
      );

  /// Card theme
  static CardThemeData get _cardTheme => CardThemeData(
        elevation: AppThemeConstants.elevationLevel1,
        margin: EdgeInsets.all(AppThemeConstants.spacingSM),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeConstants.radiusLG),
        ),
      );

  /// Chip theme
  static ChipThemeData get _chipTheme => ChipThemeData(
        padding: EdgeInsets.symmetric(
          horizontal: AppThemeConstants.spacingMD,
          vertical: AppThemeConstants.spacingSM,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeConstants.radiusFull),
        ),
      );

  /// Progress indicator theme
  static const ProgressIndicatorThemeData _progressIndicatorTheme =
      ProgressIndicatorThemeData();

  /// Divider theme
  static DividerThemeData get _dividerTheme => DividerThemeData(
        thickness: AppThemeConstants.borderWidthThin,
        space: AppThemeConstants.spacingMD,
      );

  /// Bottom navigation bar theme
  static BottomNavigationBarThemeData _bottomNavigationBarTheme(
    ColorScheme colorScheme,
  ) {
    final isDark = colorScheme.brightness == Brightness.dark;
    return BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      elevation: AppThemeConstants.elevationLevel4,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: isDark
          ? colorScheme.onSurface.withValues(alpha: 0.6)
          : const Color(0xFF9CA3AF),
      backgroundColor: isDark ? colorScheme.surfaceContainer : Colors.white,
    );
  }

  /// Tab bar theme
  static TabBarThemeData get _tabBarTheme => TabBarThemeData(
        labelPadding: EdgeInsets.symmetric(
          horizontal: AppThemeConstants.spacingMD,
          vertical: AppThemeConstants.spacingSM,
        ),
      );

  /// Switch theme
  static SwitchThemeData _switchTheme(ColorScheme colorScheme) =>
      SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return null;
        }),
      );

  /// Checkbox theme
  static CheckboxThemeData get _checkboxTheme => CheckboxThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeConstants.radiusXS),
        ),
      );

  /// Radio theme
  static const RadioThemeData _radioTheme = RadioThemeData();

  /// Slider theme
  static const SliderThemeData _sliderTheme = SliderThemeData();
}

/// Custom theme colors extension for additional brand colors
extension CustomColors on ColorScheme {
  /// Success color for positive actions and states
  Color get success => const Color(0xFF2E7D32);

  /// Warning color for caution states
  Color get warning => const Color(0xFFF57C00);

  /// Info color for informational states
  Color get info => const Color(0xFF1976D2);
}
