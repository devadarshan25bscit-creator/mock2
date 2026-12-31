import 'package:flutter/material.dart';

/// Consistent corner radius tokens across cards, inputs, buttons, and badges.
abstract final class AppRadii {
  static const double sm = 10.0;
  static const double md = 14.0;
  static const double lg = 18.0;
  static const double xl = 24.0;
  static const double pill = 999.0;

  static final BorderRadius card = BorderRadius.circular(lg);
  static final BorderRadius heroCard = BorderRadius.circular(xl);
  static final BorderRadius control = BorderRadius.circular(md);
  static final BorderRadius badge = BorderRadius.circular(sm);
}
