import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_text_sizes.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle blackColor24ExtraBold = TextStyle(
    color: AppColors.blackColor,
    fontSize: AppTextSizes.s24,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle greyA8Color14SemiBold = TextStyle(
    color: AppColors.greyA8Color,
    fontSize: AppTextSizes.s14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle pink83Color18SemiBold = TextStyle(
    color: AppColors.pink83Color,
    fontSize: AppTextSizes.s18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle blackColor18SemiBold = TextStyle(
    color: AppColors.blackColor,
    fontSize: AppTextSizes.s18,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle pink12Color18SemiBold = TextStyle(
    color: AppColors.pink83Color,
    fontSize: AppTextSizes.s12,
    fontWeight: FontWeight.w100,
  );
  static const TextStyle grey676767Color14SemiBold = TextStyle(
    color: AppColors.grey676767Color,
    fontSize: AppTextSizes.s12,
  );
}
