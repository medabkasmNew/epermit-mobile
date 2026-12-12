import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';


/// Horizontal rule split by a centred icon:  ───── ◇ ─────
class IconDivider extends StatelessWidget {
  const IconDivider({
    super.key,
    required this.icon,
    this.iconColor = AppColors.primary,
    this.iconSize = AppSizes.iconXl,
    this.lineColor = AppColors.divider,
    this.gap = AppSpacing.xxl,
  });

  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final Color lineColor;

  /// Space between each line and the icon.
  final double gap;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(height: AppSizes.borderWidth, color: lineColor),
    );

    return Row(
      children: [
        line,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: gap),
          child: Icon(icon, color: iconColor, size: iconSize),
        ),
        line,
      ],
    );
  }
}