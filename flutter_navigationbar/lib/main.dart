import 'package:flutter/material.dart';
import 'package:flutter_navigationbar/achive_screen.dart';
import 'package:flutter_navigationbar/favorites_screen.dart';
import 'package:flutter_navigationbar/image_detail_screen.dart';
import 'package:flutter_navigationbar/inbox_screen.dart';
import 'package:flutter_navigationbar/profile_screen.dart';
import 'package:flutter_navigationbar/setting_screen.dart';

import 'home_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'home',
    routes: {
      'home':(context)=>HomeScreen(),
      'inbox':(context)=>InboxScreen(),
      'profile':(context)=>ProfileScreen(),
      'setting':(context)=>SettingScreen(),
      'archive':(context)=>ArchiveScreen(),
      'favorites':(context)=>FavoritesScreen(),
      'image' :(context)=>DetailPage(),
    },
  ));
}



