import 'package:flutter/material.dart';
import 'package:grocery_app/screens/onboarding/widgets/onboarding_title_text.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';

//? onboarding screen text content
class OnboardingTextSection extends StatelessWidget {
  const OnboardingTextSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OnboardingTitleText(
          text: "Welcome to our store",
          color: Colors.white,
          fontSize: 48,
        ),
        SubTitleText(
          text: "Get your groceries in as fast as one hour",
          color: Colors.white70,
        ),
      ],
    );
  }
}
