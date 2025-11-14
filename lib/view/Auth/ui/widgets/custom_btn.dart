import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class Custom_btn extends StatelessWidget {
  const Custom_btn({super.key, required this.text, required this.ontap});
  final String text;
  final void Function() ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.pink83Color,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
