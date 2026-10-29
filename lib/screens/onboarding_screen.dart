import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/signin_screen.dart';
import 'package:grocery_app/widgets/logos/app_logo.dart';
import 'package:grocery_app/widgets/misc/main_button.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/onboarding_title_text.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';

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
              Expanded(flex: 1, child: SizedBox()),
              Expanded(
                flex: 1,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      children: [
                        Expanded(flex: 31, child: SizedBox()),
                        AppLogo(),
                        Expanded(flex: 35, child: SizedBox()),
                        OnboardingTitleText(
                          text: "Welcome to our store",
                          color: Colors.white,
                          fontSize: 48,
                        ),
                        SubTitleText(
                          text: "Get your groceries in as fast as one hour",
                          color: Colors.white70,
                        ),
                        Expanded(flex: 40, child: SizedBox()),

                        MainButton(
                          text: "Get Started",
                          onPressed: () =>
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => SigninScreen(),
                                ),
                              ),
                        ),
                        Expanded(flex: 90, child: SizedBox()),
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
