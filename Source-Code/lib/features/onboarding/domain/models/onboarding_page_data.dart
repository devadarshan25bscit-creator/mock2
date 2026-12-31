/// Identifies which bespoke illustration to render for an onboarding step.
enum OnboardingIllustrationKind {
  overview,
  benefits,
  understanding,
}

/// Immutable content model for a single onboarding slide.
class OnboardingPageData {
  const OnboardingPageData({
    required this.badge,
    required this.title,
    required this.description,
    required this.kind,
  });

  final String badge;
  final String title;
  final String description;
  final OnboardingIllustrationKind kind;
}
