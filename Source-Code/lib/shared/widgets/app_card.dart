import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

/// Rounded surface card with subtle layered shadows and optional gradient/tap support.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = AppSpacing.card,
    this.onTap,
    this.color,
    this.gradient,
    this.elevated = false,
    this.borderRadius,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;
  final bool elevated;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = borderRadius ?? AppRadii.card;
    final hasGradient = gradient != null;
    final shadows = elevated
        ? AppShadows.forElevated(theme.brightness)
        : AppShadows.forCard(theme.brightness);

    return Container(
      decoration: BoxDecoration(
        color: hasGradient ? null : (color ?? theme.colorScheme.surface),
        gradient: gradient,
        borderRadius: radius,
        border: hasGradient
            ? null
            : Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: shadows,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
  }
}
