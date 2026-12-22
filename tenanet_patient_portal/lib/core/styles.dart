import 'package:flutter/material.dart';
import 'theme.dart';

/// Semantic text presets.
///
/// Use these at call sites, e.g. `Text('Title', style: AppText.sectionTitle)`
/// rather than `AppTextStyles.titleMd.copyWith(color: ...)`.
class AppText {
  static TextStyle get heading =>
      AppTextStyles.headlineMd.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get sectionTitle =>
      AppTextStyles.titleMd.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get cardTitle =>
      AppTextStyles.titleMd.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get cardTitleLg =>
      AppTextStyles.titleLg.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get body =>
      AppTextStyles.bodyMd.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get bodyMuted =>
      AppTextStyles.bodyMd.copyWith(color: AppColors.lightOnSurfaceVariant);

  static TextStyle get caption =>
      AppTextStyles.bodySm.copyWith(color: AppColors.lightOnSurfaceVariant);

  static TextStyle get captionOnPrimary =>
      AppTextStyles.bodySm.copyWith(color: AppColors.lightOnPrimary);

  static TextStyle get label =>
      AppTextStyles.labelMd.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get labelMuted =>
      AppTextStyles.labelMd.copyWith(color: AppColors.lightOnSurfaceVariant);

  static TextStyle get labelPrimary =>
      AppTextStyles.labelMd.copyWith(color: AppColors.lightPrimary);

  static TextStyle get labelSm =>
      AppTextStyles.labelSm.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get labelSmMuted =>
      AppTextStyles.labelSm.copyWith(color: AppColors.lightOnSurfaceVariant);

  static TextStyle get mono =>
      AppTextStyles.monoSm.copyWith(color: AppColors.lightOnSurface);

  static TextStyle get monoPrimary =>
      AppTextStyles.monoSm.copyWith(color: AppColors.lightPrimary);

  static TextStyle get monoMuted =>
      AppTextStyles.monoSm.copyWith(color: AppColors.lightOnSurfaceVariant);

  static TextStyle get monoMd =>
      AppTextStyles.monoMd.copyWith(color: AppColors.lightOnSurface);
}

/// Semantic surface decorations — card, muted inner row, banners.
class AppSurface {
  static BoxDecoration get card => BoxDecoration(
        color: AppColors.lightSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightOutlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      );

  static BoxDecoration get muted => BoxDecoration(
        color: AppColors.lightSurfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      );

  static BoxDecoration get neutral => BoxDecoration(
        color: AppColors.lightSurfaceContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lightOutlineVariant),
      );

  static BoxDecoration get info => BoxDecoration(
        color: AppColors.infoContainer,
        borderRadius: BorderRadius.circular(8),
      );

  static BoxDecoration get warning => BoxDecoration(
        color: AppColors.warningContainer,
        borderRadius: BorderRadius.circular(8),
      );
}

/// Spacing constants — mirror the Tailwind gutter scale.
class Gap {
  static const xs = SizedBox(height: 4);
  static const sm = SizedBox(height: 8);
  static const md = SizedBox(height: 12);
  static const lg = SizedBox(height: 16);
  static const xl = SizedBox(height: 20);

  static const hXs = SizedBox(width: 4);
  static const hSm = SizedBox(width: 8);
  static const hMd = SizedBox(width: 12);
  static const hLg = SizedBox(width: 16);
}
