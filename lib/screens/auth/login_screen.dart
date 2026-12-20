import 'package:flutter/material.dart';
import 'package:grocery_app/screens/auth/signup_screen.dart';
import 'package:grocery_app/screens/main/main_screen.dart';
import 'package:grocery_app/widgets/background_blur.dart';
import 'package:grocery_app/widgets/common/logos/app_logo_colored.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? login screen

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                    //? login header
                    Center(child: AppLogoColored()),
                    Spacer(flex: 100),
                    TitleText(text: "Login"),
                    Spacer(flex: 10),
                    SubTitleText(
                      text: "Enter your emails and password",
                      textAlign: TextAlign.center,
                    ),
                    Spacer(flex: 40),

                    //? email credential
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

                    //? forgot password
                    Align(
                      alignment: AlignmentGeometry.centerRight,
                      child: InkWell(
                        onTap: () {},
                        child: SubTitleText(
                          text: "Forgot Password?",
                          color: Color(0xFF181725),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Spacer(flex: 30),

                    //? action button
                    MainButton(
                      text: "Login",
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      ),
                    ),
                    Spacer(flex: 20),

                    //? navigate to signup
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SubTitleText(text: "Don't have an account? "),
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => SignUpScreen(),
                                  ),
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
          ],
        ),
      ),
    );
  }
}
