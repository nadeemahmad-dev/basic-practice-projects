import 'dart:async';

import 'package:flutter/material.dart';
import 'package:project_1/screens/onboard1.dart';
import 'package:project_1/utils/style.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 3), () { 
      Navigator.push(context, MaterialPageRoute(builder: (context)=>const BoardScreen1() ));
    });
  }  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        Center(
          child: Column(
            children: [
              Image.asset('assets/images/icon.png', height: 100,),
              const SizedBox(height:40),
              const Text('Newzler', style: AppTextStyles.splashText)
      
            ],
          ),
        ),
        const Spacer(),
       const Padding(padding: EdgeInsets.only(bottom: 30.0),
        child: CircularProgressIndicator(color: Colors.blue,),)
        
      ],
      ));
  }
}