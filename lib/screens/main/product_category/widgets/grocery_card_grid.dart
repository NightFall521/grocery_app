import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/widgets/components/grocery/grocery_card.dart';

//? groceries card grid

class GroceryCardGrid extends StatelessWidget {
  const GroceryCardGrid({super.key, required this.filteredGroceries});

  final List<Grocery> filteredGroceries;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 20,
          childAspectRatio: 173 / 248,
        ),
        itemCount: filteredGroceries.length,
        itemBuilder: (context, index) =>
            //? element here
            GroceryCard(grocery: filteredGroceries[index]),
      ),
    );
  }
}
