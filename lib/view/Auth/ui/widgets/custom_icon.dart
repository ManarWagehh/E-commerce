import 'package:e_commerce/core/resources/app_colors.dart';

import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({
    super.key,
    required this.image,
    required this.onTapFunction,
  });

  final Widget image;
  final VoidCallback onTapFunction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapFunction,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pink83Color, width: 1),
        ),

        child: Center(child: image),
      ),
    );
  }
}
