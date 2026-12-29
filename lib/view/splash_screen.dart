import "../widgets/screen_style.dart";

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:my_first_app/view/login_screen.dart';
import 'package:my_first_app/view/dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDataAndNavigate();
  }

  getDataAndNavigate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? uid = prefs.getString('userId');

    await Future.delayed(Duration(seconds: 3), () {
      if (uid == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => DashboardScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ink,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(Icons.storefront_outlined, size: 72, color: mint),
                const SizedBox(height: 16),
                Text(
                  'Product Manager',
                  style: titleStyle.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                SpinKitWanderingCubes(color: mint, size: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
