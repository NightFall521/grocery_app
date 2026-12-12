import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/shop/widgets/location_label.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/common/search_field.dart';

//? the shop screen's header
class ShopHeaderSection extends StatelessWidget {
  const ShopHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //? logo
        Center(child: AppLogoColored()),
        SizedBox(height: 20),
        //? location label
        LocationLabel(),
        SizedBox(height: 20),
        //? search field
        SearchField(),
        SizedBox(height: 30),
      ],
    );
  }
}
