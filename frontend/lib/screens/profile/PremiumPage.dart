import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/PremiumServices.dart';
import 'package:histoires_prophetes/widgets/header.dart';
import 'package:histoires_prophetes/widgets/pricing.dart';

class PremiumPage extends StatelessWidget {
  const PremiumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Go Premium",
              subtitle: "Unlock all features",
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 12),
            const PremiumServices(),

            const SizedBox(height: 12),
            const Pricing(),

            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: "Start Free Trial",
                onPressed: () {
                  // Action du bouton
                },
              ),
            ),

            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  "7-day free trial • Cancel anytime",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
