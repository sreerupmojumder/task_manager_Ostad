import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/screens/add_new_task_screen.dart';
import 'package:task_manager_ostad_m12/screens/forget_password_screen.dart';
import 'package:task_manager_ostad_m12/screens/set_password_screen.dart';
import 'package:task_manager_ostad_m12/screens/sign_up_screen.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Get Started With',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 15),
                CustomTextField(hintText: 'Email'),
                SizedBox(height: 10),
                CustomTextField(hintText: 'Password'),
                SizedBox(height: 15),
                CustomIconButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddNewTaskScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 45),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgetPasswordScreen(),
                        ),
                      );
                    },
                    child: Text('Forget Password?'),
                  ),
                ),

                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
