import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/KidsStories.dart';

class KidsStoriesPage extends StatelessWidget {
  const KidsStoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "Stories",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Pick a story to read",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView(
              children: const [
                KidsStories(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
