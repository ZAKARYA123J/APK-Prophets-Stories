import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/screens/auth/signUpPage.dart';
import 'package:histoires_prophetes/screens/home/home_screen.dart';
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
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => LoginPage()), 
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent, // fond transparent
                                    side: BorderSide(color: AppColors.yellowColor, width: 2), // bordure colorée
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 0, // pas d'ombre
                                  ),
                                  child: const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.yellowColor, // texte coloré
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              bottomLinkText: 'Continue as Guest',
                              onBottomLinkPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => HomeScreen()),
                                );
                              },
                              onContinue: () {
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
      onSkip: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      },
    );
  }
}


