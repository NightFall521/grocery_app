import 'package:flutter/material.dart';

class SubTitleText extends StatelessWidget {
  const SubTitleText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 16)),
    );
  }
}
