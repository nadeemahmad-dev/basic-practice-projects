import 'package:flutter/material.dart';
import 'package:watsapp_clone/utils/colors.dart';
import 'package:watsapp_clone/utils/reused_widgets.dart';
import 'package:watsapp_clone/view/home_screen.dart';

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
        color: AppColor.scafoldthemebar,
      ),
      scaffoldBackgroundColor: AppColor.backgroundColor,

      ),
      home:  HomeScreen()
    );
  }
}

