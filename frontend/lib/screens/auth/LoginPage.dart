import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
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
              Center(
                child: Text(
                  AppLocalizations.of(context)!.welcomeBack,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  AppLocalizations.of(context)!.login,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              textField(label: AppLocalizations.of(context)!.email, icon: Icons.email, controller: emailController, errorText: emailError ),
              const SizedBox(height: 20),

              textField(label: AppLocalizations.of(context)!.password, icon: Icons.lock, isPassword: true, controller: passwordController, errorText: passwordError ),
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
                      Text(
                        AppLocalizations.of(context)!.rememberMe,
                        style: const TextStyle(fontSize: 11),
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
                    child: Text(
                      AppLocalizations.of(context)!.forgotPassword,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height:  40),

              CustomButton(
                text: AppLocalizations.of(context)!.login,
                onPressed: () {
                  final l10n = AppLocalizations.of(context)!;
                  setState(() {
                    emailError = passwordError = generalError = null;
                    bool hasError = false;
                    if (emailController.text.isEmpty) {
                      emailError = l10n.pleaseEnterEmail;
                      hasError = true;
                    } else if (!emailController.text.contains('@')) {
                      emailError = l10n.validEmail;
                      hasError = true;
                    }
                    if (passwordController.text.isEmpty) {
                      passwordError = l10n.passwordCantBeEmpty;
                      hasError = true;
                    }
                    if (!hasError) {
                      if (emailController.text == "wrong@email.com") {
                        generalError = l10n.incorrectEmailOrPassword;
                      } else if (emailController.text == "blocked@email.com") {
                        generalError = l10n.tooManyAttempts;
                      } else if (emailController.text == "offline@email.com") {
                        generalError = l10n.cantConnectCheckInternet;
                      } else if (emailController.text == "notfound@email.com") {
                        generalError = l10n.noAccountFoundWithEmail;
                      } else {
                        generalError = null;
                      }
                    }
                  });
                },
              ),

              const SizedBox(height: 30),

              ConnectionOption(
                bottomText: AppLocalizations.of(context)!.dontHaveAccountSignUp,
                onSignUpTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
