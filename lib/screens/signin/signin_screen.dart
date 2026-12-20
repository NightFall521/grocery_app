import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/phone_number_screen.dart';
import 'package:grocery_app/screens/signin/widgets/facebook_button.dart';
import 'package:grocery_app/screens/signin/widgets/google_button.dart';
import 'package:grocery_app/screens/signin/widgets/phone_text_field.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? signin screen, this screen gives the option of continuing with google,
//? facebook accounts and phone number confirmation
class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //? illustrative image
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
                  //? title
                  const Spacer(flex: 50),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TitleText(
                          text: "Get your groceries with nectar",
                          textAlign: TextAlign.left,
                        ),
                      ),

                      Spacer(flex: 1),
                    ],
                  ),
                  const Spacer(flex: 30),

                  //? go to phone number screen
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
                  const Spacer(flex: 40),

                  //? with google or facebook
                  Center(
                    child: SubTitleText(
                      text: "Or connect with social media",
                      color: const Color(0xFF828282),
                    ),
                  ),
                  const Spacer(flex: 38),
                  // google
                  GoogleButton(),
                  const Spacer(flex: 20),
                  // facebook
                  FacebookButton(),
                  const Spacer(flex: 70),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
