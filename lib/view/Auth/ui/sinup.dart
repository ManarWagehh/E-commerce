import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/Auth/ui/login.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_btn.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_icon.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_text_button.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class Sinup extends StatefulWidget {
  const Sinup({super.key});

  @override
  State<Sinup> createState() => _SinupState();
}

class _SinupState extends State<Sinup> {
  // Controllers for text fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Simple registration function (local validation only)
  void register() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Passwords do not match")));
      return;
    }

    // Simulate successful registration
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registered successfully"),
        backgroundColor: Colors.green,
      ),
    );

    // Navigate to Login after short delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create an\naccount",
                style: AppTextStyles.blackColor24ExtraBold,
              ),
              const SizedBox(height: 30),

              // Email field
              CustomTextFormFiled(
                TextLable: "Email",
                PrefixIcon: const Icon(Icons.email_outlined),
                controller: emailController,
              ),
              const SizedBox(height: 20),

              // Password field
              CustomTextFormFiled(
                secure: true,
                PrefixIcon: const Icon(Icons.lock),
                TextLable: "Password",
                SuffIcon: const Icon(Icons.remove_red_eye_outlined),
                controller: passwordController,
              ),
              const SizedBox(height: 20),

              // Confirm password field
              CustomTextFormFiled(
                secure: true,
                PrefixIcon: const Icon(Icons.lock),
                TextLable: "Confirm Password",
                SuffIcon: const Icon(Icons.remove_red_eye_outlined),
                controller: confirmPasswordController,
              ),
              const SizedBox(height: 10),

              Text(
                "By clicking Register, you agree to our Terms of Service.",
                style: AppTextStyles.grey676767Color14SemiBold,
              ),
              const SizedBox(height: 20),

              // Register button
              Custom_btn(text: "Register", ontap: register),
              const SizedBox(height: 30),

              Center(
                child: Text(
                  "- OR Continue with -",
                  style: AppTextStyles.greyA8Color14SemiBold,
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIcon(
                    image: Image.asset(AppIcons.google, width: 24, height: 24),
                    onTapFunction: () {},
                  ),
                  const SizedBox(width: 20),
                  CustomIcon(
                    image: Image.asset(AppIcons.apple, width: 24, height: 24),
                    onTapFunction: () {},
                  ),
                  const SizedBox(width: 20),
                  CustomIcon(
                    image: Image.asset(
                      AppIcons.facebook,
                      width: 24,
                      height: 24,
                    ),
                    onTapFunction: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "I Already Have an Account? ",
                      style: AppTextStyles.greyA8Color14SemiBold,
                    ),
                    CustomTextButton(
                      text: "Login",
                      ontap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Login(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
