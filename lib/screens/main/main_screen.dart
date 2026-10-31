import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/bottom_nav_bar.dart';
import 'package:grocery_app/screens/main/cart/cart_screen.dart';
import 'package:grocery_app/screens/main/explore/explore_screen.dart';
import 'package:grocery_app/screens/main/favorite/favorite_screen.dart';
import 'package:grocery_app/screens/main/profile/profile_screen.dart';
import 'package:grocery_app/screens/main/shop/shop_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int i = 0;

  List<Widget> screens = [
    const ShopScreen(),
    const ExploreScreen(),
    const CartScreen(),
    const FavoriteScreen(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: i, children: screens),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: i,
        onTap: (index) => setState(() => i = index),
      ),
    );
  }
}
