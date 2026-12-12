import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? header of favorite screen
class FavoriteHeaderSection extends StatelessWidget {
  const FavoriteHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleText(
          text: "Favorite",
          fontSize: 20,
          fontWeight: FontWeight.bold,
          gap: 0,
        ),
        SizedBox(height: 30),
        MyDivider(),
      ],
    );
  }
}
