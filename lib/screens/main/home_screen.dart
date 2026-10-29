import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/widgets/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/misc/search_field.dart';
import 'package:grocery_app/widgets/screen_specific/home/banner_widget.dart';
import 'package:grocery_app/widgets/screen_specific/home/location_label.dart';
import 'package:grocery_app/widgets/screen_specific/home/sections/best_selling_section.dart';
import 'package:grocery_app/widgets/screen_specific/home/sections/exclusive_offer_section.dart';
import 'package:grocery_app/widgets/screen_specific/home/sections/groceries_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: AppLogoColored()),
                SizedBox(height: 20),
                LocationLabel(),
                SizedBox(height: 20),
                SearchField(),
                SizedBox(height: 30),

                BannerWidget(banners: "assets/banners/1.png"),
                ExclusiveOfferSection(groceries: groceries),
                BestSellingSection(groceries: groceries),
                GroceriesSection(groceries: groceries),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
