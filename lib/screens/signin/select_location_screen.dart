import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grocery_app/screens/login/login_screen.dart';
import 'package:grocery_app/widgets/misc/main_button.dart';
import 'package:grocery_app/widgets/misc/my_back_button.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';

class SelectLocationScreen extends StatelessWidget {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 44),
            MyBackButton(),
            Expanded(flex: 44, child: SizedBox()),
            Center(child: SvgPicture.asset("assets/location.svg")),
            Expanded(flex: 40, child: SizedBox()),

            Center(child: TitleText(text: "Select Your Location")),
            Expanded(flex: 15, child: SizedBox()),
            Center(
              child: SubTitleText(
                text:
                    "Switch on your location to stay in tune with\nwhat's happening in your area",
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(flex: 89, child: SizedBox()),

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
                DropdownMenuItem(value: "Banasree", child: Text("Banasree")),
              ],
              onChanged: (value) {},
            ),
            Expanded(flex: 30, child: SizedBox()),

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
            Expanded(flex: 40, child: SizedBox()),

            MainButton(
              text: "Submit",
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              ),
            ),
            Expanded(flex: 64, child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
