import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/ConnectionOption.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/ErrorDialog.dart';
import 'package:histoires_prophetes/widgets/textField.dart';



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
                onPressed: () {
                  final l10n = AppLocalizations.of(context)!;
                  setState(() {
                    emailError = passwordError = nameError = confirmPasswordError = generalError = null;
                    bool hasError = false;
                    if (nameController.text.isEmpty) {
                      nameError = l10n.nameRequired;
                    }
                    if (emailController.text.isEmpty) {
                      emailError = l10n.emailRequired;
                    } else if (!emailController.text.contains('@')) {
                      emailError = l10n.validEmail;
                    }
                    if (passwordController.text.isEmpty) {
                      passwordError = l10n.passwordRequired;
                    }
                    if (confirmPasswordController.text != passwordController.text) {
                      confirmPasswordError = l10n.passwordsDoNotMatch;
                    }
                    if (!agreeToTerms) {
                      generalError = l10n.mustAgreeTerms;
                    }
                    if (!hasError) {
                      generalError = l10n.somethingWentWrong;
                    }
                  });
                },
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
