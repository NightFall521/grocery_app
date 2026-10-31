import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/screens/main/grocery/widgets/bottom_layer.dart';
import 'package:grocery_app/screens/main/grocery/widgets/upper_layer.dart';

class GroceryScreen extends StatelessWidget {
  const GroceryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BottomLayer(),
          UpperLayer(grocery: groceries[1]),
        ],
      ),
    );
  }
}
