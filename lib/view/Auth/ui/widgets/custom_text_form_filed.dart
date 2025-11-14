import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:flutter/material.dart';

// تم تحويل الكلاس إلى StatefulWidget لإدارة حالة رؤية كلمة المرور
class CustomTextFormFiled extends StatefulWidget {
  const CustomTextFormFiled({
    super.key,
    this.SuffIcon,
    required this.TextLable,
    this.secure = false, // لتحديد ما إذا كان حقل كلمة مرور
    this.controller,
    this.PrefixIcon,
    this.backgroundColor,
    this.keyboardType = TextInputType.text, // إضافة مرونة لنوع لوحة المفاتيح
  });

  final String TextLable;
  final Widget? SuffIcon;
  final bool secure;
  final TextEditingController? controller;
  final Widget? PrefixIcon;
  final Color? backgroundColor;
  final TextInputType keyboardType;

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
  late bool _isPasswordObscured;

  @override
  void initState() {
    super.initState();

    _isPasswordObscured = widget.secure;
  }

  void _toggleObscureText() {
    setState(() {
      _isPasswordObscured = !_isPasswordObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget? currentSuffixIcon = widget.SuffIcon;

    if (widget.secure && widget.SuffIcon == null) {
      currentSuffixIcon = IconButton(
        icon: Icon(
          _isPasswordObscured ? Icons.visibility : Icons.visibility_off,
          color: AppColors.greyA8Color,
        ),
        onPressed: _toggleObscureText,
      );
    }

    final errorBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.red, width: 2),
      borderRadius: BorderRadius.circular(8),
    );

    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,

      obscureText: _isPasswordObscured,

      validator: (value) {
        if (value == null || value.isEmpty) {
          return "The Value Is Required";
        }
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: widget.PrefixIcon,
        filled: true,

        fillColor: const Color.fromARGB(255, 237, 236, 236),

        labelText: widget.TextLable,
        suffixIcon: currentSuffixIcon,
        labelStyle: AppTextStyles.greyA8Color14SemiBold,

        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.greyA8Color, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.greyA8Color, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.greyA8Color),
          borderRadius: BorderRadius.circular(8),
        ),

        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      ),
    );
  }
}
