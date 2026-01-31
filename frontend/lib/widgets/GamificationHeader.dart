import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class GamificationHeader extends StatelessWidget {
  final VoidCallback onBack;
  final String title;
  final String subtitle;
  final String coinText;

  const GamificationHeader({
    super.key,
    required this.onBack,
    required this.title,
    required this.subtitle,
    this.coinText = "100 AI Coins",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200, 
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32), 
      decoration: const BoxDecoration(
        color: AppColors.greenColor, 
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: GestureDetector(
              onTap: onBack,
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            ),
          ),

          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    coinText,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
