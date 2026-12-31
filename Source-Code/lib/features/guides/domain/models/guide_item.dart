import 'package:flutter/material.dart';

enum GuideCategory {
  gettingStarted('Getting Started', Icons.rocket_launch_rounded),
  validation('Validation', Icons.verified_rounded),
  templates('Templates', Icons.dashboard_customize_rounded),
  privacy('Privacy & Sync', Icons.shield_rounded);

  const GuideCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Immutable guide article displayed on the Formly dashboard.
class GuideItem {
  const GuideItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.steps,
    required this.category,
    required this.readMinutes,
    required this.icon,
    this.isFeatured = false,
    this.isPopular = false,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> steps;
  final GuideCategory category;
  final int readMinutes;
  final IconData icon;
  final bool isFeatured;
  final bool isPopular;
}
