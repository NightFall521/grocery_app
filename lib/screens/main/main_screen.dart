import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/home_screen.dart';
import 'package:grocery_app/widgets/bottom_nav_bar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: HomeScreen(), bottomNavigationBar: BottomNavBar()),
    );
  }
}
