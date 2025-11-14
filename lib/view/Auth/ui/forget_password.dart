import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/Auth/ui/get_started.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_btn.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Forgot\npassword?",
              style: AppTextStyles.blackColor24ExtraBold,
            ),
            const SizedBox(height: 30),
            CustomTextFormFiled(
              TextLable: "Enter your email address",
              PrefixIcon: Icon(Icons.email),
            ),
            const SizedBox(height: 20),
            Text(
              "* We will send you a message to set or reset\nyour new password",
              style: AppTextStyles.grey676767Color14SemiBold,
            ),
            const SizedBox(height: 30),

            Custom_btn(
              text: "Submit",
              ontap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => GetStarted()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
