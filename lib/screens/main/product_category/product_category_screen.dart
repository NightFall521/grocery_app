import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';
import 'package:grocery_app/widgets/components/grocery/grocery_card.dart';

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyBackButton(),
                  TitleText(
                    text: "Beverages",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    gap: 0,
                  ),
                  IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                ],
              ),
              SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 20,
                    childAspectRatio: 173 / 248,
                  ),
                  itemCount: filteredGroceries.length,
                  itemBuilder: (context, index) =>
                      GroceryCard(grocery: filteredGroceries[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
