import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';

class AppTextStyles {
  static const TextStyle splashText = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    height: 1.1, // Equivalent to line-height: 39.6px / 36px
    letterSpacing: -0.005,
    color: Colors.black, // Default color, can be overridden
    fontFamily: 'Quando', // You can replace this with any default font family
  );
   static const TextStyle title = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w800,
    color: Colors.black, 
  );
   static const TextStyle heading2 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: Colors.black, 
  );
  static const TextStyle heading3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.black, 
  );
   static const TextStyle subtitle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: Color(0xff209cee), 
  );


  // Body text style
  static const TextStyle body = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: Colors.black, // Default color
    fontFamily: 'Roboto', // Default material font family
  );

  static const TextStyle btnText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: Color(0xff209cee), // Default color
    fontFamily: 'Roboto', // Default material font family
  );
  static const TextStyle btnText2 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: Colors.white, // Default color
    fontFamily: 'Roboto', // Default material font family
  );
  
  

  

  // Caption text style
 
}
