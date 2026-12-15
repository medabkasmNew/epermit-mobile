import 'package:epermit/features/profile/presentations/widgets/role_icon.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';


/// Gold-outlined pill with the role's icon and the role text.
class RolePill extends StatelessWidget {
  const RolePill({super.key, required this.role, required this.label});

  /// The stored key (e.g. "team_leader"): picks the icon.
  final String role;

  /// The readable text (e.g. "Team leader"): shown in the pill.
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      decoration: const ShapeDecoration(
        color: AppColors.scrimSoft,
        shape: StadiumBorder(
          side: BorderSide(color: AppColors.primary, width: 1.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(roleIcon(role), color: AppColors.primary, size: AppSizes.iconMd),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              label.isEmpty ? role : label,
              style: AppTextStyles.rolePill,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}