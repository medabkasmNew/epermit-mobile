import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

enum AccentCorner { topLeft, topRight, bottomLeft, bottomRight }

/// A gold diagonal accent for a screen corner.
/// The caller places it, e.g. inside a Stack:
///   Positioned(right: 0, bottom: 0, child: CornerAccent(corner: AccentCorner.bottomRight))
class CornerAccent extends StatelessWidget {
  const CornerAccent({
    super.key,
    required this.corner,
    this.size = 220,
  });

  final AccentCorner corner;
  final double size;

  @override
  Widget build(BuildContext context) {
    // The painter draws the bottom-right design; mirroring gives the others.
    final flipX =
        corner == AccentCorner.topLeft || corner == AccentCorner.bottomLeft;
    final flipY =
        corner == AccentCorner.topLeft || corner == AccentCorner.topRight;

    return IgnorePointer(
      child: Transform.flip(
        flipX: flipX,
        flipY: flipY,
        child: SizedBox(
          width: size,
          height: size,
          child: const CustomPaint(painter: _CornerAccentPainter()),
        ),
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

    // 1. Soft gold triangle in the corner, fading toward the centre.
    final wedge = Path()
      ..moveTo(w, h * 0.35)
      ..lineTo(w, h)
      ..lineTo(w * 0.35, h)
      ..close();

    canvas.drawPath(
      wedge,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
          colors: [AppColors.primaryFaint, Colors.transparent],
        ).createShader(Offset.zero & size),
    );

    // 2. Two thin diagonal lines: the outer one stronger, the inner softer.
    final outer = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = AppColors.primaryLine;
    final inner = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = AppColors.primaryFaint;

    canvas.drawLine(Offset(w, h * 0.35), Offset(w * 0.35, h), outer);
    canvas.drawLine(Offset(w, h * 0.6), Offset(w * 0.6, h), inner);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}