import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/screens/main/product_category/widgets/grocery_card_grid.dart';
import 'package:grocery_app/screens/main/product_category/widgets/upper_row.dart';

//? product category screen, accessible from explore screen

class ProductCategoryScreen extends StatelessWidget {
  const ProductCategoryScreen({super.key, required this.category});

  final ProductCategory category;

  @override
  Widget build(BuildContext context) {
    //! logic on update loop
    //TODO: to be moved onto groceries controller when implemented
    final filteredGroceries = groceries
        .where((element) => element.category == category)
        .toList();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              //? the screen header section
              UpperRow(category: category),
              SizedBox(height: 16),
              //? groceries
              GroceryCardGrid(filteredGroceries: filteredGroceries),
            ],
          ),
        ),
      ),
    );
  }
}
