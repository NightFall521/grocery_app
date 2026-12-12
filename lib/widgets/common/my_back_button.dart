import 'package:flutter/material.dart';

//? back button

class MyBackButton extends StatelessWidget {
  const MyBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).pop(),
      child: Icon(Icons.arrow_back_ios, size: 22, color: Colors.black),
    );
  }
}
