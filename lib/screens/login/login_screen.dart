import 'package:flutter/material.dart';
import 'package:grocery_app/screens/login/signup_screen.dart';
import 'package:grocery_app/screens/main/main_screen.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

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
              Spacer(flex: 100),

              TitleText(text: "Login"),
              Spacer(flex: 10),
              SubTitleText(
                text: "Enter your emails and password",
                textAlign: TextAlign.center,
              ),
              Spacer(flex: 40),

              SubTitleText(text: "Email"),

              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  contentPadding: EdgeInsets.only(top: 16),
                ),
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              Spacer(flex: 30),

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
              Spacer(flex: 20),

              Align(alignment: AlignmentGeometry.centerRight),
              Spacer(flex: 30),

              MainButton(
                text: "Login",
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => MainScreen())),
              ),
              Spacer(flex: 20),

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
              Spacer(flex: 150),
            ],
          ),
        ),
      ),
    );
  }
}
