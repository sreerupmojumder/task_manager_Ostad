import 'package:flutter/material.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/screens/login_screen.dart';
import 'package:task_manager_ostad_m12/screens/set_password_screen.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_button.dart';

class OTPScreen extends StatefulWidget {
  final String email;
  const OTPScreen({super.key, required this.email});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final TextEditingController _otpPinFieldController = TextEditingController();

  Future<void> verifyOTP() async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.verifyOTP(widget.email, _otpPinFieldController.text.toString()),
    );
    if (response.isSuccess) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Valid OTP....!')));
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SetPasswordScreen()),
      );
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
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'PIN Verification',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 10),
                Text(
                  'A 6-digit verification pin will send to your email address.',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: 30),

                Center(
                  child: PinCodeTextField(
                    autofocus: true,
                    controller: _otpPinFieldController,
                    hideCharacter: false,
                    highlight: false,
                    highlightColor: Colors.blue,
                    defaultBorderColor: Colors.black,
                    hasTextBorderColor: Colors.green,
                    highlightPinBoxColor: Colors.grey.shade200,
                    maxLength: 6,

                    pinBoxWidth: 50,
                    pinBoxHeight: 64,
                    hasUnderline: false,
                    wrapAlignment: WrapAlignment.spaceAround,

                    pinTextStyle: TextStyle(fontSize: 22.0),
                    pinTextAnimatedSwitcherTransition:
                        ProvidedPinBoxTextAnimation.scalingTransition,
                    //                    pinBoxColor: Colors.green[100],
                    pinTextAnimatedSwitcherDuration: Duration(
                      milliseconds: 300,
                    ),
                    //                    highlightAnimation: true,
                    highlightAnimationBeginColor: Colors.black,
                    highlightAnimationEndColor: Colors.white12,
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(height: 30),
                CustomTextButton(title: 'Verify', onTap: () {}),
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
