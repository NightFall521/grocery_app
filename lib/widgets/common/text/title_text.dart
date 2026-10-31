import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  const TitleText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.fontSize = 26,
    this.textAlign = TextAlign.left,
    this.fontWeight = FontWeight.w600,
    this.gap = 0.1,
  });
  final double fontSize;
  final String text;
  final Color color;
  final TextAlign textAlign;
  final FontWeight fontWeight;
  final double? gap;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: gap,
      ),
    );
  }
}
