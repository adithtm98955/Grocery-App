import 'package:flutter/material.dart';
import 'package:grocery_demo/View/Authentication/Forget_Password_OTP.dart';
import 'package:grocery_demo/View/LogIn_SignUp/LogIn/Login.dart';

class Login_Forget_Password_1 extends StatefulWidget {
  const Login_Forget_Password_1({super.key});

  @override
  State<Login_Forget_Password_1> createState() =>
      _Login_Forget_Password_1State();
}

final formKey = GlobalKey<FormState>();
final TextEditingController _emailController = TextEditingController();

class _Login_Forget_Password_1State extends State<Login_Forget_Password_1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 120,
                  child: Image.asset("assets/images/app logo.png"),
                ),

                //const SizedBox(height: 10),
                const Text(
                  "E-Grocery",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 230, 247, 231),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Reset Password",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        //height: 65,
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            label: Text(
                              "Email or Phone Number",
                              style: TextStyle(fontSize: 14),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 2,
                              ),
                            ),
                            prefixIcon: Icon(Icons.email, color: Colors.green),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter your email or phone number";
                            }

                            // If input is only digits → check phone number

                            if (RegExp(r'^[0-9]+$').hasMatch(value)) {
                              if (value.length != 10) {
                                return "Phone number must be 10 digits";
                              }
                              return null; // valid phone number
                            }

                            // Otherwise → check email format

                            if (!RegExp(
                              r"^[\w\.-]+@[\w\.-]+\.\w+$",
                            ).hasMatch(value)) {
                              return "Enter a valid email";
                            }

                            return null;
                          },
                        ),
                      ),

                      SizedBox(height: 20),
                      SizedBox(
                        height: 55,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Forget_Password_OTP(),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "Verify",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Do you know the Password ! "),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LogIn()),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(color: Colors.green),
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
