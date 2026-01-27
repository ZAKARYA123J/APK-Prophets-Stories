import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/OfflineCard.dart'; 

class OfflinePage extends StatelessWidget {
  const OfflinePage({super.key});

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
              title: "Offline Mode",
              subtitle: "Your downloaded stories",
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 24),

            OfflineCard(
              title: "Prophet Yusuf (AS)",
              subtitle: "The story of patience, dreams",
              chapterCount: 12,
              sizeMB: 12.5,
              icon: Icons.menu_book,
              onTap: () => debugPrint("Open Yusuf"),
            ),

            const SizedBox(height: 12),

            OfflineCard(
              title: "Prophet Ibrahim (AS)",
              subtitle: "Father of Prophets",
              chapterCount: 8,
              sizeMB: 12.5,
              icon: Icons.menu_book,
              onTap: () => debugPrint("Open Ibrahim"),
            ),
          ],
        ),
      ),
    );
  }
}
