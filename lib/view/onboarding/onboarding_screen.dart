
import 'package:e_commerce/core/constants/app_ui_constants.dart';
import 'package:e_commerce/view/onboarding/widgets/onboarding_body.dart';
import 'package:e_commerce/view/onboarding/widgets/onboarding_footer.dart';
import 'package:e_commerce/view/onboarding/widgets/onboarding_header.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int pageIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OnboardingHeader(),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (value) {
                    setState(() {
                      pageIndex = value;
                    });
                  },
                  itemCount: AppUiConstants.onboardingData.length,
                  itemBuilder: (context, index) =>
                      OnboardingBody(pageIndex: index),
                ),
              ),
              OnboardingFooter(
                pageIndex: pageIndex,
                onPrev: () {
                  _pageController.animateToPage(
                    pageIndex - 1,
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },
                onNext: () {
                  _pageController.animateToPage(
                    pageIndex + 1,
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
