import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';

//? navigate to next screen

class ProceedButton extends StatelessWidget {
  const ProceedButton({super.key, required this.onTap});

  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: primaryColor,
        radius: 33,
        child: Icon(Icons.arrow_forward_ios, color: Colors.white),
      ),
    );
  }
}
