import 'package:flutter/material.dart';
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
                      subtitle: 'Save favorites and continue where you left off',
                      activeIndex: 2, 
                      onContinue: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => HomeScreen()),
                        );
                      },
                      onSkip: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => HomeScreen()),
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
