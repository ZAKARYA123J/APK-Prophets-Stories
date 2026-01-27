import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/PasswordTemplate.dart';
import 'package:histoires_prophetes/widgets/SelectableField.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return PasswordTemplate(
      title: "Forgot Password",
      description: "Select which contact details you would like to receive and reset your password.",
      inputWidget: Column(
        children: [
          SelectableField(
            label: "Email",
            icon: Icons.email_outlined,
            isSelected: selectedOption == "email",
            onTap: () => setState(() => selectedOption = "email"),
          ),
          const SizedBox(height: 12),
          SelectableField(
            label: "Phone Number",
            icon: Icons.phone_outlined,
            isSelected: selectedOption == "phone",
            onTap: () => setState(() => selectedOption = "phone"),
          ),
        ],
      ),
      onPressed: () {
        // Action
      },
    );
  }
}