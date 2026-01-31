import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/textField.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool showCurrent = false;
  bool showNew = false;
  bool showConfirm = false;

  String? errorText;

  void _updatePassword() {
    setState(() {
      if (newPasswordController.text != confirmPasswordController.text) {
        errorText = "Passwords do not match";
      } else {
        errorText = null;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password updated successfully")),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Change Password",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          const SizedBox(height: 30,),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Enter your current password and choose a new one",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 24),
                  textField(
                    label: "Current Password",
                    icon: showCurrent ? Icons.visibility : Icons.visibility_off,
                    isPassword: !showCurrent,
                    controller: currentPasswordController,
                    onTap: () {
                      setState(() {
                        showCurrent = !showCurrent;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  textField(
                    label: "New Password",
                    icon: showNew ? Icons.visibility : Icons.visibility_off,
                    isPassword: !showNew,
                    controller: newPasswordController,
                    onTap: () {
                      setState(() {
                        showNew = !showNew;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  textField(
                    label: "Confirm Password",
                    icon: showConfirm ? Icons.visibility : Icons.visibility_off,
                    isPassword: !showConfirm,
                    controller: confirmPasswordController,
                    onTap: () {
                      setState(() {
                        showConfirm = !showConfirm;
                      });
                    },
                    errorText: errorText,
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    text: "Update Password",
                    onPressed: _updatePassword,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
