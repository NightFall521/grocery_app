import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/widgets/misc/my_divider.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/main/cart_item_widget.dart';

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
              TitleText(text: "My Cart"),
              SizedBox(height: 30),
              MyDivider(),
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) =>
                      CartItemWidget(cartItem: cartItems[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
