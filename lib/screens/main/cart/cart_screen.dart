import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/screens/main/cart/widgets/cart_item_widget.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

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
              TitleText(
                text: "My Cart",
                fontSize: 20,
                fontWeight: FontWeight.bold,
                gap: 0,
              ),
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
