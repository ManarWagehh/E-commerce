import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_btn.dart';
import 'package:e_commerce/view/home/ui/home_view.dart';
import 'package:flutter/material.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppIcons.getstarted),
            fit: BoxFit.cover,
            opacity: 10,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                textAlign: TextAlign.center,
                "You want\nAuthentic, here\nyou go!",
                style: TextStyle(color: AppColors.whiteColor, fontSize: 24),
              ),
              SizedBox(height: 10),
              Text(
                "Find it here, buy it now!",
                style: AppTextStyles.greyA8Color14SemiBold,
              ),
              SizedBox(height: 10),
              Custom_btn(
                text: "Get Started",
                ontap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeView()),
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
