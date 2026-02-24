import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/successPage.dart';
import 'package:histoires_prophetes/widgets/PasswordTemplate.dart';
import 'package:histoires_prophetes/widgets/textField.dart';

class ResetForgetPasswordPage extends StatefulWidget {
  const ResetForgetPasswordPage({super.key});

  @override
  State<ResetForgetPasswordPage> createState() =>
      _ResetForgetPasswordPageState();
}

class _ResetForgetPasswordPageState extends State<ResetForgetPasswordPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  String? _passwordError;
  String? _confirmError;

  bool _validatePassword(String value) {
    if (value.isEmpty) return false;
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    return hasUpper && hasDigit;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PasswordTemplate(
      title: l10n.resetPassword,
      description: l10n.inputYourDetails,
      buttonText: l10n.continueButton,
      inputWidget: Column(
        children: [
          textField(
            label: l10n.password,
            icon: Icons.lock,
            isPassword: true,
            controller: passwordController,
            errorText: _passwordError,
          ),
          const SizedBox(height: 10),
          textField(
            label: l10n.confirmPassword,
            icon: Icons.lock_outline,
            isPassword: true,
            controller: confirmPasswordController,
            errorText: _confirmError,
          ),
        ],
      ),
      onPressed: () {
        final password = passwordController.text;
        final confirm = confirmPasswordController.text;
        setState(() {
          _passwordError = null;
          _confirmError = null;
        });

        if (password.isEmpty) {
          setState(() => _passwordError = l10n.passwordRequired);
          return;
        }
        if (!_validatePassword(password)) {
          setState(
              () => _passwordError = l10n.passwordMustContainCapitalAndNumber);
          return;
        }
        if (confirm.isEmpty) {
          setState(() => _confirmError = l10n.passwordRequired);
          return;
        }
        if (password != confirm) {
          setState(() => _confirmError = l10n.passwordsDoNotMatch);
          return;
        }

        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SuccessPage()),
        );
      },
    );
  }
}