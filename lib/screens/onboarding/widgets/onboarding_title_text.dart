import 'package:flutter/material.dart';

//? onboarding screen styled text

class OnboardingTitleText extends StatelessWidget {
  const OnboardingTitleText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.fontSize = 26,
    this.textAlign = TextAlign.center,
  });
  final double fontSize;
  final String text;
  final Color color;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.625,
      child: Text(
        text,
        textAlign: textAlign,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
        textHeightBehavior: TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
        ),
      ),
    );
  }
}
