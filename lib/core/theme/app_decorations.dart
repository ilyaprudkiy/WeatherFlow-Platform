import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_radius.dart';
import 'app_shadows.dart';

abstract final class AppDecorations {
  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static BoxDecoration card(
    BuildContext context, {
    Color? color,
    double radius = AppRadius.lg,
  }) {
    final dark = _isDark(context);
    return BoxDecoration(
      color: color ?? (dark ? AppColors.surfaceDark : AppColors.surface),
      borderRadius: BorderRadius.circular(radius),
      boxShadow: AppShadows.card(alpha: dark ? 0.35 : 0.12),
      border: dark
          ? Border.all(color: AppColors.dividerDark.withValues(alpha: 0.8))
          : null,
    );
  }

  static BoxDecoration forecastListCard(BuildContext context) {
    final dark = _isDark(context);
    return BoxDecoration(
      color: dark
          ? AppColors.forecastBackgroundDark
          : AppColors.forecastBackground,
      borderRadius: BorderRadius.circular(AppRadius.xxl),
      border: Border.all(
        color: dark ? AppColors.forecastBorderDark : AppColors.forecastBorder,
      ),
      boxShadow: AppShadows.card(alpha: dark ? 0.25 : 0.05),
    );
  }

  static BoxDecoration weatherMetricsCard = BoxDecoration(
    color: AppColors.weatherSlateWithAlpha(0.95),
    borderRadius: BorderRadius.circular(AppRadius.md),
    border: Border.all(color: AppColors.weatherSlateWithAlpha(0.65)),
  );

  static BoxDecoration iconCircleButton = BoxDecoration(
    color: AppColors.weatherSlateWithAlpha(0.65),
    shape: BoxShape.circle,
  );
}
