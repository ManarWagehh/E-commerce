

import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/view/onboarding/ui_model/onboarding_data.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<OnboardingData> onboardingData = [
    OnboardingData(
      title: 'Choose Products',
      image: AppIcons.onboarding1,
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    ),
    OnboardingData(
      title: 'Make Payment',
      image: AppIcons.onboarding2,
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    ),
    OnboardingData(
      title: 'Get Your Order',
      image: AppIcons.onboarding3,
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    ),
  ];
}
