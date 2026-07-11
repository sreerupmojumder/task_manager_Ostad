import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/controller/auth_controller.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/user_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> updateProfile() async {
    Map<String, String> requestBody = {
      "email": emailController.text,
      "firstName": firstNameController.text,
      "lastName": lastNameController.text,
      "mobile": mobileController.text,
    };

    if (passwordController.text.isNotEmpty) {
      requestBody['password'] = passwordController.text;
    }

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.updateProfileURL,
      body: requestBody,
    );

    if (response.isSuccess) {
      UserModel user = UserModel(
        sId: AuthController.userData?.sId,
        email: emailController.text,
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        mobile: mobileController.text,
      );

      AuthController.updateUserData(user);
      AuthController.getUserData();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Updated Success....!')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(response.responseData['data'])));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserModel user = AuthController.userData!;
    emailController.text = user.email!;
    firstNameController.text = user.firstName!;
    lastNameController.text = user.lastName!;
    mobileController.text = user.mobile!;
  }

  @override
  Widget build(BuildContext context) {
    UserModel user = AuthController.userData!;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisSize: .min,
                children: [
                  CircleAvatar(radius: 40),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "${user.firstName} ${user.lastName}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        user.email.toString(),
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              CustomTextField(
                hintText: 'Email',
                controller: emailController,
                readOnly: true,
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
              CustomTextField(hintText: 'Mobile', controller: mobileController),
              SizedBox(height: 10),

              TextFormField(
                controller: passwordController,

                decoration: InputDecoration(
                  hintText: 'Password',
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              SizedBox(height: 30),
              CustomIconButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    updateProfile();
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
