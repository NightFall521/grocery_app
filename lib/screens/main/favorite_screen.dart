import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/widgets/misc/my_divider.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/main/grocery_row.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = groceries
        .where((element) => element.category == ProductCategory.beverages)
        .toList();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              TitleText(text: "My Cart"),
              SizedBox(height: 30),
              MyDivider(),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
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
