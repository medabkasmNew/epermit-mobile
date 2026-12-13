import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Default profile picture: a gold-ringed circle with the user's initials,
/// and a camera button on its bottom-right corner (always shown).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.initials,
    this.onCameraTap,
  });

  final String initials;

  /// null = the button is shown but does nothing yet (no photo upload).
  final VoidCallback? onCameraTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.avatarSize,
      height: AppSizes.avatarSize,
      child: Stack(
        clipBehavior: Clip.none, // the camera button overlaps the ring
        children: [
          Container(
            width: AppSizes.avatarSize,
            height: AppSizes.avatarSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceDark,
              border: Border.all(
                color: AppColors.primary,
                width: AppSizes.avatarRing,
              ),
            ),
            child: Text(initials, style: AppTextStyles.avatarInitials),
          ),
          Positioned(
            right: -AppSpacing.xs,
            bottom: 0,
            child: Semantics(
              button: true,
              label: 'Change profile photo',
              child: Material(
                color: AppColors.primary,
                // Dark ring around the button separates it from the avatar ring.
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.appBackground, width: 2),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onCameraTap,
                  child: const SizedBox(
                    width: AppSizes.cameraButtonSize,
                    height: AppSizes.cameraButtonSize,
                    child: Icon(
                      Icons.photo_camera,
                      size: AppSizes.cameraIconSize,
                      color: AppColors.surfaceDark,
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