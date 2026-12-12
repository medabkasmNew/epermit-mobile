import 'package:flutter/material.dart';

import '../../../../core/theme/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Top row of the login screen: Tosyali logo on the left, TosOculus on the right.
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  static const double _logoHeight = 36;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _logo(AppAssets.tosyaliLogo, 'Tosyali Algerie', Alignment.centerLeft),
        const SizedBox(width: AppSpacing.lg),
        _logo(AppAssets.tosoculusLogo, 'TosOculus', Alignment.centerRight),
      ],
    );
  }

  Widget _logo(String asset, String label, Alignment alignment) {
    return Flexible(
      child: Image.asset(
        asset,
        height: _logoHeight,
        fit: BoxFit.contain,
        alignment: alignment,
        semanticLabel: label,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.textMuted,
          size: AppSizes.iconLogoFallback,
        ),
      ),
    );
  }
}