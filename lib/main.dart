import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/screens/main_nav_screen.dart';
import 'package:task_manager_ostad_m12/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      theme: ThemeData(
        primaryColor: Colors.green,
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),

          titleSmall: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.green,
          elevation: 0,
          iconSize: 22,
          shape: CircleBorder(),
        ),

        iconTheme: IconThemeData(color: Colors.white),

        colorScheme: .fromSeed(seedColor: Colors.green),
      ),
      home: MainNavScreen(),
    );
  }
}
