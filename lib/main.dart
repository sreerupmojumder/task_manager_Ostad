import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_ostad_m12/module_16/score_page.dart';
import 'package:task_manager_ostad_m12/provider/auth_provider.dart';
import 'package:task_manager_ostad_m12/provider/task_provider.dart';
import 'package:task_manager_ostad_m12/screens/splash_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: MaterialApp(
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

          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        home: ScorePage(),
      ),
    );
  }
}
