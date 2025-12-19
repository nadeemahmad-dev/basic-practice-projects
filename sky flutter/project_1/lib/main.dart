import 'package:flutter/material.dart';
import 'package:project_1/screens/account_screen.dart';
import 'package:project_1/screens/onboard_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newzler',
      debugShowCheckedModeBanner: false,
    
      theme: ThemeData(
        primaryColor: const Color(0xff219cee),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff209cee)),
        useMaterial3: true,
        
      ),
      home: OnBoardScreen(),
    );
  }
}

