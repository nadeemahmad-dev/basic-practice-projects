import 'package:flutter/material.dart';
import 'package:mvvm_project_1/utils/routes/routes_names.dart';
import 'package:mvvm_project_1/view/home_screen.dart';
import 'package:mvvm_project_1/view/login_screen_view.dart';
import 'package:mvvm_project_1/view/register_screen.dart';

class Routes{
  static Route<dynamic> generateRoute(RouteSettings setting){
    switch(setting.name){
      case RoutesName.home:
        return MaterialPageRoute(builder: (BuildContext context) => const HomeScreen());
      case RoutesName.login:
        return MaterialPageRoute(builder: (BuildContext context) => const LoginScren());
      case RoutesName.register:
      return MaterialPageRoute(builder: (BuildContext context) => RegisterScreen());
      default:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
            body: Center(
              child: Text('No Route Found'),
            ),
          );
        });


    }
  }
}