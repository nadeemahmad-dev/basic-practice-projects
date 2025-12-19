
import 'package:covid_19_app/View/DetailScreen.dart';
import 'package:covid_19_app/View/HomeScreen.dart';
import 'package:covid_19_app/View/SplashScreen.dart';
import 'package:flutter/material.dart';

import 'View/CountriesListScreen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'welcome',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      textTheme:
      const TextTheme(
        displayLarge: TextStyle(color: Colors.white),
        displayMedium: TextStyle(color: Colors.white),
        displaySmall: TextStyle(color: Colors.white),
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white),

    ),
    ),
    routes: {
      'welcome' :(context)=> const SplashScreen(),
      'home' :(context)=> const HomeScreen(),
      'countrieslist' :(context)=>const CountriesList(),
    },
  ));
}




