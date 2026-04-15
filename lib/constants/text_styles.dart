import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  // Screen Title - Used for main headings
  static const TextStyle screenTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.brandBlue,
    height: 1.33, // 32sp line height
  );

  // Body Text - Default text for content
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5, // 24sp line height
  );

  // Button Label - Text inside buttons
  static const TextStyle buttonLabel = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    height: 1.33, // 24sp line height
  );

  // Button Label Secondary - Text inside secondary buttons
  static const TextStyle buttonLabelSecondary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.brandBlue,
    height: 1.33,
  );

  // Caption/Helper Text
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.33, // 16sp line height
  );

  // Form Label
  static const TextStyle formLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.43,
  );

  // Input Text
  static const TextStyle inputText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.375, // 22sp line height
  );

  // Alert/Status Text (Large)
  static const TextStyle alertTitle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    height: 1.25,
  );

  // Alert/Status Subtitle
  static const TextStyle alertSubtitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppColors.white,
    height: 1.33,
  );

  // Large text for vital values
  static const TextStyle vitalValue = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  // Unit text for vitals
  static const TextStyle vitalUnit = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.33,
  );
}
