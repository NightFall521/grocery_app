import 'package:flutter/material.dart';
import 'package:grocery_app/screens/login/login_screen.dart';
import 'package:grocery_app/widgets/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/misc/main_button.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: AppLogoColored()),

              Expanded(flex: 100, child: SizedBox()),

              TitleText(text: "Sign Up"),

              Expanded(flex: 10, child: SizedBox()),

              SubTitleText(text: "Enter your credentials to continue"),

              Expanded(flex: 40, child: SizedBox()),

              SubTitleText(text: "Username"),

              TextField(
                decoration: InputDecoration(
                  hintText: "Username",
                  contentPadding: EdgeInsets.only(bottom: 10),
                ),
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              Expanded(flex: 30, child: SizedBox()),

              SubTitleText(text: "Email"),

              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  contentPadding: EdgeInsets.only(top: 16),
                  suffixIcon: Icon(Icons.check, color: Colors.green),
                ),
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              Expanded(flex: 30, child: SizedBox()),

              SubTitleText(text: "Password"),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  contentPadding: EdgeInsets.only(top: 16),
                  suffixIcon: Icon(Icons.visibility_off),
                ),
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              Expanded(flex: 20, child: SizedBox()),

              SubTitleText(
                text:
                    "By continuing you agree to our Terms of Service\nand Privacy Policy.",
              ),

              Expanded(flex: 30, child: SizedBox()),

              MainButton(text: "Sign Up", onPressed: () {}),

              Expanded(flex: 20, child: SizedBox()),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SubTitleText(text: "Already have an account?"),
                    TextButton(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      ),
                      child: Text("Login"),
                    ),
                  ],
                ),
              ),

              Expanded(flex: 100, child: SizedBox()),
            ],
          ),
        ),
      ),
    );
  }
}
