import 'package:flutter/material.dart';
import 'package:grocery_app/screens/onboarding/widgets/onboarding_text_section.dart';
import 'package:grocery_app/screens/signin/signin_screen.dart';
import 'package:grocery_app/widgets/common/logos/app_logo.dart';
import 'package:grocery_app/widgets/common/main_button.dart';

//? onboarding screen

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //? image
          Image.asset("assets/onboarding.png"),
          Column(
            children: [
              // space for image
              Spacer(flex: 1),
              //? onboarding page content
              Expanded(
                flex: 1,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(30.0),
                    decoration: BoxDecoration(
                      backgroundBlendMode: BlendMode.overlay,
                      gradient: LinearGradient(
                        begin: AlignmentGeometry.topCenter,
                        end: AlignmentGeometry.bottomCenter,
                        colors: [Color(0x000E1727), Color(0xFF858585)],
                      ),
                    ),
                    child: Column(
                      children: [
                        //? logo
                        Spacer(flex: 31),
                        AppLogo(),
                        Spacer(flex: 35),
                        //? text
                        OnboardingTextSection(),
                        Spacer(flex: 40),

                        //? action button
                        MainButton(
                          text: "Get Started",
                          onPressed: () =>
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => SigninScreen(),
                                ),
                              ),
                        ),
                        Spacer(flex: 90),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
