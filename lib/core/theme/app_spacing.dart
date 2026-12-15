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
  static const double lg = 12;
  static const double xl = 24;
  static const double pill = 28;
}

/// Fixed component dimensions.
class AppSizes {
  AppSizes._();

  // Lines
  static const double borderWidth = 1;
  static const double accentLineHeight = 2;
  static const double accentBarWidth = 3;

  // Icons
  static const double iconSm = 12;
  static const double iconMd = 18;
  static const double iconLogoFallback = 30;
  static const double iconXl = 26;
  static const double fieldVerticalPadding = 14; // new

  // Buttons
  static const double buttonHeight = 46;
  // Bottom navigation
  static const double bottomNavHeight = 64;
  static const double navIndicatorWidth = 36;
  static const double navIndicatorHeight = 3;

  // Profile
  static const double avatarSize = 88;
  static const double avatarRing = 4;
  static const double cameraButtonSize = 28;
  static const double cameraIconSize = 15;
  static const double profileTopBarHeight = 44;
  static const double notificationButton = 38;
  static const double profileHeaderCurve = 28;
  static const double statIcon = 28;
  static const double statDividerHeight = 40;
  static const double menuTileHeight = 56;
  static const double menuIconCircle = 40;
  static const double tileShadowBlur = 14;
  static const double tileShadowOffset = 6;
  static const double accentPillWidth = 48;
  static const double accentPillHeight = 4;

}

/// Animation timings and curves.
class AppMotion {
  AppMotion._();

  static const Duration fast = Duration(milliseconds: 130);
  static const Curve curve = Curves.easeOutCubic;
}