import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';

class GroceryAddButton extends StatelessWidget {
  const GroceryAddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.add, size: 17, color: Colors.white),
      ),
    );
  }
}
