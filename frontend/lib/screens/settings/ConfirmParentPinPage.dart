import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/PinKeyboard.dart';

class ConfirmParentPinPage extends StatelessWidget {
  const ConfirmParentPinPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Set Up Parent Pin",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          const SizedBox(height: 32),

          Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.greenColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock, size: 32, color: Colors.white),
              ),
              const SizedBox(height: 12),
              const Text(
                "Confirm Your PIN",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  "Re-enter your PIN to confirm",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          Expanded(
            child: PinKeyboard(
              onSubmit: (pin) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("PIN confirmed: $pin")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
