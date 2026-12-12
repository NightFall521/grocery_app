import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/explore/widgets/explore_header_section.dart';
import 'package:grocery_app/screens/main/explore/widgets/product_categories_items.dart';

//? explore screen
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [ExploreHeaderSection(), ProductCategoriesItems()],
          ),
        ),
      ),
    );
  }
}
