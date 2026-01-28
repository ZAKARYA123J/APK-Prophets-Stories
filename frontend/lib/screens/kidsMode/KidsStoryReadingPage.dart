import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/KidsStoryReading.dart';

class KidsStoryReadingPage extends StatelessWidget {
  const KidsStoryReadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KidsStoryReading(
      imagePath: 'assets/images/image14.png',
      content: "Once upon a time, there lived a kind and gentle man named Prophet Ibrahim (AS)...",
      activeIndex: 0,
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => KidsStoryReading(
              imagePath: 'assets/images/image15.png',
              content: "One night, Prophet Ibrahim (AS) had a very special dream...",
              activeIndex: 1,
              onBack: () => Navigator.pop(context),
              onNext: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => KidsStoryReading(
                      imagePath: 'assets/images/image16.png',
                      content: "Prophet Ibrahim (AS) went to speak to his son...",
                      activeIndex: 2,
                      onBack: () => Navigator.pop(context),
                      onNext: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => KidsStoryReading(
                              imagePath: 'assets/images/image17.png',
                              content: "They walked together to a quiet place...",
                              activeIndex: 3,
                              onBack: () => Navigator.pop(context),
                              onNext: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => KidsStoryReading(
                                      imagePath: 'assets/images/image18.png',
                                      content: "His son walked beside him with courage and faith...",
                                      activeIndex: 4,
                                      onBack: () => Navigator.pop(context),
                                      onNext: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => KidsStoryReading(
                                              imagePath: 'assets/images/image17.png',
                                              content: "They both believed that Allah always knows what is best...",
                                              activeIndex: 5,
                                              onBack: () => Navigator.pop(context),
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
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
