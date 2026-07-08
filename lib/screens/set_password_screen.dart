import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/screens/login_screen.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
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
                  'Set Password',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 10),
                Text(
                  'Enter your new password to proceed with your account.',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: 15),
                CustomTextField(
                  hintText: 'Password',
                  controller: _passwordController,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintText: 'Confirm Password',
                  controller: _confirmPasswordController,
                ),
                SizedBox(height: 15),
                CustomIconButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                ),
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
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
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
