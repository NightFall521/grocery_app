import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/cart/widgets/order_failed_popup.dart';
import 'package:grocery_app/screens/main/checkout_bottom_sheet/widgets/checkout_tile.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

final items = [
  ("Delivery", "Select Method", () {}),
  ("Payment", Image.asset("assets/pay.png", width: 22), () {}),
  ("Promo Code", "Pick discount", () {}),
  ("Total Cost", "\$13.97", () {}),
];

class CheckoutBottomSheet extends StatelessWidget {
  const CheckoutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(19),
          topRight: Radius.circular(19),
        ),
      ),
      padding: const EdgeInsets.only(left: 20, top: 25, bottom: 25, right: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TitleText(text: "Checkout"),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return CheckoutTile(item: items[index]);
            },
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "By placing an order you agree to our\n",
                    style: nonHighlightedStyle(),
                  ),
                  TextSpan(text: "Terms", style: highlightedStyle()),
                  TextSpan(text: " And", style: nonHighlightedStyle()),
                  TextSpan(text: " Conditions", style: highlightedStyle()),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: MainButton(
              text: "Place Order",
              onPressed: () => Navigator.of(context).pushReplacement(
                DialogRoute(
                  context: context,
                  builder: (context) => OrderFailedPopup(),
                ),
              ),

              // Navigator.of(context).pushReplacement(
              //   MaterialPageRoute(builder: (context) => OrderAcceptedScreen()),
              // ),
            ),
          ),
        ],
      ),
    );
  }
}

TextStyle highlightedStyle() {
  return TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0);
}

TextStyle nonHighlightedStyle() {
  return TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: Color(0xFF7C7C7C),
  );
}
