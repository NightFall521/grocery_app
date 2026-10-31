import 'package:flutter/material.dart';
import 'package:grocery_app/screens/onboarding/widgets/onboarding_text_section.dart';
import 'package:grocery_app/screens/signin/signin_screen.dart';
import 'package:grocery_app/widgets/common/logos/app_logo.dart';
import 'package:grocery_app/widgets/common/main_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/onboarding.png"),
          Column(
            children: [
              Spacer(flex: 1),
              Expanded(
                flex: 1,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      children: [
                        Spacer(flex: 31),
                        AppLogo(),
                        Spacer(flex: 35),
                        OnboardingTextSection(),
                        Spacer(flex: 40),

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
