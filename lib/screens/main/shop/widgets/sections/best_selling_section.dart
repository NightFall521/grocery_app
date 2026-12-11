import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/shop/widgets/section_title.dart';
import 'package:grocery_app/widgets/components/grocery/grocery_card.dart';

//? the shop screen's best selling section.

class BestSellingSection extends StatelessWidget {
  const BestSellingSection({super.key, required this.groceries});

  final List<Grocery> groceries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(text: "Best Selling", onPressed: () {}),
        SizedBox(height: 19),
        //? grocery items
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
