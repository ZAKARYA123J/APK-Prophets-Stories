import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/HomeKidsHeader.dart';
import 'package:histoires_prophetes/widgets/KidsStories.dart';

class HomeKidsPage extends StatelessWidget {
  const HomeKidsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> stories = [ KidsStories()];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeKidsHeader(coins: 0),
          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Recommended stories",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: stories.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "No story yet",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Tap any story below to begin",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    children: stories,
                  ),
          ),
        ],
      ),
    );
  }
}
