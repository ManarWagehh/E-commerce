import 'dart:async';
import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/view/onboarding/onboarding_screen.dart';
import 'package:e_commerce/view/Auth/ui/login.dart';
import 'package:e_commerce/view/home/ui/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const SplashScreen({super.key, required this.onToggleTheme});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  /// _init:
  /// 1. ينتظر 3 ثواني للـ splash
  /// 2. يقوم بعمل reset للحقل "isLoggedIn" مرة واحدة فقط
  ///    باستخدام المفتاح "resetDone" ليمنع التكرار.
  /// 3. ينقلك إلى HomeView أو OnboardingScreen بحسب الحالة.
  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();

    // --- reset once logic ---
    final bool resetDone = prefs.getBool('resetDone') ?? false;
    if (!resetDone) {
      // إعادة تعيين حالة الدخول لمرة واحدة فقط
      await prefs.remove(
        'isLoggedIn',
      ); // أو await prefs.setBool('isLoggedIn', false);
      await prefs.setBool('resetDone', true);
      // الآن بعد هذه العملية لن يتكرر التعيين مرة أخرى
    }
    // -------------------------

    final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

    if (!mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeView()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SvgPicture.asset(AppIcons.logo, width: 140, height: 140),
      ),
    );
  }
}
