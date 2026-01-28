import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "Terms of Service",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Use of the App",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "The Prophets' Journey App is intended for spiritual learning and personal use. Users are prohibited from misusing or attempting to damage the app.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Accounts and Security",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Users are responsible for maintaining the security of their accounts and are advised not to share login details.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Content",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "The app provides Islamic content such as duas and stories for educational and spiritual purposes. It does not guarantee absolute accuracy and encourages verification with trusted scholars.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "User Interactions",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Users must not upload harmful, offensive, or inappropriate content.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Updates and Changes",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "The app may be updated or modified, and continued use implies acceptance of these changes.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Limitation of Liability",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "The app disclaims responsibility for any losses, damages, or issues resulting from its use.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Termination",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Accounts violating the terms may be suspended or terminated.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Acceptance",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Using the app signifies agreement to these terms of service.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
