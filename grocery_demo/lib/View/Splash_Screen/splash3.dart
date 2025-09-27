import 'package:flutter/material.dart';
import 'package:grocery_demo/View/Splash_Screen/Splash_Screen_Option.dart';
import 'package:lottie/lottie.dart';

class Spalash3 extends StatefulWidget {
  const Spalash3({super.key});

  @override
  State<Spalash3> createState() => _Spalash3State();
}

class _Spalash3State extends State<Spalash3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/animation/Delivery Service Groceries.json",
                height: 300,
                width: 300,
              ),
              const Text(
                "Amazing Discounts and Offers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              // Subtitle
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: const Text(
                  "In aliquip aute exercitation ut et nisi ut mollit. "
                  "Deserunt dolor elit pariatur aute.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),

              const SizedBox(height: 50),

              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
                  ),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Colors.white),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Login_or_Signup(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
