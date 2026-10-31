import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/cart/widgets/cart_items.dart';
import 'package:grocery_app/screens/main/cart/widgets/my_cart_title.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              MyCartTitle(),
              SizedBox(height: 30),
              MyDivider(),
              CartItems(),
            ],
          ),
        ),
      ),
    );
  }
}
