import "../widgets/screen_style.dart";
import 'package:shared_preferences/shared_preferences.dart';

import '/constants/app_images.dart';
import '/view/dashboard_screen.dart';
import '/view/forget_password_screen.dart';
import '/view/registration_screen.dart';
import '/viewmodel/user_view_model.dart';
import '../widgets/social_media_screen.dart';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  bool visibility = false;

  setData(String uid) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', uid);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(),
      body: ScreenBody(
        children: [
          const Intro(
            Icons.storefront_outlined,
            'Welcome back',
            'Sign in to manage your products.',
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
          SizedBox(height: 20),
          TextFormField(
            controller: passController,
            obscureText: visibility,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    visibility = !visibility;
                  });
                },
                icon: Icon(
                  visibility == true ? Icons.visibility_off : Icons.visibility,
                ),
              ),
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock_outline),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgetPasswordScreen()),
              );
            },
            child: Text("Forgot password?"),
          ),

          const SizedBox(height: 16),
          vm.loading == true
              ? const Center(child: CircularProgressIndicator())
              : SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final success = await vm.login(
                        emailController.text,
                        passController.text,
                      );
                      if (success) {
                        //navigate to dashboard
                        setData(vm.userId ?? '');
                        Fluttertoast.showToast(msg: "login success");

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DashboardScreen(),
                          ),
                        );
                      } else {
                        Fluttertoast.showToast(msg: vm.error.toString());
                      }
                    },
                    child: Text("Sign In"),
                  ),
                ),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RegistrationScreen(name: "sandis"),
                ),
              );
            },
            child: Text("Don't have an account? Sign UP"),
          ),
          const SizedBox(height: 20),
          const Text(
            'Social sign-in unavailable',
            textAlign: TextAlign.center,
            style: noteStyle,
          ),
          const SizedBox(height: 6),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            children: [
              SocialMediaCard(label: "Facebook", image: fbImage),
              SocialMediaCard(label: "Google", image: googleImage),
            ],
          ),
        ],
      ),
    );
  }
}
