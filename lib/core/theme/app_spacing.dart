import 'package:flutter/animation.dart';

/// Spacing scale. Use these instead of raw numbers in padding/margins/gaps.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 28;
  static const double xxxl = 40; // moved from AppSizes
}

/// Corner radii.
class AppRadius {
  AppRadius._();

  static const double sm = 4;
  static const double md = 6; // moved from AppSizes
  static const double lg = 16;
}

/// Fixed component dimensions.
class AppSizes {
  AppSizes._();

  // Lines
  static const double borderWidth = 1;
  static const double accentLineHeight = 2;


  // Icons
  static const double iconSm = 17;
  static const double iconMd = 20;
  static const double iconLogoFallback = 30;
  static const double iconXl = 36;

  // Buttons
  static const double buttonHeight = 50;
}

/// Animation timings and curves.
class AppMotion {
  AppMotion._();

  static const Duration fast = Duration(milliseconds: 130);
  static const Curve curve = Curves.easeOutCubic;
}