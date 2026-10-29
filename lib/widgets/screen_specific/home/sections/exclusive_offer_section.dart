import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/widgets/screen_specific/home/section_title.dart';
import 'package:grocery_app/widgets/screen_specific/main/grocery_card.dart';

class ExclusiveOfferSection extends StatelessWidget {
  const ExclusiveOfferSection({super.key, required this.groceries});

  final List<Grocery> groceries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(text: "Exclusive Offer", onPressed: () {}),
        SizedBox(height: 19),
        SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: groceries.length,
            separatorBuilder: (context, index) => const SizedBox(width: 15),
            itemBuilder: (context, index) =>
                GroceryCard(grocery: groceries[index]),
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
