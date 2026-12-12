import 'package:flutter/material.dart';
import 'package:grocery_app/data/product_category.dart';
import 'package:grocery_app/screens/main/product_category/product_category_screen.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? product category widget, mainly used in cart screen
class ProductCategoryWidget extends StatelessWidget {
  const ProductCategoryWidget({super.key, required this.category});

  final ProductCategory category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ProductCategoryScreen(category: category),
        ),
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(25, 25, 25, 26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          //? colored border
          border: Border.all(
            color: category.color.withOpacity(category.strokeOpacity),
          ),
          //? colored container
          color: category.color.withOpacity(category.containerOpacity),
        ),
        child: Column(
          children: [
            //? category image
            Image.asset(
              "assets/food_categories/${category.photoName}.png",
              height: 84,
            ),
            SizedBox(height: 18),

            //? category name
            TitleText(
              text: category.label,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
