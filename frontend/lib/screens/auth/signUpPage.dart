import 'package:flutter/material.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/ConnectionOption.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/ErrorDialog.dart';
import 'package:histoires_prophetes/widgets/textField.dart';
import 'package:country_picker/country_picker.dart';



class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  String? country;
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  String? nameError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;
  String? generalError;

  bool agreeToTerms = false;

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
                  "Create an Account",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              if (generalError != null)
                ErrorDialog(message: generalError!),


              textField(label: "Name", icon: Icons.person, controller: nameController, errorText: nameError ),
              const SizedBox(height: 20),

              textField(label: "Email", icon: Icons.email, controller: emailController, errorText: emailError ),
              const SizedBox(height: 20),

              textField(label: "Country",icon: Icons.public, controller: TextEditingController(text: country), 
                readOnly: true, 
                onTap: () {
                  showCountryPicker(
                    context: context,
                    showPhoneCode: false,
                    onSelect: (c) {
                      setState(() {
                        country = c.name;
                      });
                    },
                  );
                },
              ),

              const SizedBox(height: 20),

              textField(label: "Password", icon: Icons.lock, isPassword: true, controller: passwordController, errorText: passwordError ),
              const SizedBox(height: 20),

              textField(label: "Confirm Password", icon: Icons.lock_outline, isPassword: true, controller: confirmPasswordController, errorText: confirmPasswordError ),
              const SizedBox(height: 10),

              Row(
                children: [
                  Checkbox(
                    value: agreeToTerms,
                    onChanged: (value) {
                      setState(() {
                        agreeToTerms = value ?? false;
                      });
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                  const Expanded(
                    child: Text(
                      "I agree to the terms & conditions",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              CustomButton(
                text: "Sign Up",
                onPressed: () {
                  setState(() {
                    emailError = passwordError = nameError = confirmPasswordError = generalError = null;
                    bool hasError = false;
                    // a changer lors d'integration api 
                    if (nameController.text.isEmpty) {
                      nameError = "Name is required";
                    }
                    if (emailController.text.isEmpty) {
                      emailError = "Email is required";
                    } else if (!emailController.text.contains('@')) {
                      emailError = "Please enter a valid email";
                    }
                    if (passwordController.text.isEmpty) {
                      passwordError = "Password is required";
                    }
                    if (confirmPasswordController.text != passwordController.text) {
                      confirmPasswordError = "Passwords do not match";
                    }

                    if (!agreeToTerms) {
                      generalError = "You must agree to the terms & conditions";
                    }
                    if (!hasError) {
                      generalError = "Something went wrong, please try again later";
                    }
                  });
                }

              ),
              const SizedBox(height: 20),

              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BottomNav(),
                    ),
                  );
                },
                  child: Text(
                  "Continue as Guest",
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              ConnectionOption(
                bottomText: "Already have an account? Login",
                onSignUpTap: () {
                 LoginPage();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
