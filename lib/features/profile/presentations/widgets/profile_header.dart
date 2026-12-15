import 'package:flutter/material.dart';
import '../../../../core/presentation/widgets/brand_devider.dart';
import '../../../../core/presentation/widgets/two_tone_title.dart';
import '../../../../core/theme/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_avatar.dart';
import 'role_pill.dart';

/// Compact profile header with photo backdrop and curved gold accent.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.role,
    required this.roleDisplay,
    required this.initials,
    this.pictureUrl,
    this.onCameraTap,
    this.onNotificationsTap,
    this.onLongPress,
    required this.subtitle,
  });

  final String name;

  /// The stored key (e.g. "team_leader"): picks the role icon.
  final String role;

  /// The readable role text, shown in the pill.
  final String roleDisplay;

  final String initials;

  /// Full URL of the profile picture, or null for the initials.
  final String? pictureUrl;

  final VoidCallback? onCameraTap;
  final VoidCallback? onNotificationsTap;

  /// Hidden gesture on the whole header (used for the debug panel).
  final VoidCallback? onLongPress;

  /// Text of the line under the role pill.
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      child: Stack(
        children: [
          ClipPath(
            clipper: const _CurvedBottomClipper(
              AppSizes.profileHeaderCurve,
            ),
            child: Stack(
              children: [
                const Positioned.fill(child: _Backdrop()),

                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.xs,
                      AppSpacing.md,
                      AppSizes.profileHeaderCurve + AppSpacing.xs,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _TopBar(
                          onNotificationsTap: onNotificationsTap,
                        ),

                        const SizedBox(height: AppSpacing.sm),

                        // Compact avatar.
                        SizedBox(
                          width: 64,
                          height: 64,
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: ProfileAvatar(
                              initials: initials,
                              pictureUrl: pictureUrl,
                              onCameraTap: onCameraTap,
                            ),
                          ),
                        ),

                        const SizedBox(height: AppSpacing.sm),

                        Text(
                          name,
                          style: AppTextStyles.profileName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: AppSpacing.xs),

                        // Role with its own icon, then the brand line.
                        RolePill(role: role, label: roleDisplay),

                        const SizedBox(height: AppSpacing.sm),

                        BrandDivider(text: subtitle),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Gold curve painted outside the clip.
          const Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SwooshPainter(
                  AppSizes.profileHeaderCurve,
                ),
              ),
            ),
          ),
        ],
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
                  side: BorderSide(
                    color: AppColors.border,
                  ),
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

/// Photo darkened from the top, fading into the page background.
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

/// Shared curve geometry for clipping and painting.
class _Curve {
  const _Curve(this.start, this.control, this.end);

  factory _Curve.of(Size size, double depth) => _Curve(
    Offset(0, size.height - depth),
    Offset(size.width * 0.5, size.height + depth * 0.4),
    Offset(size.width, size.height - depth * 1.4),
  );

  final Offset start;
  final Offset control;
  final Offset end;

  Path get line => Path()
    ..moveTo(start.dx, start.dy)
    ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
}

/// Cuts the bottom edge along the curve.
class _CurvedBottomClipper extends CustomClipper<Path> {
  const _CurvedBottomClipper(this.depth);

  final double depth;

  @override
  Path getClip(Size size) {
    final c = _Curve.of(size, depth);

    return Path()
      ..lineTo(c.start.dx, c.start.dy)
      ..quadraticBezierTo(c.control.dx, c.control.dy, c.end.dx, c.end.dy)
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant _CurvedBottomClipper oldClipper) =>
      oldClipper.depth != depth;
}

/// Gold line along the curve with a soft glow.
class _SwooshPainter extends CustomPainter {
  const _SwooshPainter(this.depth);

  final double depth;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _Curve.of(size, depth).line;

    final shader = const LinearGradient(
      colors: [
        Colors.transparent,
        AppColors.primaryLine,
        AppColors.primary,
      ],
      stops: [0.0, 0.55, 1.0],
    ).createShader(Offset.zero & size);

    // Glow.
    canvas.drawPath(
      path,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );

    // Crisp gold line.
    canvas.drawPath(
      path,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SwooshPainter oldDelegate) =>
      oldDelegate.depth != depth;
}