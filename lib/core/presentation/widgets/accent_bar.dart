import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Wraps [child] with a vertical coloured bar on its left side.
class AccentBar extends StatelessWidget {
  const AccentBar({
    super.key,
    required this.child,
    this.color = AppColors.brandRed,
  });

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: color, width: AppSizes.accentBarWidth),
        ),
      ),
      child: child,
    );
  }
}