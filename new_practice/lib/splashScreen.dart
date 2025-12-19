import 'dart:async';

import 'package:flutter/material.dart';
import 'package:new_practice/button.dart';
import 'package:new_practice/main.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 6), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyHomePage(title: 'Dashboard')));

     });
  }
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text('Welcome to the Screen'),
      Expanded (flex: 6, child:Image.asset('assets/images/ss.png')),
      MyButton(name: 'Goto',callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> MyHomePage(title: 'Dashboard')));
      },)
      
    ],);
  }
}