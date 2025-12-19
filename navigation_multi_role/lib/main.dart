import 'package:flutter/material.dart';
import 'package:navigation_multi_role/HomeScreen.dart';
import 'package:navigation_multi_role/splash_screen.dart';
import 'package:navigation_multi_role/utils/routes_name.dart';
import 'package:navigation_multi_role/utils/Routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: RouteName.SplashScreen,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}

