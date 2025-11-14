import 'package:e_commerce/core/constants/app_ui_constants.dart';
import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/Auth/ui/login.dart';
import 'package:flutter/material.dart';

class OnboardingFooter extends StatefulWidget {
  const OnboardingFooter({
    super.key,
    required this.pageIndex,
    required this.onPrev,
    required this.onNext,
  });

  final int pageIndex;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  State<OnboardingFooter> createState() => _OnboardingFooterState();
}

class _OnboardingFooterState extends State<OnboardingFooter> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Visibility(
          visible: widget.pageIndex != 0,
          maintainState: true,
          maintainSize: true,
          maintainAnimation: true,
          child: GestureDetector(
            onTap: widget.onPrev,
            child: Text(
              'Prev'.padRight(11),
              style: AppTextStyles.pink83Color18SemiBold.copyWith(
                color: AppColors.greyA8Color,
              ),
            ),
          ),
        ),
        Row(
          children: List.generate(
            AppUiConstants.onboardingData.length,
            (index) => AnimatedContainer(
              margin: EdgeInsets.only(right: 5),
              width: widget.pageIndex == index ? 40 : 10,
              height: 10,
              duration: Duration(seconds: 1),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: widget.pageIndex == index
                    ? AppColors.darkBlue17Color
                    : AppColors.darkBlue17Color.withOpacity(0.2),
              ),
            ),
          ),
        ),
        GestureDetector(
          child: Text(
            widget.pageIndex == AppUiConstants.onboardingData.length - 1
                ? 'Get Started'
                : 'Next'.padLeft(11),
            style: AppTextStyles.pink83Color18SemiBold,
          ),
          onTap: () {
            if (widget.pageIndex == AppUiConstants.onboardingData.length - 1) {
              // Navigate to HomeScreen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Login()),
              );
            } else {
              widget.onNext();
            }
          },
        ),
      ],
    );
  }
}
