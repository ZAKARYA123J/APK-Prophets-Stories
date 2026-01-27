import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/forgotPasswordPage.dart';
import 'package:histoires_prophetes/screens/auth/signUpPage.dart';
import 'package:histoires_prophetes/widgets/ConnectionOption.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/textField.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? emailError;
  String? passwordError;
  String? generalError;
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Center(
                child: Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              textField(label: "Email", icon: Icons.email, controller: emailController, errorText: emailError ),
              const SizedBox(height: 20),

              textField(label: "Password", icon: Icons.lock, isPassword: true, controller: passwordController, errorText: passwordError ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                        visualDensity: VisualDensity.compact,
                      ),
                      const Text(
                        "Remember me",
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
                      );
                    },
                    child: const Text(
                      "Forgot Password",
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height:  40),

              CustomButton(
                text: "Login",
                onPressed: () {
                  setState(() {
                    // a chnager lors d'integration api 
                    emailError = passwordError = generalError = null;
                    bool hasError = false;

                    if (emailController.text.isEmpty) {
                      emailError = "Please enter your email";
                      hasError = true;
                    } else if (!emailController.text.contains('@')) {
                      emailError = "Please enter a valid email";
                      hasError = true;
                    }
                    if (passwordController.text.isEmpty) {
                      passwordError = "Password can't be empty";
                      hasError = true;
                    }
                    if (!hasError) {
                      if (emailController.text == "wrong@email.com") {
                        generalError = "Incorrect email or password";
                      } else if (emailController.text == "blocked@email.com") {
                        generalError = "Too many failed attempts, try again in 15 mins";
                      } else if (emailController.text == "offline@email.com") {
                        generalError = "Can't connect, check your internet";
                      } else if (emailController.text == "notfound@email.com") {
                        generalError = "No account found with this email";
                      } else {
                        //  Si tout est bon login passer a la page suivante
                        generalError = null;
                      }
                    }
                  });
                },
              ),

              const SizedBox(height: 30),

              ConnectionOption(
                bottomText: "Don't have an account? Sign up",
                onSignUpTap: () {
                  SignUpPage();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
