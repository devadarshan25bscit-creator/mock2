import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import 'app_spacing.dart';

/// Screen-width breakpoints and adaptive layout helpers for phones, tablets,
/// and desktop viewports.
abstract final class AppBreakpoints {
  static const double compact = 360.0;
  static const double medium = 600.0;
  static const double expanded = 900.0;

  static bool isNarrow(double width) => width < compact;
  static bool isTabletOrLarger(double width) => width >= medium;
  static bool isExpanded(double width) => width >= expanded;

  /// Adaptive horizontal page padding scaled by viewport width.
  static double horizontalPadding(double width) {
    if (width < compact) return AppSpacing.sm;
    if (width >= expanded) return AppSpacing.xl;
    if (width >= medium) return AppSpacing.lg;
    return AppSpacing.md;
  }

  /// Adaptive grid column count for card collections.
  static int gridColumns(double width) {
    if (width >= expanded) return 3;
    if (width >= medium) return 2;
    return 1;
  }

  /// Maximum readable content width on larger screens.
  static double maxContentWidthFor(double width) {
    if (width >= expanded) return 880.0;
    return AppConstants.maxContentWidth;
  }
}

/// Responsive padding & max-width wrapper for page bodies.
class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    required this.child,
    this.constrainWidth = true,
    this.verticalPadding = AppSpacing.md,
    super.key,
  });

  final Widget child;
  final bool constrainWidth;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final hPad = AppBreakpoints.horizontalPadding(width);
        Widget content = Padding(
          padding: EdgeInsets.symmetric(
            horizontal: hPad,
            vertical: verticalPadding,
          ),
          child: child,
        );

        if (constrainWidth) {
          content = Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: AppBreakpoints.maxContentWidthFor(width),
              ),
              child: content,
            ),
          );
        }
        return content;
      },
    );
  }
}
