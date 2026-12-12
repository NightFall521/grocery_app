import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? product category screen's header
class UpperRow extends StatelessWidget {
  const UpperRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyBackButton(),
        TitleText(
          text: "Beverages",
          fontSize: 20,
          fontWeight: FontWeight.bold,
          gap: 0,
        ),
        //? not the same in Figma since there are some inconsitencies
        //TODO: implement searching
        IconButton(onPressed: () {}, icon: Icon(Icons.search)),
      ],
    );
  }
}
