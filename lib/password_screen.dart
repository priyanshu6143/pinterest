
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'signup.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final email = Get.arguments as String;
  final password = TextEditingController();

  bool isObscure = true;
  bool isLoading = false;

  Future<void> login() async {
    if (password.text.isEmpty) {
      Get.snackbar(
        "Password Required",
        "Enter your password",
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password.text,
    );

    Get.snackbar(
      "Success",
      "Login successful!",
    );

    setState(() {
      isLoading = false;
    });
  }

  Future<void> forgotPassword() async {
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email,
    );

    Get.snackbar(
      "Email Sent",
      "Password reset link sent to $email",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(
                height: 80,
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/google.png",
                        height: 25,
                        width: 25,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Log in",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 50,
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFF999999),
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          "assets/google.png",
                          height: 30,
                          width: 30,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          "Log in with Google",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 35),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Or",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFF999999),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Email address"),
                    const SizedBox(height: 8),
                    Text(
                      email,
                      style: GoogleFonts.figtree(fontSize: 15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFF999999),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Password"),
                    TextField(
                      controller: password,
                      obscureText: isObscure,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        border: InputBorder.none,
                        hintStyle: GoogleFonts.figtree(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isObscure = !isObscure;
                            });
                          },
                          icon: Icon(
                            isObscure
                                ? Icons.visibility
                                : Icons.visibility_off,
                            size: 25,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: forgotPassword,
                  child: const Text(
                    "Forgotten your password?",
                    style: TextStyle(
                      color: Color(0xFF3455CC),
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              //const SizedBox(height: ),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE60023),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text(
                    "Log in",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 15),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(
                            () => const Signup(),
                        arguments: email,
                      );
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        color: Color(0xFF3455CC),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
