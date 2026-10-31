import 'package:flutter/material.dart';
import 'package:grocery_app/data/cart_item.dart';
import 'package:grocery_app/screens/main/grocery/widgets/upper_layer/order_counter_button.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key, required this.cartItem});

  final CartItem cartItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(cartItem.pictureURI, height: 80, width: 80),
                SizedBox(width: 30),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TitleText(
                            text: cartItem.title,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),

                      TitleText(
                        text: cartItem.subtitle,
                        color: Color(0xFF7C7C7C),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [OrderCounterButton()],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {},
                      customBorder: const CircleBorder(),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: const Icon(Icons.close),
                      ),
                    ),
                    TitleText(
                      text: "\$${cartItem.price.toStringAsFixed(2)}",
                      fontSize: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        MyDivider(),
      ],
    );
  }
}
