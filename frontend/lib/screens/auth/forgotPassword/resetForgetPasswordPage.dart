import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/PasswordTemplate.dart';
import 'package:histoires_prophetes/widgets/textField.dart';

class Resetforgetpasswordpage extends StatefulWidget {
  const Resetforgetpasswordpage({super.key});

  @override
  State<Resetforgetpasswordpage> createState() => _ResetforgetpasswordpageState();
}

class _ResetforgetpasswordpageState extends State<Resetforgetpasswordpage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return PasswordTemplate(
      title: "Reset Password",
      description: "Input your details",
      inputWidget: Column(
        children: [
          textField(
            label: "Password",
            icon: Icons.lock,
            isPassword: true,
            controller: passwordController,
          ),
          const SizedBox(height: 10),
          textField(
            label: "Confirm Password",
            icon: Icons.lock_outline,
            isPassword: true,
            controller: confirmPasswordController,
          ),
        ],
      ),
      onPressed: () {
        // Action
      },
    );
  }
}