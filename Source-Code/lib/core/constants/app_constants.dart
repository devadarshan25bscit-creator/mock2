/// Application-wide layout, timing, and configuration constants.
abstract final class AppConstants {
  static const String appName = 'Formly';
  static const String appVersion = '1.0.0';

  // Spacing scale (4dp baseline grid)
  static const double spacingXxs = 4.0;
  static const double spacingXs = 8.0;
  static const double spacingSm = 12.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;

  // Border radius scale
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;

  // Responsive layout breakpoints
  static const double maxContentWidth = 720.0;
  static const double minTouchTarget = 48.0;

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
}
