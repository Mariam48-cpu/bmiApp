import 'dart:ui';

import 'package:flutter/material.dart';

class ThemeApp {
  static ThemeData  get  light=>ThemeData(
    scaffoldBackgroundColor: Color(0xffffffff),
    appBarTheme: AppBarTheme(
      backgroundColor:Color(0xffffffff),
      elevation: 50,
      iconTheme: IconThemeData(color:Color(0xFF1c2135) ),
      titleTextStyle:TextStyle(
        color: Color(0xFF1c2135),
        fontSize: 20,
        fontWeight: .w600,

      ),



    ),
    primaryColor:Color(0xffffffff) ,
    // back ground of result
    hintColor:Color(0xffffffff) ,
    secondaryHeaderColor: Color(0xFF1c2135),
    canvasColor: Color(0xff333244),
    dividerColor: Color(0xffffffff),
    cardColor: Color(0xffffffff),
    //text button color
    splashColor:  Color(0xff3D81E8),
    textTheme: TextTheme(
      //height number
      bodyLarge: TextStyle(
        color: Colors.black,
        fontSize: 40,
        fontWeight: .bold,
      ),
      // button
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 32,
        fontWeight: .w600,
      ),

      //male,female
      bodySmall:  TextStyle(
        color: Color(0xff8B8C9E),
        fontSize: 20,
        fontWeight: .w400,
      ),
// cm
      displayLarge:   TextStyle(fontSize: 16, fontWeight: .w500),
    ),
    useMaterial3: true,
  );
  static ThemeData  get  dark=>ThemeData(
    scaffoldBackgroundColor: Color(0xFF1c2135),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF1c2135),
      elevation: 50,
      iconTheme: IconThemeData(color:Colors.white ),
      titleTextStyle:TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: .w600,

      ),



    ),
    //unselected icon genger
    canvasColor: Color(0xffffffff),
    primaryColor:Color(0xff333244) ,
    hintColor:Color(0xFF1c2135) ,
    secondaryHeaderColor: Color(0xFF1c2135),
    cardColor: Color(0xFF1c2135),
    dividerColor: Color(0xffffffff),
    //text button color
    splashColor:  Color(0xff3D81E8),
    textTheme: TextTheme(
      //height number
      bodyLarge: TextStyle(
        color: Color(0xffffffff),
        fontSize: 40,
        fontWeight: .bold,
      ),
      // button
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 32,
        fontWeight: .w600,
      ),

      //male,female
      bodySmall:  TextStyle(
        color: Color(0xff8B8C9E),
        fontSize: 20,
        fontWeight: .w400,
      ),
// cm
      displayLarge:   TextStyle(fontSize: 16, fontWeight: .w500,color: Colors.white),
    ),
    useMaterial3: true,
  );
}