import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../auth/auth.dart';
import '../../domain/models/onboarding_page_data.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_illustration.dart';

/// Three-step onboarding walkthrough introducing Formly, its benefits,
/// and how structured forms guide users effortlessly.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    required this.onboardingController,
    required this.authController,
    super.key,
  });

  final OnboardingController onboardingController;
  final AuthController authController;

  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      badge: 'MEET FORMLY',
      title: 'Structured forms, simplified',
      description:
          'Formly turns complex data entry into calm, organized steps so you can focus on what matters.',
      kind: OnboardingIllustrationKind.overview,
    ),
    OnboardingPageData(
      badge: 'WHY FORMLY',
      title: 'Faster & error-free workflows',
      description:
          'Catch mistakes early with instant validation, high-contrast readability, and responsive layouts built for Android.',
      kind: OnboardingIllustrationKind.benefits,
    ),
    OnboardingPageData(
      badge: 'UNDERSTAND FORMS',
      title: 'Every field makes sense',
      description:
          'Clear labels, helpful hints, and real-time feedback guide you through each input with confidence.',
      kind: OnboardingIllustrationKind.understanding,
    ),
  ];

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.onboardingController.currentPage,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finishOnboarding() {
    widget.onboardingController.complete();
    final targetRoute = widget.authController.isAuthenticated
        ? AppRoutes.home
        : AppRoutes.login;
    Navigator.of(context).pushReplacementNamed(targetRoute);
  }

  void _nextPage() {
    final current = widget.onboardingController.currentPage;
    if (current >= OnboardingScreen.pages.length - 1) {
      _finishOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      body: ListenableBuilder(
        listenable: widget.onboardingController,
        builder: (context, _) {
          final currentPage = widget.onboardingController.currentPage;
          final isLastPage = currentPage == OnboardingScreen.pages.length - 1;

          return Column(
            children: [
              Row(
                children: [
                  const FormlyLogo(size: 32, showShadow: false),
                  const SizedBox(width: AppSpacing.xs),
                  Text('Formly', style: theme.textTheme.titleLarge),
                  const Spacer(),
                  if (!isLastPage)
                    TextButton(
                      onPressed: _finishOnboarding,
                      child: const Text(AppStrings.skip),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: OnboardingScreen.pages.length,
                  onPageChanged: widget.onboardingController.setPage,
                  itemBuilder: (context, index) {
                    final page = OnboardingScreen.pages[index];
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OnboardingIllustration(kind: page.kind),
                          const SizedBox(height: AppSpacing.lg),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xxs + 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(AppRadii.pill),
                            ),
                            child: Text(
                              page.badge,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            page.title,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            page.description,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  _PageDots(
                    count: OnboardingScreen.pages.length,
                    currentIndex: currentPage,
                  ),
                  const Spacer(),
                  AppButton(
                    label: isLastPage
                        ? AppStrings.getStarted
                        : AppStrings.next,
                    icon: isLastPage
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                    onPressed: _nextPage,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.count,
    required this.currentIndex,
  });

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(right: AppSpacing.xs),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
        );
      }),
    );
  }
}
