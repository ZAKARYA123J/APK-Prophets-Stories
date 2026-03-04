import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/forgotPasswordPage.dart';
import 'package:histoires_prophetes/screens/auth/signUpPage.dart';
import 'package:histoires_prophetes/widgets/ConnectionOption.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/textField.dart';
import 'package:histoires_prophetes/services/AuthService.dart';
import 'package:histoires_prophetes/models/UserModel.dart';
import 'package:histoires_prophetes/providers/userProvider.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/ErrorDialog.dart';
import 'package:provider/provider.dart';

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
  bool isLoading = false;
//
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

              if (generalError != null)
                ErrorDialog(message: generalError!),

              CustomButton(
                text: AppLocalizations.of(context)!.login,
                onPressed: () async {
                  final l10n = AppLocalizations.of(context)!;
                  setState(() {
                    emailError = passwordError = generalError = null;
                  });

                  bool hasError = false;
                  if (emailController.text.isEmpty) {
                    setState(() => emailError = l10n.pleaseEnterEmail);
                    hasError = true;
                  }
                  if (passwordController.text.isEmpty) {
                    setState(() => passwordError = l10n.passwordCantBeEmpty);
                    hasError = true;
                  }

                  if (!hasError) {
                    setState(() => isLoading = true);
                    
                    final result = await AuthService.login(
                      emailController.text.split('@')[0], // Using username part of email as per backend requirement
                      passwordController.text,
                    );

                    if (mounted) {
                      setState(() => isLoading = false);
                      if (result['success'] == true) {
                        final userProvider = Provider.of<UserStore>(context, listen: false);
                        userProvider.setUser(UserModel.fromJson(result['user']));
                        
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => BottomNav()),
                        );
                      } else {
                        setState(() {
                          String errorMessage = result['error'] ?? l10n.incorrectEmailOrPassword;
                          if (result['details'] != null && result['details'] is Map) {
                            final details = result['details'] as Map;
                            if (details.isNotEmpty) {
                              final firstKey = details.keys.first;
                              final firstError = details[firstKey];
                              errorMessage = '$firstKey: ${firstError is List ? firstError[0] : firstError}';
                            }
                          }
                          generalError = errorMessage;
                        });
                      }
                    }
                  }
                },
              ),

              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: CircularProgressIndicator(),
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
