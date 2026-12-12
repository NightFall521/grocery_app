import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/screens/main/cart/widgets/cart_item_widget.dart';

//? cart items

class CartItems extends StatelessWidget {
  const CartItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) =>
            CartItemWidget(cartItem: cartItems[index]),
      ),
    );
  }
}
