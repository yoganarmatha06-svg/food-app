import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// Material 3 theme configuration for Hungry Red.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final materialTextTheme = ThemeData.light(useMaterial3: true).textTheme;
    final baseTextTheme = TextTheme(
      displayLarge: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.displayLarge,
      ),
      displayMedium: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.displayMedium,
      ),
      displaySmall: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.displaySmall,
      ),
      headlineLarge: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.headlineLarge,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.headlineMedium,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.headlineSmall,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.titleLarge,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.titleMedium,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.titleSmall,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.bodyLarge,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.bodyMedium,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.bodySmall,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.labelLarge,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.labelMedium,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        textStyle: materialTextTheme.labelSmall,
      ),
    );

    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.lightBackground,
      onPrimaryContainer: AppColors.darkPrimary,
      secondary: AppColors.darkPrimary,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.lightBackground,
      onSecondaryContainer: AppColors.primaryText,
      tertiary: AppColors.warning,
      onTertiary: AppColors.white,
      error: AppColors.nonVegRed,
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.primaryText,
      surfaceContainerHighest: AppColors.scaffoldBackground,
      onSurfaceVariant: AppColors.secondaryText,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffoldBackground,
      textTheme: baseTextTheme.copyWith(
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: baseTextTheme.titleSmall?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: AppColors.primaryText,
          height: 1.5,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText,
          height: 1.45,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          color: AppColors.secondaryText,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryText,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: AppColors.white,
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
          textStyle: baseTextTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: baseTextTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText,
        ),
        labelStyle: baseTextTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.nonVegRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.nonVegRed, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
      ),
    );
  }
}
