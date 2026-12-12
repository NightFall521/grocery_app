import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/grocery/grocery_item_screen.dart';
import 'package:grocery_app/widgets/components/grocery/grocery_add_button.dart';

//? grocery card, mainly used in shop screen

class GroceryCard extends StatelessWidget {
  const GroceryCard({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => GroceryItemScreen(grocery: grocery),
        ),
      ),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 174,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Color(0xFFE2E2E2)),
          // color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //? image
            Center(child: Image.asset(grocery.pictureURI, height: 80)),
            SizedBox(height: 30),
            //? grocery name
            Text(
              grocery.title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            //? unit quantity
            Text(
              grocery.subtitle,
              style: TextStyle(fontSize: 14, color: Color(0xFF7C7C7C)),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //? price
                Text(
                  "\$${grocery.price.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                //? add button
                GroceryAddButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
