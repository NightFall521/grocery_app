import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/grocery/widgets/background_layer.dart';
import 'package:grocery_app/screens/main/grocery/widgets/content_layer.dart';

//? grocery screen, you get there when you click on a grocery item

class GroceryItemScreen extends StatelessWidget {
  const GroceryItemScreen({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //? image part
          BackgroundLayer(),
          //? infos part section
          ContentLayer(grocery: grocery),
        ],
      ),
    );
  }
}
