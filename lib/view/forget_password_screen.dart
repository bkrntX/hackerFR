import "../widgets/screen_style.dart";
import '/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: ScreenBody(
        children: [
          const Intro(
            Icons.lock_reset,
            'Reset password',
            'Enter your account email to receive a reset link.',
          ),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email address',
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.mail_outline),
            ),
          ),

          const SizedBox(height: 16),
          vm.loading == true
              ? const Center(child: CircularProgressIndicator())
              : SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final success = await vm.forgetPassword(
                        emailController.text,
                      );
                      if (success) {
                        Navigator.pop(context);
                        Fluttertoast.showToast(
                          msg: "Reset link sent to ${emailController.text}",
                        );
                      } else {
                        Fluttertoast.showToast(msg: vm.error.toString());
                      }
                    },
                    child: Text("Send reset link"),
                  ),
                ),
        ],
      ),
    );
  }
}
