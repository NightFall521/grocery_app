import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/cart/widgets/cart_items.dart';
import 'package:grocery_app/screens/main/cart/widgets/my_cart_title.dart';
import 'package:grocery_app/screens/main/checkout_bottom_sheet/payment_bottom_sheet.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';

//? cart screen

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
              //? header
              MyCartTitle(),
              SizedBox(height: 30),
              MyDivider(),
              //? cart items
              CartItems(),
              //? action button
              MainButton(
                text: "Go to Checkout",
                onPressed: () => Navigator.of(context).push(
                  ModalBottomSheetRoute(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(19),
                      ),
                    ),

                    clipBehavior: Clip.antiAlias,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      return const PaymentBottomSheet();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
