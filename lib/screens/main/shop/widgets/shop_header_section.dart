import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/shop/widgets/location_label.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/common/search_field.dart';

class ShopHeaderSection extends StatelessWidget {
  const ShopHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: AppLogoColored()),
        SizedBox(height: 20),
        LocationLabel(),
        SizedBox(height: 20),
        SearchField(),
        SizedBox(height: 30),
      ],
    );
  }
}
