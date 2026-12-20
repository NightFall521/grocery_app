import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/code_screen.dart';
import 'package:grocery_app/screens/signin/widgets/kyboard/keyboard_widget.dart';
import 'package:grocery_app/screens/signin/widgets/phone_text_field.dart';
import 'package:grocery_app/screens/signin/widgets/proceed_button.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? phone number screen, used to enter phone number to receive confirmation code
class PhoneNumberScreen extends StatelessWidget {
  const PhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: BackgroundBlur()),

          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 595,
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(
                      left: 24,
                      bottom: 24,
                      right: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        //? header
                        SizedBox(height: 44),
                        MyBackButton(),
                        Spacer(flex: 66),

                        //? title
                        TitleText(text: "Enter your mobile number"),
                        Spacer(flex: 26),
                        SubTitleText(text: "Mobile Number"),
                        //? phone text field
                        Hero(
                          tag: "phone",
                          child: Material(
                            color: Colors.transparent,
                            child: PhoneTextField(),
                          ),
                        ),
                        Spacer(flex: 222),

                        //? go to confirmation code screen
                        Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: ProceedButton(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => CodeScreen(),
                              ),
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
          ),
        ],
      ),
    );
  }
}
