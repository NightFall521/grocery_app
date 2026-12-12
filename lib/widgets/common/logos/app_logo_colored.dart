import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

//? colored svg logo

class AppLogoColored extends StatelessWidget {
  const AppLogoColored({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset("assets/logo_colored.svg");
  }
}
