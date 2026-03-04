import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/ConnectionOption.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/ErrorDialog.dart';
import 'package:histoires_prophetes/widgets/textField.dart';
import 'package:histoires_prophetes/services/AuthService.dart';
import 'package:histoires_prophetes/screens/auth/EmailVerificationPage.dart';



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
  bool isLoading = false;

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
              Center(
                child: Text(
                  AppLocalizations.of(context)!.createAccount,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              if (generalError != null)
                ErrorDialog(message: generalError!),


              textField(label: AppLocalizations.of(context)!.name, icon: Icons.person, controller: nameController, errorText: nameError ),
              const SizedBox(height: 20),

              textField(label: AppLocalizations.of(context)!.email, icon: Icons.email, controller: emailController, errorText: emailError ),
              const SizedBox(height: 20),

              textField(label: AppLocalizations.of(context)!.country, icon: Icons.public, controller: TextEditingController(text: country), 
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

              textField(label: AppLocalizations.of(context)!.password, icon: Icons.lock, isPassword: true, controller: passwordController, errorText: passwordError ),
              const SizedBox(height: 20),

              textField(label: AppLocalizations.of(context)!.confirmPassword, icon: Icons.lock_outline, isPassword: true, controller: confirmPasswordController, errorText: confirmPasswordError ),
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
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)!.iAgreeToTerms,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              CustomButton(
                text: AppLocalizations.of(context)!.signUp,
                onPressed: () async {
                  final l10n = AppLocalizations.of(context)!;
                  setState(() {
                    emailError = passwordError = nameError = confirmPasswordError = generalError = null;
                  });

                  bool hasError = false;
                  if (nameController.text.isEmpty) {
                    setState(() => nameError = l10n.nameRequired);
                    hasError = true;
                  }
                  if (emailController.text.isEmpty) {
                    setState(() => emailError = l10n.emailRequired);
                    hasError = true;
                  } else if (!emailController.text.contains('@')) {
                    setState(() => emailError = l10n.validEmail);
                    hasError = true;
                  }
                  if (passwordController.text.isEmpty) {
                    setState(() => passwordError = l10n.passwordRequired);
                    hasError = true;
                  }
                  if (confirmPasswordController.text != passwordController.text) {
                    setState(() => confirmPasswordError = l10n.passwordsDoNotMatch);
                    hasError = true;
                  }
                  if (!agreeToTerms) {
                    setState(() => generalError = l10n.mustAgreeTerms);
                    hasError = true;
                  }

                  if (!hasError) {
                    setState(() => isLoading = true);
                    
                    final result = await AuthService.register(
                      username: emailController.text.split('@')[0].replaceAll(' ', '_') + DateTime.now().millisecond.toString(), 
                      email: emailController.text,
                      password: passwordController.text,
                      confirmPassword: confirmPasswordController.text,
                      firstName: nameController.text,
                    );

                    if (mounted) {
                      setState(() => isLoading = false);
                      if (result['success'] == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EmailVerificationPage(email: emailController.text),
                          ),
                        );
                      } else {
                        setState(() {
                          String errorMessage = result['error'] ?? l10n.somethingWentWrong;
                          if (result['details'] != null && result['details'] is Map) {
                            final details = result['details'] as Map;
                            if (details.isNotEmpty) {
                              final firstKey = details.keys.first;
                              final firstError = details[firstKey];
                              if (firstError is List && firstError.isNotEmpty) {
                                errorMessage = '$firstKey: ${firstError[0]}';
                              } else {
                                errorMessage = '$firstKey: $firstError';
                              }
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
                  AppLocalizations.of(context)!.continueAsGuest,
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
                bottomText: AppLocalizations.of(context)!.alreadyHaveAccountLogin,
                onSignUpTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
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
