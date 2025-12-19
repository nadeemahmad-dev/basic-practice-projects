import 'package:adhan_app/Home_pagr.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adhan App',
      
      home:  MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}


