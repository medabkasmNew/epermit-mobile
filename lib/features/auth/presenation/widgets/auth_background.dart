import 'package:flutter/material.dart';

import '../../../../core/theme/app_assets.dart';
import '../../../../core/theme/app_colors.dart';

/// Login backdrop: plant photo on the upper part fading into the dark
/// background, plus the gold diagonal accent in the bottom-right corner.
class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key, required this.child});

  final Widget child;

  /// Share of the screen height covered by the photo.
  static const double _photoFraction = 0.55;

  /// Size of the bottom-right accent square.
  static const double _accentSize = 240;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.appBackground,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Photo, top part only
          Align(
            alignment: Alignment.topCenter,
            child: FractionallySizedBox(
              heightFactor: _photoFraction,
              widthFactor: 1,
              child: Image.asset(
                AppAssets.loginBackground,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          ),

          // Fade: light tint on top, solid dark at the photo's bottom edge
          const Align(
            alignment: Alignment.topCenter,
            child: FractionallySizedBox(
              heightFactor: _photoFraction,
              widthFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.scrimSoft,
                      Colors.transparent,
                      AppColors.appBackground,
                    ],
                    stops: [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // Gold diagonal accent
          const Positioned(
            right: 0,
            bottom: 0,
            width: _accentSize,
            height: _accentSize,
            child: IgnorePointer(
              child: CustomPaint(painter: _CornerAccentPainter()),
            ),
          ),

          child,
        ],
      ),
    );
  }
}

class _CornerAccentPainter extends CustomPainter {
  const _CornerAccentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft gold wedge filling the corner
    final wedge = Path()
      ..moveTo(w, h * 0.35)
      ..lineTo(w, h)
      ..lineTo(w * 0.35, h)
      ..close();

    final wedgePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.bottomRight,
        end: Alignment.topLeft,
        colors: [AppColors.primaryFaint, Colors.transparent],
      ).createShader(Offset.zero & size);

    canvas.drawPath(wedge, wedgePaint);

    // Two thin diagonal lines
    final linePaint = Paint()
      ..color = AppColors.primaryLine
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(w, h * 0.35), Offset(w * 0.35, h), linePaint);
    canvas.drawLine(
      Offset(w, h * 0.6),
      Offset(w * 0.6, h),
      linePaint..color = AppColors.primaryFaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}