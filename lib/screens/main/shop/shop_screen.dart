import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/screens/main/shop/widgets/sections/banner_widget.dart';
import 'package:grocery_app/screens/main/shop/widgets/sections/best_selling_section.dart';
import 'package:grocery_app/screens/main/shop/widgets/sections/exclusive_offer_section.dart';
import 'package:grocery_app/screens/main/shop/widgets/sections/groceries_section.dart';
import 'package:grocery_app/screens/main/shop/widgets/shop_header_section.dart';

//? the shop screen

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //? the sections
              ShopHeaderSection(),
              BannerWidget(
                banners: [
                  "assets/banners/1.png",
                  "assets/banners/1.png",
                  "assets/banners/1.png",
                ],
              ),
              ExclusiveOfferSection(groceries: exclusiveOffers),
              BestSellingSection(groceries: bestSelling),
              GroceriesSection(groceries: groceries),
            ],
          ),
        ),
      ),
    );
  }
}
