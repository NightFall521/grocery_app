import 'package:flutter/material.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/widgets/components/product_category/product_category_widget.dart';

//? explore screen's product categories grid
class ProductCategoriesItems extends StatelessWidget {
  const ProductCategoriesItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 20,
          childAspectRatio: 175 / 189,
        ),
        itemCount: ProductCategory.values.length,
        itemBuilder: (context, index) =>
            ProductCategoryWidget(category: ProductCategory.values[index]),
      ),
    );
  }
}
