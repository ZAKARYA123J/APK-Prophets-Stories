import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "Contact Us",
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
                    "We're here to help. If you have questions, suggestions, or need support, reach out to us at:",
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Icon(Icons.email, color: Colors.black87),
                      SizedBox(width: 8),
                      Text(
                        "Email: support@prophetsjourney.com",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.language, color: Colors.black87),
                      SizedBox(width: 8),
                      Text(
                        "Website: www.prophetsjourney.com",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "We aim to respond within 24–48 hours.",
                    style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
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
