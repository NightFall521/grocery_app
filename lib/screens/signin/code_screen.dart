import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/select_location_screen.dart';
import 'package:grocery_app/screens/signin/widgets/kyboard/keyboard_widget.dart';
import 'package:grocery_app/screens/signin/widgets/proceed_button.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? confirmation code screen

class CodeScreen extends StatelessWidget {
  const CodeScreen({super.key});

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
                        TitleText(text: "Enter your 4-digit code"),
                        Spacer(flex: 26),
                        SubTitleText(text: "Code"),

                        //? code field
                        TextField(
                          decoration: InputDecoration(
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        Spacer(flex: 222),

                        //? go to select location screen
                        Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: ProceedButton(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => SelectLocationScreen(),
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
