import 'package:flutter/material.dart';
import 'package:adhd_app/temp/auth/login_page.dart';
import 'package:adhd_app/temp/auth/register_page.dart';

import 'intro_page.dart';

class AuthPageCheck extends StatefulWidget {
  const AuthPageCheck({super.key});

  @override
  State<AuthPageCheck> createState() => _AuthPageCheckState();
}

class _AuthPageCheckState extends State<AuthPageCheck> {
  bool showLoginPage = true;

  void toggelScreen() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return WillPopScope(
          onWillPop: ()async{
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const IntroScreen(),
              ),
            );
            return false;
          },
          child: LoginPage(showLoginPage: toggelScreen));
    } else {
      return WillPopScope(
        onWillPop: ()async{
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const IntroScreen(),
            ),
          );
          return false;
        },
        child: RegisterPage(
          showSignUpPage: toggelScreen,
        ),
      );
    }
  }
}
