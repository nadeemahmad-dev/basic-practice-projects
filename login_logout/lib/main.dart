import 'dart:ffi';


import 'package:flutter/material.dart';
import 'package:login_logout/HomePage.dart';
import 'package:login_logout/LoginPage.dart';
import 'package:login_logout/SignupPage.dart';
import 'package:login_logout/splashPage.dart';
import 'package:login_logout/ForgotPage.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'welcome',
    routes: {
      'login': (context) => LoginPage(),
      'signup':(context) => SignupPage(),
      'home':(context)=>HomePage(),
      'welcome':(context)=>WelcomeScreen(),
      'forgot':(context)=> ForgotPage(),

    },
  ));
}


