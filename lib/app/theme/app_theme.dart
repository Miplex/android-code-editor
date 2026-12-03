import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryDark = Color(0xFF007ACC);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color editorBgDark = Color(0xFF1E1E1E);
  static const Color panelBgDark = Color(0xFF252526);
  static const Color textDark = Color(0xFFD4D4D4);
  static const Color textMutedDark = Color(0xFF858585);
  static const Color borderDark = Color(0xFF333333);

  static const Color primaryLight = Color(0xFF005FB8);
  static const Color surfaceLight = Color(0xFFF3F3F3);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color editorBgLight = Color(0xFFFFFFFF);
  static const Color panelLight = Color(0xFFE8E8E8);
  static const Color textLight = Color(0xFF333333);
  static const Color textMutedLight = Color(0xFF666666);
  static const Color borderLight = Color(0xFFDDDDDD);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryDark,
        surface: surfaceDark,
        onSurface: textDark,
      ),
      scaffoldBackgroundColor: backgroundDark,
      canvasColor: surfaceDark,
      cardColor: panelBgDark,
      dividerColor: borderDark,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: textDark),
        bodyMedium: TextStyle(color: textDark),
        bodySmall: TextStyle(color: textMutedDark),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceDark,
        foregroundColor: textDark,
        elevation: 0,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primaryLight,
        surface: surfaceLight,
        onSurface: textLight,
      ),
      scaffoldBackgroundColor: backgroundLight,
      canvasColor: surfaceLight,
      cardColor: panelLight,
      dividerColor: borderLight,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: textLight),
        bodyMedium: TextStyle(color: textLight),
        bodySmall: TextStyle(color: textMutedLight),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceLight,
        foregroundColor: textLight,
        elevation: 0,
      ),
    );
  }
}
