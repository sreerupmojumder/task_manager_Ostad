import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
                  'Join With Us',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 15),
                CustomTextField(hintText: 'Email'),
                SizedBox(height: 10),
                CustomTextField(hintText: 'First Name'),
                SizedBox(height: 10),
                CustomTextField(hintText: 'Last Name'),
                SizedBox(height: 10),
                CustomTextField(hintText: 'Mobile'),
                SizedBox(height: 10),
                CustomTextField(hintText: 'Password'),
                SizedBox(height: 15),
                CustomIconButton(onTap: () {}),
                SizedBox(height: 25),

                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Have account?",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Sign in",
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
