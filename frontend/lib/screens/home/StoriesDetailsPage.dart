import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/audio/AudioPage.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class StoriesDetailsPage extends StatelessWidget {
  const StoriesDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Prophet Yusuf",
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            const Text(
              "Chapter 1: The Dream",
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () { Navigator.push( context, MaterialPageRoute( builder: (context) => const AudioPage(), ), ); },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Play Audio"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellowColor,
                    foregroundColor: AppColors.greenColor,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: IconButton(
                        onPressed: () {
                          debugPrint("Favorite tapped");
                        },
                        icon: const Icon(Icons.favorite_border, color: AppColors.greenColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: IconButton(
                        onPressed: () {
                          debugPrint("Share tapped");
                        },
                        icon: const Icon(Icons.share, color: AppColors.greenColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              "Yusuf was a gentle and beautiful boy, loved dearly by his father, Prophet Yaqub. "
              "One night, Yusuf awoke from sleep with a strange excitement in his heart. He had had a dream, "
              "one that felt more real than any he had ever experienced. Without wasting a moment, he ran to his father...\n\n"
              "“O my father!” Yusuf exclaimed, his eyes wide with wonder. “I saw eleven stars, the sun, and the moon all bowing down to me!”",
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 32),

            CustomButton(
              text: "Next Chapter",
              onPressed: () {
                debugPrint("Next Chapter tapped");
              },
            ),
          ],
        ),
      ),
    );
  }
}
