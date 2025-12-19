import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
   whereToGo();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
      body: Center(
        child: Container(
          child: Icon(Icons.account_circle,size: 80,),

        ),
      ),
    );
  }

  void whereToGo() {
    Timer(Duration(seconds: 4), () async {
      var peref=await SharedPreferences.getInstance();
      var value=peref.getBool('key');
      if(value!=null){
        if(value==true){
          Navigator.pushReplacementNamed(context, 'home');
        }
        else{
          Navigator.pushReplacementNamed(context, 'login');
        }
      }
      else{
        Navigator.pushReplacementNamed(context, 'login');
      }
    });
  }
}
