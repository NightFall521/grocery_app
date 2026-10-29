import 'package:flutter/material.dart';

class SubTitleText extends StatelessWidget {
  const SubTitleText({
    super.key,
    required this.text,
    this.color = const Color(0xFF828282),
    this.textAlign = TextAlign.left,
  });

  final String text;
  final Color color;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w600),
    );
  }
}
