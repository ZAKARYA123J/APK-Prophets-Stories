import 'package:flutter/material.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/image11.png',
              height: 180,
            ),

            const SizedBox(height: 32),

            const Text(
              'Congratulations',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),


            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16), 
                child: Text(
                  "You have successfully reset your password",
                  textAlign: TextAlign.center, 
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
              'Enjoy your experience.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            CustomButton(
              text: 'Continue to login',
              onPressed: () {
                LoginPage();
              },
            ),
          ],
        ),
      ),
    );
  }
}
