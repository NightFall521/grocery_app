import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/onboarding_screen/sub_title_text.dart';
import 'package:grocery_app/widgets/onboarding_screen/title_text.dart';
import 'package:grocery_app/widgets/signin/facebook_button.dart';
import 'package:grocery_app/widgets/signin/google_button.dart';
import 'package:grocery_app/widgets/signin/phone_text_field.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/food.png"),
            Expanded(flex: 50, child: SizedBox()),
            TitleText(text: "Get your groceries with nectar"),
            Expanded(flex: 30, child: SizedBox()),
            PhoneTextField(),
            Expanded(flex: 40, child: SizedBox()),

            // TextField
            Center(
              child: SubTitleText(
                text: "Or connect with social media",
                color: Color(0xFF828282),
              ),
            ),
            Expanded(flex: 38, child: SizedBox()),

            GoogleButton(),
            Expanded(flex: 20, child: SizedBox()),

            FacebookButton(),
            Expanded(flex: 70, child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
