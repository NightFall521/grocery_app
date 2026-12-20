import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? order accepted screen
class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final imageWidth = MediaQuery.of(context).size.width * 0.65;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: BackgroundBlur()),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Spacer(flex: 134),
                    //? checkmark image
                    Image.asset("assets/checkmark.png", width: imageWidth),
                    Spacer(flex: 66),

                    //? some talking
                    SizedBox(
                      width: 278,
                      child: TitleText(
                        text: "Your Order has been accepted",
                        fontSize: 28,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 278,
                      child: TitleText(
                        text:
                            "Your items has been placed and is on its way to being processed",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF7C7C7C),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Spacer(flex: 134),

                    //? action buttons
                    MainButton(text: "Track Order", onPressed: () {}),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: TitleText(text: "Back to home", fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
