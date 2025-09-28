// ignore_for_file: file_names

import 'package:chatroom_trial/repository/screens/homescreen/homescreen.dart';
import 'package:chatroom_trial/repository/screens/loginscreen/loginscreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loggedin {
  static Widget nextRoute() {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data != null) {
          return Homescreen();
        }
        return Loginscreen();
      },
    );
  }
}
