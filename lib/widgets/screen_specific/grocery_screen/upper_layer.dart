import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/grocery_screen/top_container_content.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';

class UpperLayer extends StatelessWidget {
  const UpperLayer({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 325, child: TopContainerContent()),
          Expanded(
            flex: 508,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TitleText(text: grocery.title),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite_border),
                    ),
                  ],
                ),
                SubTitleText(text: grocery.subtitle),

                Row(
                  children: [
                    // OrderCounterButton(),
                    TitleText(text: "\$${grocery.price.toStringAsFixed(2)}"),
                  ],
                ),

                Divider(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
