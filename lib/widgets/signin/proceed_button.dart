import 'package:flutter/material.dart';

class ProceedButton extends StatelessWidget {
  const ProceedButton({super.key, required this.onTap});

  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Color(0xFF53B175),
        radius: 33,
        child: Icon(Icons.arrow_forward_ios, color: Colors.white),
      ),
    );
  }
}
