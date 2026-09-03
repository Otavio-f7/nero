import 'package:flutter/material.dart';

class AppColors {
  // Rampa neutra
  static const primary      = Color(0xFF212121); // fg-1 · texto principal
  static const secondary    = Color(0xFF424242); // fg-2 · texto secundário
  static const tertiary     = Color(0xFF616161); // fg-3 · texto terciário
  static const placeholder  = Color(0xFF9E9E9E); // fg-muted · hint
  static const disabled     = Color(0xFFBDBDBD); // fg-disabled
  static const border       = Color(0xFFE0E0E0); // border · hairline
  static const divider      = Color(0xFFF0F0F0); // border-soft · divider
  static const background   = Color(0xFFF5F5F5); // bg-app
  static const surface      = Color(0xFFFFFFFF); // bg-surface

  // Semânticas
  static const positive     = Color(0xFF212121); // entrada (sem cor verde no design)
  static const negative     = Color(0xFF424242); // saída
}

class AppTextStyles {
  // AppBar
  static const appBarTitle  = TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary);

  // Corpo
  static const bodyLarge    = TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.primary);
  static const bodyMedium   = TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.secondary);
  static const bodySmall    = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.tertiary);

  // Transaction item
  static const txTitle      = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.primary);
  static const txDate       = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.placeholder);
  static const txAmount     = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.secondary, fontFeatures: [FontFeature.tabularFigures()]);

  // Labels
  static const label        = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.secondary);
  static const labelSmall   = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.placeholder);
  static const sectionTitle = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary);
}

class CustomThemeData {
  static ThemeData get light => ThemeData(
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.light(
      surface: AppColors.surface,
      onSurface: AppColors.primary,
      outline: AppColors.border,
    ),
    dividerColor: AppColors.divider,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.primary,
      elevation: 0,
      titleTextStyle: AppTextStyles.appBarTitle,
    ),
    textTheme: TextTheme(
      bodyLarge:  AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      bodySmall:  AppTextStyles.bodySmall,
    ),
  );
}