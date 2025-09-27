import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_demo/View/Splash_Screen/Splash1.dart';
import 'package:grocery_demo/View/Bottom_Tab/Bottom_Tab.dart';

class Splash_Screen extends StatefulWidget {
  const Splash_Screen({super.key});

  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> {
  bool _isGreen = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () async {
      setState(() {
        _isGreen = true;
      });

      // After green background, check login status
      Future.delayed(const Duration(seconds: 2), () async {
        final prefs = await SharedPreferences.getInstance();
        final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

        if (isLoggedIn) {
          // ✅ Already logged in → go to Bottom_Tab
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Bottom_Tab()),
          );
        } else {
          //   Not logged in → go to onboarding splash1
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Splash1()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isGreen ? Colors.green : Colors.white,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            height: 250,
            width: 250,
            child: Image.asset(
              "assets/images/app_logo_splash.png",
              color: _isGreen ? Colors.white : null,
            ),
          ),
        ),
      ),
    );
  }
}
