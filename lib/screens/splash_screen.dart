import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/controller/auth_controller.dart';
import 'package:task_manager_ostad_m12/screens/login_screen.dart';
import 'package:task_manager_ostad_m12/screens/main_nav_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> moveToNextScreen() async {
   await  Future.delayed(Duration(seconds: 5));

    await AuthController.getUserData();
    bool isLogin = await AuthController.isUserLogin();
     if(isLogin){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainNavScreen()));

    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));

    }

  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      moveToNextScreen();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Icon(Icons.event_available_rounded, size: 50, color: Colors.green),
        SizedBox(width: 5),
        Text(
          'TaskManager',
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
