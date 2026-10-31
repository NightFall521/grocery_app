import 'package:flutter/material.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/screens/main/explore/product_category_widget.dart';
import 'package:grocery_app/widgets/common/search_field.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              TitleText(
                text: "Find Products",
                fontSize: 20,
                fontWeight: FontWeight.bold,
                gap: 0,
              ),
              SizedBox(height: 24),
              SearchField(),
              SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 20,
                    childAspectRatio: 175 / 189,
                  ),
                  itemCount: ProductCategory.values.length,
                  itemBuilder: (context, index) => ProductCategoryWidget(
                    category: ProductCategory.values[index],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
