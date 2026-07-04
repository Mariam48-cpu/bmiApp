import 'package:bmi/routes.dart';
import 'package:bmi/screens/bmi_home.dart';
import 'package:bmi/screens/result_screen.dart';
import 'package:bmi/theme_app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, value, child) => MaterialApp(
        theme: ThemeApp.light,
        themeMode: value,
        darkTheme: ThemeApp.dark,

        initialRoute: Routes.homeScreen,
        routes: {
          Routes.homeScreen: (context) => HomeScreen(),
          Routes.resultScreen: (context) => ResultScreen(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
