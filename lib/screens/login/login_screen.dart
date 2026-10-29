import 'package:flutter/material.dart';
import 'package:grocery_app/screens/login/signup_screen.dart';
import 'package:grocery_app/screens/main/main_screen.dart';
import 'package:grocery_app/widgets/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/misc/main_button.dart';
import 'package:grocery_app/widgets/misc/title_text.dart';
import 'package:grocery_app/widgets/screen_specific/onboarding_screen/sub_title_text.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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

              TitleText(text: "Login"),
              Expanded(flex: 10, child: SizedBox()),
              SubTitleText(
                text: "Enter your emails and password",
                textAlign: TextAlign.center,
              ),
              Expanded(flex: 40, child: SizedBox()),

              SubTitleText(text: "Email"),

              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  contentPadding: EdgeInsets.only(top: 16),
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

              Align(alignment: AlignmentGeometry.centerRight),
              Expanded(flex: 30, child: SizedBox()),

              MainButton(
                text: "Login",
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => MainScreen())),
              ),
              Expanded(flex: 20, child: SizedBox(height: 25)),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SubTitleText(text: "Don't have an account? "),
                    TextButton(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => SignUpScreen()),
                      ),
                      child: Text("Signup"),
                    ),
                  ],
                ),
              ),
              Expanded(flex: 150, child: SizedBox()),
            ],
          ),
        ),
      ),
    );
  }
}
