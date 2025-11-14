import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class customContainer extends StatelessWidget {
  const customContainer({
    super.key,
    required this.text,
    required this.ontap,
    required this.icontype,
  });
  final String text;
  final void Function() ontap;
  final Icon icontype;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Container(
          width: 80,
          height: 35,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(text, style: TextStyle(fontSize: 14)),
              icontype,
            ],
          ),
        ),
      ),
    );
  }
}
