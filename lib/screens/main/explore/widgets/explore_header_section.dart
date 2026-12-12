import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/explore/widgets/find_products_title.dart';
import 'package:grocery_app/widgets/common/search_field.dart';

//? explore screen's header

class ExploreHeaderSection extends StatelessWidget {
  const ExploreHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FindProductsTitle(),
        SizedBox(height: 24),
        SearchField(),
        SizedBox(height: 16),
      ],
    );
  }
}
