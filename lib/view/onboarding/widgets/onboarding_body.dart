
import 'package:e_commerce/core/constants/app_ui_constants.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(AppUiConstants.onboardingData[pageIndex].image),
        SizedBox(height: 30),
        Text(
          AppUiConstants.onboardingData[pageIndex].title,
          style: AppTextStyles.blackColor24ExtraBold,
        ),
        SizedBox(height: 10),
        Text(
          AppUiConstants.onboardingData[pageIndex].description,
          style: AppTextStyles.greyA8Color14SemiBold,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
