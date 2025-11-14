
import 'package:e_commerce/core/common_widgets/app_rich_text.dart';
import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:flutter/material.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppRichText(
          primaryText: '1',
          primaryTextStyle: AppTextStyles.blackColor18SemiBold,
          secondaryText: '/3',
          secondaryTextStyle: AppTextStyles.blackColor18SemiBold.copyWith(color: AppColors.greyA8Color),
        ),
        // TextButton(onPressed: (){},child: Text('Skip'),)
        GestureDetector(child: Text('Skip',style: AppTextStyles.blackColor18SemiBold,), onTap: () {

        },)
      ],
    );
  }
}
