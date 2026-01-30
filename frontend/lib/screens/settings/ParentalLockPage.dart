import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/PinKeyboard.dart';

class ParentalLockPage extends StatelessWidget {
  const ParentalLockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Parental Lock",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          const SizedBox(height: 32),
          const Text(
            "Enter your PIN to access settings",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: PinKeyboard(
              onSubmit: (pin) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("PIN entered: $pin")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
