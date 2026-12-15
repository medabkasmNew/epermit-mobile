import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ── Auth ────────────────────────────────────────────────────
  static const TextStyle authTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
  );

  static final TextStyle authTitleAccent =
  authTitle.copyWith(color: AppColors.primary);

  static const TextStyle authSubtitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 17,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );
  static const TextStyle tagline = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
  );
  // ── Form ────────────────────────────────────────────────────
  static const TextStyle fieldText = TextStyle(
    color: AppColors.textBody,
    fontSize: 14,
  );

  static const TextStyle fieldHint = TextStyle(
    color: AppColors.textMuted,
    fontSize: 16,
  );

  static const TextStyle fieldError = TextStyle(
    color: AppColors.danger,
    fontSize: 11,
  );

  static const TextStyle button = TextStyle(
    color: AppColors.surfaceDark,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle link = TextStyle(
    color: AppColors.primary,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle footer = TextStyle(
    color: AppColors.textMuted,
    fontSize: 11,
    letterSpacing: 0.3,
  );

  // ── Navigation ──────────────────────────────────────────────
  static const TextStyle navLabel = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle avatarInitials = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: 1,
  );

  // ── Profile ─────────────────────────────────────────────────
  static const TextStyle appBarTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle profileName = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle profileRole = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 15,
  );
  static const TextStyle statLabel = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
  );

  static const TextStyle statValue = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle menuLabel = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle rolePill = TextStyle(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle brandLine = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 3,
  );

}