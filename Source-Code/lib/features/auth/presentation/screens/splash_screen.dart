import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../onboarding/onboarding.dart';
import '../controllers/auth_controller.dart';

/// Modern animated splash screen introducing the Formly brand identity.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    required this.authController,
    required this.onboardingController,
    this.displayDuration = const Duration(milliseconds: 1400),
    super.key,
  });

  final AuthController authController;
  final OnboardingController onboardingController;
  final Duration displayDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();
    _navigationTimer = Timer(widget.displayDuration, _navigateNext);
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  void _navigateNext() {
    if (!mounted) return;
    final String targetRoute;
    if (!widget.onboardingController.hasCompleted) {
      targetRoute = AppRoutes.onboarding;
    } else if (widget.authController.isAuthenticated) {
      targetRoute = AppRoutes.home;
    } else {
      targetRoute = AppRoutes.login;
    }
    Navigator.of(context).pushReplacementNamed(targetRoute);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Subtle ambient Blue/Indigo backdrop accents
          Positioned(
            top: -110,
            right: -90,
            child: _AmbientOrb(
              size: 280,
              color: (isDark ? AppColors.brandBlue : AppColors.blueTintLight)
                  .withValues(alpha: isDark ? 0.16 : 0.9),
            ),
          ),
          Positioned(
            bottom: -120,
            left: -80,
            child: _AmbientOrb(
              size: 260,
              color: (isDark ? AppColors.brandIndigo : AppColors.indigoTintLight)
                  .withValues(alpha: isDark ? 0.18 : 0.9),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: AppSpacing.page,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const FormlyBrandHeader(
                          logoSize: 84,
                          tagline: AppStrings.appTagline,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        SizedBox(
                          width: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            child: LinearProgressIndicator(
                              minHeight: 4,
                              backgroundColor:
                                  theme.colorScheme.primaryContainer,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmbientOrb extends StatelessWidget {
  const _AmbientOrb({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
