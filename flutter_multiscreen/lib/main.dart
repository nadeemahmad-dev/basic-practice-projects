
import 'package:flutter/material.dart';
import 'package:flutter_multiscreen/loginPage.dart';
import 'package:flutter_multiscreen/register.dart';

void main() {
  runApp( MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'login',
    routes:{
      'login': (context) => Mylogin(),
      'register':(context) => Register(),
    },
  ));
}


