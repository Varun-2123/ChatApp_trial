import 'dart:async';

import 'package:chatroom_trial/domain/services/firebase/Authentication/LoggedIn.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});
  @override
  State<StatefulWidget> createState() => SplashscreenState();
}

class SplashscreenState extends State<Splashscreen> {
  static const String field1 = "Login";
  @override
  void initState() {
    super.initState();
    checkerFunction();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  void checkerFunction() async {
    Timer(Duration(milliseconds: 2900), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Loggedin.nextRoute()),
        );
      }
    });
  }
}
