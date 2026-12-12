import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ── Auth ────────────────────────────────────────────────────
  static const TextStyle authTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 44,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
  );

  static final TextStyle authTitleAccent =
  authTitle.copyWith(color: AppColors.primary);

  static const TextStyle authSubtitle = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 22,
  );

  // ── Form ────────────────────────────────────────────────────
  static const TextStyle fieldText = TextStyle(
    color: AppColors.textBody,
    fontSize: 16,
  );

  static const TextStyle fieldHint = TextStyle(
    color: AppColors.textMuted,
    fontSize: 16,
  );

  static const TextStyle fieldError = TextStyle(
    color: AppColors.danger,
    fontSize: 12,
  );

  static const TextStyle button = TextStyle(
    color: AppColors.surfaceDark,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle link = TextStyle(
    color: AppColors.primary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );
}