import 'package:flutter/material.dart';

import '../../../../core/theme/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Tosyali logo | gold divider | TosOculus logo
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  static const double _logoHeight = 44;
  static const double _dividerHeight = 56;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _logo(AppAssets.tosyaliLogo, 'Tosyali Algerie'),
        const SizedBox(width: AppSpacing.xl),
        Container(
          width: AppSizes.accentLineHeight,
          height: _dividerHeight,
          color: AppColors.primary,
        ),
        const SizedBox(width: AppSpacing.xl),
        _logo(AppAssets.tosoculusLogo, 'TosOculus'),
      ],
    );
  }

  Widget _logo(String asset, String label) {
    return Flexible(
      child: Image.asset(
        asset,
        height: _logoHeight,
        fit: BoxFit.contain,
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