import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';

/// Application-wide Material theme embodying BLOKOO's luxury royal gold aesthetic.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.emeraldGreen,
      brightness: Brightness.light,
      primary: AppColors.emeraldGreen,
      onPrimary: AppColors.marbleSurface,
      secondary: AppColors.primaryGold,
      onSecondary: AppColors.darkText,
      surface: AppColors.marbleSurface,
      onSurface: AppColors.darkText,
      error: AppColors.errorRuby,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontFamily: 'serif',
          fontSize: 30,
          fontWeight: FontWeight.w700,
          letterSpacing: 3.5,
          color: AppColors.darkGold,
        ),
        titleMedium: TextStyle(
          fontFamily: 'serif',
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: AppColors.darkGold,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.mutedText,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: AppColors.darkText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGold,
          foregroundColor: AppColors.darkText,
          minimumSize: const Size(0, AppDimensions.buttonMinHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
            side: const BorderSide(
              color: AppColors.darkGold,
              width: AppDimensions.thinBorderWidth,
            ),
          ),
          elevation: 2,
        ),
      ),
    );
  }
}
