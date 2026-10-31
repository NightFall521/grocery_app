import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/cart_screen.dart';
import 'package:grocery_app/screens/main/explore_screen.dart';
import 'package:grocery_app/screens/main/favorite_screen.dart';
import 'package:grocery_app/screens/main/home_screen.dart';
import 'package:grocery_app/widgets/bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int i = 0;

  List<Widget> screens = [
    const HomeScreen(),
    const ExploreScreen(),
    const CartScreen(),
    const FavoriteScreen(),
    const ExploreScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: IndexedStack(index: i, children: screens),
        bottomNavigationBar: BottomNavBar(
          selectedIndex: i,
          onTap: (index) => setState(() => i = index),
        ),
      ),
    );
  }
}
