import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/cart/order_accepted_screen.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? order failed popup

class OrderFailedPopup extends StatelessWidget {
  const OrderFailedPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 550),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //? close button
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close),
                ),
              ),
              //? image
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Image.asset("assets/groceries.png"),
              ),
              Spacer(flex: 50),
              //? informing the user
              TitleText(text: "Oops! Order Failed", fontSize: 28),
              TitleText(
                text: "Something went terribly wrong.",
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF7C7C7C),
              ),
              Spacer(flex: 60),
              //? action buttons
              MainButton(
                text: "Please Try Again",
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => OrderAcceptedScreen(),
                    ),
                  );
                },
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: TitleText(text: "Back to home", fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
