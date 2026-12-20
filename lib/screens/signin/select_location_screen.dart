import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grocery_app/screens/auth/login_screen.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? select location screen

class SelectLocationScreen extends StatelessWidget {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: BackgroundBlur()),

          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //? header
                  SizedBox(height: 44),
                  MyBackButton(),
                  Spacer(flex: 44),
                  Center(child: SvgPicture.asset("assets/location.svg")),
                  Spacer(flex: 40),

                  //? title
                  Center(child: TitleText(text: "Select Your Location")),
                  Spacer(flex: 15),
                  Center(
                    child: SubTitleText(
                      text:
                          "Switch on your location to stay in tune with\nwhat's happening in your area",
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Spacer(flex: 89),

                  //? select zone
                  SubTitleText(text: "Your Zone"),
                  DropdownButtonFormField<String>(
                    initialValue: "Banasree",
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE5E5E5)),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: const [
                      DropdownMenuItem(
                        value: "Banasree",
                        child: Text("Banasree"),
                      ),
                    ],
                    onChanged: (value) {},
                  ),
                  Spacer(flex: 30),

                  //? select area
                  SubTitleText(text: "Your Area"),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      hintText: "Types of your area",
                      hintStyle: TextStyle(color: Color(0xFFB0B0B0)),
                      border: InputBorder.none,
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE5E5E5)),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: const [],
                    onChanged: (value) {},
                  ),
                  Spacer(flex: 40),

                  //? action button
                  MainButton(
                    text: "Submit",
                    onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                      (route) => false,
                    ),
                  ),
                  Spacer(flex: 64),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
