import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/screens/main/product_category/widgets/grocery_card_grid.dart';
import 'package:grocery_app/screens/main/product_category/widgets/upper_row.dart';

class ProductCategoryScreen extends StatelessWidget {
  const ProductCategoryScreen({super.key, required this.category});

  final ProductCategory category;

  @override
  Widget build(BuildContext context) {
    final filteredGroceries = groceries
        .where((element) => element.category == category)
        .toList();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              UpperRow(),
              SizedBox(height: 16),
              GroceryCardGrid(filteredGroceries: filteredGroceries),
            ],
          ),
        ),
      ),
    );
  }
}
