import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/Auth/ui/forget_password.dart';
import 'package:e_commerce/view/Auth/ui/get_started.dart';
import 'package:e_commerce/view/Auth/ui/sinup.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_btn.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_icon.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_text_button.dart';
import 'package:e_commerce/view/Auth/ui/widgets/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter both email and password")),
      );
      return;
    }

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (email == "wagehmanar626@gmail.com" && password == "123456") {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("email", email);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Welcome back, $email")));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GetStarted()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid email or password")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome\nBack!",
                  style: AppTextStyles.blackColor24ExtraBold,
                ),
                const SizedBox(height: 30),
                // Email field
                CustomTextFormFiled(
                  TextLable: "Username Or Email",
                  PrefixIcon: const Icon(Icons.person),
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
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForgetPassword(),
                          ),
                        );
                      },
                      child: Text(
                        "Forget Password",
                        style: AppTextStyles.pink12Color18SemiBold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Login button
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Custom_btn(text: "Login", ontap: login),

                const SizedBox(height: 50),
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
                      image: Image.asset(
                        AppIcons.google,
                        width: 24,
                        height: 24,
                      ),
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
                        "Create An Account",
                        style: AppTextStyles.greyA8Color14SemiBold,
                      ),
                      CustomTextButton(
                        text: "Sign Up",
                        ontap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Sinup(),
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
      ),
    );
  }
}
