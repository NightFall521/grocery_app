import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/shop/widgets/groceries_category_widget.dart';
import 'package:grocery_app/screens/main/shop/widgets/section_title.dart';
import 'package:grocery_app/widgets/components/grocery/grocery_card.dart';

class GroceriesSection extends StatelessWidget {
  const GroceriesSection({super.key, required this.groceries});

  final List<Grocery> groceries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(text: "Groceries", onPressed: () {}),
        SizedBox(height: 19),
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              GroceriesCategoryWidget(
                imagePath: "assets/shop/pulses.png",
                color: Color(0xFFF8A44C),
                name: "Pulses",
              ),
              SizedBox(width: 15),
              GroceriesCategoryWidget(
                imagePath: "assets/shop/rice.png",
                color: Color(0xFF53B175),
                name: "Rice",
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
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
