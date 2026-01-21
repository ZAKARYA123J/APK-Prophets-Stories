import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/HomeHeader.dart';
import 'package:histoires_prophetes/widgets/KidsModeNav.dart';
import 'package:histoires_prophetes/widgets/RecommendedStories.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderHome(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  KidsModeNav(
                    onTap: () {
                      // Navigation vers Kids Mode
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
