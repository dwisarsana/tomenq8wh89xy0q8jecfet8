import 'package:flutter/material.dart';
import 'tome_colors.dart';
import 'tome_text_styles.dart';

class TomeTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: TomeColors.electricAzure,
      scaffoldBackgroundColor: TomeColors.midnightGraphite,
      colorScheme: const ColorScheme.dark(
        primary: TomeColors.electricAzure,
        secondary: TomeColors.auroraViolet,
        surface: TomeColors.obsidianGlass,
        error: TomeColors.errorRed,
      ),
      fontFamily: 'Inter', // Default fallback
      textTheme: TextTheme(
        displayLarge: TomeTextStyles.displayLarge,
        displayMedium: TomeTextStyles.displayMedium,
        headlineMedium: TomeTextStyles.headline,
        bodyLarge: TomeTextStyles.bodyLarge,
        bodyMedium: TomeTextStyles.bodyMedium,
      ),
      useMaterial3: true,
    );
  }
}
