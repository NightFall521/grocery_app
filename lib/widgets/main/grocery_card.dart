import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/widgets/main/grocery_add_button.dart';

class GroceryCard extends StatelessWidget {
  const GroceryCard({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Image.asset(grocery.pictureURI),
          Text(
            grocery.title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          Text(
            grocery.subtitle,
            style: TextStyle(fontSize: 14, color: Color(0xFF7C7C7C)),
          ),
          Row(
            children: [
              Text(
                "\$${grocery.price.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              GroceryAddButton(),
            ],
          ),
        ],
      ),
    );
  }
}
