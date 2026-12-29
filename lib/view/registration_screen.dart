import "../widgets/screen_style.dart";
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:my_first_app/model/user_model.dart';
import 'package:my_first_app/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  String name;

  RegistrationScreen({super.key, required this.name});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  TextEditingController fNameController = TextEditingController();
  TextEditingController lNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: ScreenBody(
        children: [
          const Intro(
            Icons.person_add_alt_1,
            'Create account',
            'Enter your details to get started.',
          ),
          TextFormField(
            controller: fNameController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'First name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: lNameController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Last name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 16),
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
            controller: passwordController,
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
          const SizedBox(height: 16),
          vm.loading == true
              ? const Center(child: CircularProgressIndicator())
              : SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final success = await vm.register(
                        emailController.text,
                        passwordController.text,
                      );
                      if (success) {
                        final model = UserModel(
                          id: vm.userId ?? '',
                          fname: fNameController.text,
                          lname: lNameController.text,
                          email: emailController.text,
                        );
                        final res = await vm.addUser(vm.userId ?? '', model);
                        if (res) {
                          Navigator.pop(context);
                          Fluttertoast.showToast(
                            msg: 'Registration Successfull.',
                          );
                        } else {
                          Fluttertoast.showToast(msg: vm.error.toString());
                        }
                      } else {
                        Fluttertoast.showToast(msg: vm.error.toString());
                      }
                    },
                    child: Text("Register"),
                  ),
                ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Already have an account? Sign In"),
          ),
        ],
      ),
    );
  }
}
