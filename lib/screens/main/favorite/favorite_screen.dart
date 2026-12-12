import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/screens/main/favorite/widgets/favorite_header_section.dart';
import 'package:grocery_app/screens/main/favorite/widgets/grocery_row.dart';

//? favorite screen

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //! update on build state
    //TODO: to be moved onto groceries controller when implemented
    final items = groceries
        .where((element) => element.category == ProductCategory.beverages)
        .toList();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              //? favorite header
              FavoriteHeaderSection(),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      //? favorite groceries
                      GroceryRow(grocery: items[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
