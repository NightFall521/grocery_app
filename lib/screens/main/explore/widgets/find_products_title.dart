import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? title in explore screen header
class FindProductsTitle extends StatelessWidget {
  const FindProductsTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return TitleText(
      text: "Find Products",
      fontSize: 20,
      fontWeight: FontWeight.bold,
      gap: 0,
    );
  }
}
