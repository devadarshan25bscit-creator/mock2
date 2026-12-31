import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

enum AppIconBadgeTone { primary, secondary, success, info, warning }

/// Rounded icon container with accessible soft-tinted background and crisp icon.
class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    required this.icon,
    this.tone = AppIconBadgeTone.primary,
    this.size = 42,
    this.iconSize = 22,
    this.isCircular = false,
    super.key,
  });

  final IconData icon;
  final AppIconBadgeTone tone;
  final double size;
  final double iconSize;
  final bool isCircular;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (bg, fg) = _resolveColors(isDark);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircular ? null : AppRadii.badge,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: fg),
    );
  }

  (Color, Color) _resolveColors(bool isDark) {
    return switch (tone) {
      AppIconBadgeTone.primary => (
          isDark ? AppColors.blueTintDark : AppColors.blueTintLight,
          isDark ? AppColors.brandBlueLight : AppColors.brandBlue,
        ),
      AppIconBadgeTone.secondary => (
          isDark ? AppColors.indigoTintDark : AppColors.indigoTintLight,
          isDark ? AppColors.brandIndigoLight : AppColors.brandIndigo,
        ),
      AppIconBadgeTone.success => (
          isDark ? AppColors.successTintDark : AppColors.successTintLight,
          isDark ? AppColors.successDark : AppColors.success,
        ),
      AppIconBadgeTone.info => (
          isDark ? AppColors.infoTintDark : AppColors.infoTintLight,
          isDark ? AppColors.infoDark : AppColors.info,
        ),
      AppIconBadgeTone.warning => (
          isDark ? AppColors.warningTintDark : AppColors.warningTintLight,
          isDark ? AppColors.warningDark : AppColors.warning,
        ),
    };
  }
}
