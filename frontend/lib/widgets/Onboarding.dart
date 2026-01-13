import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class Onboarding extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final int activeIndex;

  final String buttonText;
  final Widget? LoginButton;
  final VoidCallback onContinue;

  final bool showSkip;
  final VoidCallback? onSkip;

  final bool showDots;

  final String? bottomLinkText;
  final VoidCallback? onBottomLinkPressed;

  const Onboarding({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.activeIndex,
    required this.onContinue,
    this.buttonText = 'Continue',
    this.LoginButton,
    this.showSkip = true,
    this.onSkip,
    this.showDots = true,
    this.bottomLinkText,
    this.onBottomLinkPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(imagePath, height: 350),
                const SizedBox(height: 32),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellowColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(buttonText),
                  ),
                ),

                if (LoginButton != null) ...[
                  const SizedBox(height: 16),
                  LoginButton!,
                ],

                if (bottomLinkText != null) ...[
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: onBottomLinkPressed,
                    child: Text(
                      bottomLinkText!,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],

                if (showDots) ...[
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _buildDot(index == activeIndex),
                      );
                    }),
                  ),
                ],
              ],
            ),
          ),

          if (showSkip && onSkip != null)
            Positioned(
              top: 40,
              right: 24,
              child: TextButton(
                onPressed: onSkip,
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.yellowColor : Colors.grey[400],
      ),
    );
  }
}
