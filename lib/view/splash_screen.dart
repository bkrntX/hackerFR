
import 'package:material_ui/material_ui.dart';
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
      if(uid == null){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }else{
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
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/icons8-facebook-48.png",
              height: 80,
              width: 80,
            ),
            SizedBox(height: 100),
            SpinKitWanderingCubes(color: Colors.blue, size: 50.0),
          ],
        ),
      ),
    );
  }
}