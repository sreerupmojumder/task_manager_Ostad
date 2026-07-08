import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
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
                  'Your Email Address',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 10),
                Text(
                  'A 6-digit verification pin will send to your email address.',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: 15),
                CustomTextField(hintText: 'Email'),
                SizedBox(height: 15),
                CustomIconButton(onTap: () {}),
                SizedBox(height: 45),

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
