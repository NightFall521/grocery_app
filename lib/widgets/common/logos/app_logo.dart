import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

//? white app logo

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset("assets/logo.svg");
  }
}
