import 'package:flutter/material.dart';
import 'package:navigation_multi_role/HomeScreen.dart';
import 'package:navigation_multi_role/splash_screen.dart';
import 'package:navigation_multi_role/utils/routes_name.dart';


class Routes{
 static Route<dynamic> generateRoute(RouteSettings settings){
  switch(settings.name){
    case RouteName.homeScreen:
      return MaterialPageRoute(builder: (context)=> HomeScreen(data: settings.arguments as Map,));
    case RouteName.SplashScreen:
       return MaterialPageRoute(builder: (context)=> SplashScreen());
    default:
       return MaterialPageRoute(builder: (context){
        return const Scaffold(
          body: Text('No Route Defined'),
        );
       });

  }
 }
}