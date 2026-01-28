import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "Privacy Policy",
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
                    "Your privacy is important to us. This policy explains how we handle your data.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Information We Collect",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "• Basic profile information (name, email)\n"
                    "• Usage data (favorites, history, settings)\n"
                    "• Device info (for improving app performance)",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "How We Use Your Information",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "• To personalize your experience\n"
                    "• To save your dua history, favorites, and progress\n"
                    "• To improve app performance\n"
                    "• To send reminders and notifications (only if enabled)",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Data Protection",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "We do not sell or share your personal information with third parties.\n"
                    "We apply reasonable security measures to protect your data.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Permissions",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "The app may request access to:\n"
                    "• Notifications (optional)\n"
                    "• Internet connection (to load content)",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Your Choices",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "You can:\n"
                    "• Disable notifications\n"
                    "• Request data deletion\n"
                    "• Update or delete your account",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Children’s Privacy",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "We do not knowingly collect data from children under 13 without parental consent.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Updates to Privacy Policy",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "We may update this policy. Continued use of the app means you accept the changes.",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Contact",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "If you have questions, you can contact us anytime.",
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
