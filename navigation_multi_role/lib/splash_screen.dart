import 'dart:async';

import 'package:flutter/material.dart';
import 'package:navigation_multi_role/HomeScreen.dart';
import 'package:navigation_multi_role/utils/routes_name.dart';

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
    Timer(const Duration(seconds: 5),(){
      Navigator.pushReplacementNamed(context, RouteName.homeScreen,
      arguments: {
        'name': 'Nadeem',
         'lastname':'ahmad'
      }
      );


    });
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 400,
        width: 300,
        child:  const CircleAvatar(
         backgroundImage: NetworkImage('https://images.pexels.com/photos/159886/pexels-photo-159886.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2')
        ),
      ),
    );
  }
}