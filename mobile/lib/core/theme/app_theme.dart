import 'package:material_ui/material_ui.dart';

class PackSureColors {
  static const Color navy900 = Color(0xFF0E1F36);
  static const Color navy800 = Color(0xFF142B4A);
  static const Color navy700 = Color(0xFF1D3B63);
  static const Color navy100 = Color(0xFFE6ECF4);
  static const Color navy50 = Color(0xFFF2F5F9);

  static const Color teal700 = Color(0xFF0E6E68);
  static const Color teal600 = Color(0xFF138A83);
  static const Color teal100 = Color(0xFFE3F4F3);

  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  static const Color success = Color(0xFF16865B);
  static const Color warning = Color(0xFFD99A25);
  static const Color danger = Color(0xFFC84B4B);
}

class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: PackSureColors.navy800,
      primary: PackSureColors.navy800,
      secondary: PackSureColors.teal600,
      surface: PackSureColors.surface,
      error: PackSureColors.danger,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: PackSureColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: PackSureColors.navy800,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: PackSureColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: PackSureColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: const BorderSide(color: PackSureColors.border),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: PackSureColors.surface,
        indicatorColor: PackSureColors.teal100,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? PackSureColors.navy800
                : PackSureColors.textMuted,
          );
        }),
      ),
    );
  }
}
