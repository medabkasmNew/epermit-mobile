import 'package:flutter/material.dart';

import '../../../../core/presentation/widgets/two_tone_title.dart';
import '../../../../core/theme/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_avatar.dart';

/// Top area of the profile page: photo backdrop, top bar (logo, title, bell),
/// avatar, name and role, with a curved bottom edge.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.role,
    required this.initials,
    this.onCameraTap,
    this.onNotificationsTap,
    this.onLongPress,
  });

  final String name;
  final String role;
  final String initials;
  final VoidCallback? onCameraTap;
  final VoidCallback? onNotificationsTap;

  /// Hidden gesture on the whole header (used for the debug panel).
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      child: ClipPath(
        clipper: const _CurvedBottomClipper(AppSizes.profileHeaderCurve),
        child: Stack(
          children: [
            const Positioned.fill(child: _Backdrop()),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.md,
                  AppSizes.profileHeaderCurve + AppSpacing.md,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _TopBar(onNotificationsTap: onNotificationsTap),
                    const SizedBox(height: AppSpacing.xl),
                    ProfileAvatar(initials: initials, onCameraTap: onCameraTap),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      name,
                      style: AppTextStyles.profileName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      role,
                      style: AppTextStyles.profileRole,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      width: 60,
                      height: AppSizes.accentLineHeight + 1,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Logo on the left, title centred, bell on the right.
class _TopBar extends StatelessWidget {
  const _TopBar({this.onNotificationsTap});

  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.profileTopBarHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Image.asset(
              AppAssets.tosyaliLogo,
              height: 34,
              fit: BoxFit.contain,
              semanticLabel: 'Tosyali Algerie',
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          const TwoToneTitle(
            lead: 'e',
            accent: 'Permit',
            accentColor: AppColors.brandRed,
            style: AppTextStyles.appBarTitle,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Semantics(
              button: true,
              label: 'Notifications',
              child: Material(
                color: AppColors.surfaceDark,
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.border),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onNotificationsTap,
                  child: const SizedBox(
                    width: AppSizes.notificationButton,
                    height: AppSizes.notificationButton,
                    child: Icon(
                      Icons.notifications_none,
                      size: AppSizes.iconMd,
                      color: AppColors.textPrimary,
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

/// Photo darkened from the top, fading into the page background at the bottom.
class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          AppAssets.loginBackground,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.scrimSoft,
                AppColors.scrimSoft,
                AppColors.appBackground,
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
        ),
      ],
    );
  }
}

/// Cuts the bottom edge into a gentle curve.
class _CurvedBottomClipper extends CustomClipper<Path> {
  const _CurvedBottomClipper(this.depth);

  final double depth;

  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(0, size.height - depth)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + depth * 0.4,
        size.width,
        size.height - depth * 1.4,
      )
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant _CurvedBottomClipper oldClipper) =>
      oldClipper.depth != depth;
}