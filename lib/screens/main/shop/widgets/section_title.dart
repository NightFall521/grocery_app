import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? all sections in shop screen have a section title

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TitleText(text: text),
        TextButton(
          onPressed: onPressed,
          child: Text(
            "See all",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
