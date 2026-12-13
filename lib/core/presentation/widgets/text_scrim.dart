import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Soft dark glow behind [child], fading to nothing on all four sides.
/// Keeps text readable over a photo without a visible box.
class TextScrim extends StatelessWidget {
  const TextScrim({
    super.key,
    required this.child,
    this.verticalPadding = AppSpacing.xl,
  });

  final Widget child;

  /// Room above and below the text so the fade doesn't touch the letters.
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: _SoftDarkness()),
        Padding(
          padding: EdgeInsets.symmetric(vertical: verticalPadding),
          child: child,
        ),
      ],
    );
  }
}

class _SoftDarkness extends StatelessWidget {
  const _SoftDarkness();

  static const _fade = [Colors.transparent, Colors.black, Colors.black, Colors.transparent];

  @override
  Widget build(BuildContext context) {
    // Two masks stacked: one fades the left/right edges, the other the top/bottom.
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: _fade,
        stops: [0.0, 0.2, 0.65, 1.0],
      ).createShader(rect),
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _fade,
          stops: [0.0, 0.3, 0.7, 1.0],
        ).createShader(rect),
        child: const ColoredBox(color: AppColors.scrimSoft),
      ),
    );
  }
}