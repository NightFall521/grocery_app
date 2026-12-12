import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? cart screen's header

class MyCartTitle extends StatelessWidget {
  const MyCartTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return TitleText(
      text: "My Cart",
      fontSize: 20,
      fontWeight: FontWeight.bold,
      gap: 0,
    );
  }
}
