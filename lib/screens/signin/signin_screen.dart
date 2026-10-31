import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/phone_number_screen.dart';
import 'package:grocery_app/screens/signin/widgets/facebook_button.dart';
import 'package:grocery_app/screens/signin/widgets/google_button.dart';
import 'package:grocery_app/screens/signin/widgets/phone_text_field.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            "assets/food.png",
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(flex: 50, child: SizedBox()),
                  TitleText(
                    text: "Get your groceries with nectar",
                    textAlign: TextAlign.left,
                  ),
                  const Expanded(flex: 30, child: SizedBox()),
                  Hero(
                    tag: "phone",
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PhoneNumberScreen(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: const PhoneTextField(interactive: false),
                      ),
                    ),
                  ),
                  const Expanded(flex: 40, child: SizedBox()),
                  Center(
                    child: SubTitleText(
                      text: "Or connect with social media",
                      color: const Color(0xFF828282),
                    ),
                  ),
                  const Expanded(flex: 38, child: SizedBox()),
                  GoogleButton(),
                  const Expanded(flex: 20, child: SizedBox()),
                  FacebookButton(),
                  const Expanded(flex: 70, child: SizedBox()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
