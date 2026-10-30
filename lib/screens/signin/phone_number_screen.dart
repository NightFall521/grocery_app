import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/code_screen.dart';
import 'package:grocery_app/widgets/misc/my_back_button.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';
import 'package:grocery_app/widgets/screen_specific/signin/kyboard/keyboard_widget.dart';
import 'package:grocery_app/widgets/screen_specific/signin/phone_text_field.dart';
import 'package:grocery_app/widgets/screen_specific/signin/proceed_button.dart';

class PhoneNumberScreen extends StatelessWidget {
  const PhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 595,
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 24, bottom: 24, right: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  SizedBox(height: 44),
                  MyBackButton(),
                  Expanded(flex: 66, child: SizedBox()),

                  TitleText(text: "Enter your mobile number"),
                  Expanded(flex: 26, child: SizedBox()),
                  SubTitleText(text: "Mobile Number"),
                  Hero(
                    tag: "phone",
                    child: Material(
                      color: Colors.transparent,
                      child: PhoneTextField(),
                    ),
                  ),
                  Expanded(flex: 222, child: SizedBox()),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: ProceedButton(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => CodeScreen()),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(flex: 300, child: KeyboardWidget()),
        ],
      ),
    );
  }
}
