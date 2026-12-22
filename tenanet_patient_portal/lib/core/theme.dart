import 'package:flutter/material.dart';

/// Color tokens — mirror the Tailwind `light-*` / `warning-*` / `info-*`
/// palette from the HTML design.
class AppColors {
  // Semantic
  static const accent = Color(0xFFD1533D);
  static const success = Color(0xFF146B45);
  static const onSuccess = Color(0xFFFFFFFF);
  static const successContainer = Color(0xFFD3F2E1);
  static const onSuccessContainer = Color(0xFF093B24);
  static const warning = Color(0xFF945200);
  static const onWarning = Color(0xFFFFFFFF);
  static const warningContainer = Color(0xFFFFE5C2);
  static const onWarningContainer = Color(0xFF4D2800);
  static const info = Color(0xFF1E4B8F);
  static const onInfo = Color(0xFFFFFFFF);
  static const infoContainer = Color(0xFFD7E2FF);
  static const onInfoContainer = Color(0xFF001A40);

  // Light scheme
  static const lightPrimary = Color(0xFF003472);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFF1E4B8F);
  static const lightOnPrimaryContainer = Color(0xFFFFFFFF);
  static const lightSecondary = Color(0xFFA93623);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFFFFDAD3);
  static const lightOnSecondaryContainer = Color(0xFF6F0A00);
  static const lightTertiary = Color(0xFF582900);
  static const lightOnTertiary = Color(0xFFFFFFFF);
  static const lightTertiaryContainer = Color(0xFFFFDCC6);
  static const lightOnTertiaryContainer = Color(0xFF301400);
  static const lightError = Color(0xFFBA1A1A);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF93000A);

  static const lightBackground = Color(0xFFFBF9F6);
  static const lightOnBackground = Color(0xFF1B1C1A);
  static const lightSurface = Color(0xFFFBF9F6);
  static const lightSurfaceDim = Color(0xFFDBDAD7);
  static const lightSurfaceBright = Color(0xFFFBF9F6);
  static const lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const lightSurfaceContainerLow = Color(0xFFF5F3F0);
  static const lightSurfaceContainer = Color(0xFFEFEEEB);
  static const lightSurfaceContainerHigh = Color(0xFFEAE8E5);
  static const lightSurfaceContainerHighest = Color(0xFFE4E2DF);
  static const lightOnSurface = Color(0xFF1B1C1A);
  static const lightSurfaceVariant = Color(0xFFDFE2EE);
  static const lightOnSurfaceVariant = Color(0xFF434751);
  static const lightOutline = Color(0xFF737782);
  static const lightOutlineVariant = Color(0xFFC3C6D2);
  static const lightInverseSurface = Color(0xFF30312F);
  static const lightInverseOnSurface = Color(0xFFF2F0ED);
  static const lightInversePrimary = Color(0xFFACC7FF);
}

/// Text styles — mirror the Tailwind fontSize scale.
class AppTextStyles {
  static const displayLg = TextStyle(
    fontFamily: 'Outfit',
    fontWeight: FontWeight.w700,
    fontSize: 40,
    height: 48 / 40,
    letterSpacing: -0.5,
  );

  static const headlineLg = TextStyle(
    fontFamily: 'Outfit',
    fontWeight: FontWeight.w600,
    fontSize: 28,
    height: 36 / 28,
    letterSpacing: -0.2,
  );

  static const headlineMd = TextStyle(
    fontFamily: 'Outfit',
    fontWeight: FontWeight.w600,
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: -0.1,
  );

  static const titleLg = TextStyle(
    fontFamily: 'Outfit',
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 24 / 18,
  );

  static const titleMd = TextStyle(
    fontFamily: 'Outfit',
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 22 / 16,
  );

  static const bodyLg = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 24 / 16,
  );

  static const bodyMd = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
  );

  static const bodySm = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.1,
  );

  static const labelLg = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static const labelMd = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.2,
  );

  static const labelSm = TextStyle(
    fontFamily: 'Public Sans',
    fontWeight: FontWeight.w600,
    fontSize: 11,
    height: 14 / 11,
    letterSpacing: 0.3,
  );

  static const monoMd = TextStyle(
    fontFamily: 'Fira Code',
    fontWeight: FontWeight.w500,
    fontSize: 13,
    height: 18 / 13,
  );

  static const monoSm = TextStyle(
    fontFamily: 'Fira Code',
    fontWeight: FontWeight.w500,
    fontSize: 11,
    height: 16 / 11,
  );
}

/// Builds the app's [ThemeData] from the tokens above.
ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.lightPrimary,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppColors.lightPrimary,
    onPrimary: AppColors.lightOnPrimary,
    secondary: AppColors.lightSecondary,
    onSecondary: AppColors.lightOnSecondary,
    error: AppColors.lightError,
    onError: AppColors.lightOnError,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightOnSurface,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.lightSurfaceDim,
    fontFamily: 'Public Sans',
    textTheme: const TextTheme(
      bodyLarge: AppTextStyles.bodyLg,
      bodyMedium: AppTextStyles.bodyMd,
      bodySmall: AppTextStyles.bodySm,
      titleLarge: AppTextStyles.titleLg,
      titleMedium: AppTextStyles.titleMd,
      headlineMedium: AppTextStyles.headlineMd,
      headlineLarge: AppTextStyles.headlineLg,
      labelLarge: AppTextStyles.labelLg,
      labelMedium: AppTextStyles.labelMd,
      labelSmall: AppTextStyles.labelSm,
    ),
    splashFactory: InkSparkle.splashFactory,
  );
}
