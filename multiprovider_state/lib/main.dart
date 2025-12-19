import 'package:flutter/material.dart';
import 'package:multiprovider_state/provider/favoriteProvider.dart';
import 'package:multiprovider_state/provider/themeProvider.dart';
import 'package:multiprovider_state/provider/valueProvider.dart';
import 'package:multiprovider_state/screens/favorites/dark_theme.dart';
import 'package:multiprovider_state/screens/favorites/favoriteScreen.dart';
import 'package:multiprovider_state/screens/homeScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
  
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_)=>ValueProvider()),
      ChangeNotifierProvider(create: (_)=>FavoriteItem() ),
      ChangeNotifierProvider(create: (_)=>ThemeChanger() ),
      ],
      child: Builder(builder: (BuildContext context){
        final themechanger=Provider.of<ThemeChanger>(context);
       return MaterialApp(
      title: 'Multi State',
      debugShowCheckedModeBanner: false,
      themeMode: themechanger.themeMode ,
      theme: ThemeData(
       brightness: Brightness.light,
        primarySwatch: Colors.blue,
        
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.black,
        primarySwatch: Colors.pink,
        iconTheme: IconThemeData(
          color: Colors.red
        ),
        ),
      home: const DarkTheme(),
    );
      }),
    );
  }
  }