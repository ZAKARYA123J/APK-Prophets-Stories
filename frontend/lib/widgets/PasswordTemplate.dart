import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/ErrorDialog.dart';

class PasswordTemplate extends StatelessWidget {
  final String title;
  final String description;
  final Widget inputWidget;
  final VoidCallback onPressed;
  final VoidCallback? onBack;
  final String? buttonText;
  /// Shown above [inputWidget] as a red-bordered alert (e.g. "Please enter email or phone").
  final String? topError;

  const PasswordTemplate({
    super.key,
    required this.title,
    required this.description,
    required this.inputWidget,
    required this.onPressed,
    this.onBack,
    this.buttonText,
    this.topError,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: onBack ?? () => Navigator.pop(context),
                    ),
                  ),
                  Center(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              
              Center(
                child: Image.asset(
                  "assets/images/image10.png",
                  width: 311.9999,
                  height: 207.9999,
                ),
              ),
              const SizedBox(height: 30),
              
              Center(
                child: Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              if (topError != null) ...[
                ErrorDialog(message: topError!),
                const SizedBox(height: 16),
              ],
              inputWidget,
              
              const SizedBox(height: 40),
              
              CustomButton(
                text: buttonText ?? "Continue",
                onPressed: onPressed,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}