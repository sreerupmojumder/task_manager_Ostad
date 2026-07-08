import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/screens/login_screen.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> signUp() async {
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.signUpURL,
      body: {
        "email": emailController.text,
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
        "mobile": mobileController.text,
        "password": passwordController.text,
      },
    );

    if (response.isSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Sign Up Success...')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(response.responseData['data'])));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Join With Us',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  SizedBox(height: 15),
                  CustomTextField(
                    hintText: 'Email',
                    controller: emailController,
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    hintText: 'First Name',
                    controller: firstNameController,
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    hintText: 'Last Name',
                    controller: lastNameController,
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    hintText: 'Mobile',
                    controller: mobileController,
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    hintText: 'Password',
                    controller: passwordController,
                  ),
                  SizedBox(height: 15),
                  CustomIconButton(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        signUp();
                      }
                    },
                  ),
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
      ),
    );
  }
}
