import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class ProfileUpdateSuccess extends StatelessWidget {
  final VoidCallback onDone;

  const ProfileUpdateSuccess({super.key, required this.onDone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: Center(
        child: Container(
          width: 300,
          height: 296,
          padding: const EdgeInsets.fromLTRB(16, 32, 16, 32),
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(24),
            border: Border.all(width: 1, color: Colors.grey.shade300),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        size: 28,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Profile Update Successful!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.yellowColor,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Your Profile has been successfully updated! 🎉",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.greyColor,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
              CustomButton(
                text: "Done",
                onPressed: onDone,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
