import 'package:flutter/material.dart';
import 'package:grocery_app/screens/auth/login_screen.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? signup screen

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: BackgroundBlur()),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //? header section
                    Center(child: AppLogoColored()),
                    Spacer(flex: 100),
                    TitleText(text: "Sign Up"),
                    Spacer(flex: 10),
                    SubTitleText(text: "Enter your credentials to continue"),
                    Spacer(flex: 40),

                    //? username credential
                    SubTitleText(text: "Username"),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Username",
                        contentPadding: EdgeInsets.only(bottom: 10),
                      ),
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Spacer(flex: 30),

                    //? email credential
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
                    Spacer(flex: 30),

                    //? password credential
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

                    //? terms of service phrase
                    SubTitleText(
                      text:
                          "By continuing you agree to our Terms of Service\nand Privacy Policy.",
                    ),
                    Spacer(flex: 30),

                    //? action button
                    MainButton(text: "Sign Up", onPressed: () {}),
                    Spacer(flex: 20),

                    //? navigate to login button
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SubTitleText(text: "Already have an account?"),
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                ),
                            child: Text("Login"),
                          ),
                        ],
                      ),
                    ),
                    Spacer(flex: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
