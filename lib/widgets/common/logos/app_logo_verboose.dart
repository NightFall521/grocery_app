import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

//? verboose logo white

class AppLogoVerboose extends StatelessWidget {
  const AppLogoVerboose({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset("assets/logo_verboose.svg");
  }
}
