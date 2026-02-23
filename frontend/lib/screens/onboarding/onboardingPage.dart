import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/screens/auth/signUpPage.dart';
import 'package:histoires_prophetes/screens/onboarding/splashPage.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/Onboarding.dart';

class OnboardingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Onboarding(
      imagePath: 'assets/images/image4.png',
      title: 'Discover Stories from the Quran',
      subtitle: 'Read inspiring stories with meaning and context',
      activeIndex: 0,
      onContinue: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Onboarding(
              imagePath: 'assets/images/image7.png',
              title: 'Learn with AI Guidance',
              subtitle: 'Ask questions and understand deeper meaning',
              activeIndex: 1,
              onContinue: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Onboarding(
                      imagePath: 'assets/images/image8.png',
                      title: 'Track Your Journey',
                      subtitle:
                          'Save favorites and continue where you left off',
                      activeIndex: 2,
                      buttonText: 'Get Started',
                      showSkip: false,
                      onContinue: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Onboarding(
                              imagePath: 'assets/images/image9.png',
                              title: 'Welcome to the Prophets Journey',
                              subtitle: '',
                              activeIndex: 2,
                              showSkip: false,
                              showDots: false,
                              buttonText: 'Sign Up',
                              LoginButton:SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await markOnboardingCompleted();
                                    if (!context.mounted) return;
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => LoginPage()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent, 
                                    side: BorderSide(color: AppColors.yellowColor, width: 2),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 0, 
                                  ),
                                  child: const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.yellowColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              bottomLinkText: 'Continue as Guest',
                              onBottomLinkPressed: () async {
                                await markOnboardingCompleted();
                                if (!context.mounted) return;
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => BottomNav()),
                                );
                              },
                              onContinue: () async {
                                await markOnboardingCompleted();
                                if (!context.mounted) return;
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => SignUpPage()),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
      onSkip: () async {
        await markOnboardingCompleted();
        if (!context.mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => BottomNav()),
        );
      },
    );
  }
}


