import 'package:flutter/material.dart';

class AppRichText extends StatelessWidget {
  const AppRichText({
    super.key,
    required this.primaryText,
    required this.primaryTextStyle,
    required this.secondaryText,
    required this.secondaryTextStyle,
  });

  final String primaryText;
  final TextStyle primaryTextStyle;
  final String secondaryText;
  final TextStyle secondaryTextStyle;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: primaryText,
        style: primaryTextStyle,
        children: [TextSpan(text: secondaryText, style: secondaryTextStyle)],
      ),
    );
  }
}
