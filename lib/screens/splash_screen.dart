import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_verboose.dart';

//? splash screen

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: primaryColor),
          Center(child: AppLogoVerboose()),
        ],
      ),
    );
  }
}
