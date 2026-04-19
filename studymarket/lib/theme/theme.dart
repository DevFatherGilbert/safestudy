import 'package:flutter/material.dart';

/// Material 3 theme: **primary green**, **secondary amber** (StudySafe commerce + learning).
class AppTheme {
  /// Primary brand — instructional green.
  static const Color brandGreen = Color(0xFF2E7D32);
  static const Color brandGreenDark = Color(0xFF1B5E20);
  static const Color secondaryAmber = Color(0xFFFFB300);
  static const Color secondaryAmberOn = Color(0xFF1F2937);

  /// Kept for older widgets that still reference “blue” symbol names (now green tones).
  static const Color primaryBlue = brandGreen;
  static const Color primaryBlueDeep = brandGreenDark;
  static const Color limeAccent = Color(0xFFBEF264);
  static const Color screenBackground = Color(0xFFF1F8F4);
  static const Color goldBadge = Color(0xFFC4A35A);

  static ThemeData get lightTheme {
    final base = ColorScheme(
      brightness: Brightness.light,
      primary: brandGreen,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFC8E6C9),
      onPrimaryContainer: const Color(0xFF1B3B1D),
      secondary: secondaryAmber,
      onSecondary: secondaryAmberOn,
      secondaryContainer: const Color(0xFFFFE082),
      onSecondaryContainer: const Color(0xFF3E2E00),
      tertiary: const Color(0xFF0277BD),
      onTertiary: Colors.white,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: Colors.white,
      onSurface: const Color(0xFF111827),
      surfaceContainerHighest: const Color(0xFFE5E7EB),
      onSurfaceVariant: const Color(0xFF6B7280),
      outline: const Color(0xFF9CA3AF),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: base,
      scaffoldBackgroundColor: screenBackground,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFF111827),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        shadowColor: Colors.black26,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFE5E7EB),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: brandGreen.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: selected ? brandGreen : const Color(0xFF6B7280),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? brandGreen : const Color(0xFF6B7280),
            size: 24,
          );
        }),
      ),
    );
  }
}
