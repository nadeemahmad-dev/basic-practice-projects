import 'package:flutter/material.dart';
import 'package:food_app_demo_page/views/category_tabs.dart';
import 'package:food_app_demo_page/views/home_screen.dart';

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
        appBarTheme: AppBarTheme(
          color: Color(0xFFf8f8ff)
        ),
      scaffoldBackgroundColor: Color(0xFFf8f8ff)
      ),
      home:  HomeScreen()
    );
  }
}

