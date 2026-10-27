import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/app_logo_verboose.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Color(0xFF53B175)),
          Center(child: AppLogoVerboose()),
        ],
      ),
    );
  }
}
