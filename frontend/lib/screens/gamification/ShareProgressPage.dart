import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ShareProgressPage extends StatelessWidget {
  const ShareProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Header(
              title: "Share My Progress",
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 24),

            /// Titre principal
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "My Learning Progress",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Carte blanche avec bordure grise
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _ProgressItem(icon: Icons.monetization_on, label: "Coins", value: "135"),
                    _ProgressItem(icon: Icons.menu_book, label: "Verses", value: "35"),
                    _ProgressItem(icon: Icons.workspace_premium, label: "Badges", value: "2"),
                    _ProgressItem(icon: Icons.local_fire_department, label: "Streak", value: "7"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// Citation
            const Text(
              "“Small steps, done consistently.”",
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            /// Signature
            const Text(
              "Shared from Prophets’ Journey",
              style: TextStyle(
                fontSize: 12,
                color: Colors.black45,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

/// ✅ Widget pour chaque métrique
class _ProgressItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProgressItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.yellowColor,
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),

        SizedBox(height: 44),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quick Share",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16),

              /// ✅ Première ligne
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _ShareOption(icon: Icons.camera_alt, label: "Instagram"),
                  _ShareOption(icon: Icons.facebook, label: "Facebook"),
                  _ShareOption(icon: Icons.share, label: "X"),
                ],
              ),

              SizedBox(height: 16),

              /// ✅ Deuxième ligne
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _ShareOption(icon: Icons.message, label: "Messages"),
                  _ShareOption(icon: Icons.save_alt, label: "Save Image"),
                  _ShareOption(icon: Icons.more_horiz, label: "More"),
                  SizedBox(width: 48), // pour équilibrer la ligne
                ],
              ),
            ],
          ),
        ),

      ],
    );
  }
}

class _ShareOption extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ShareOption({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey.shade200,
          ),
          child: Icon(icon, color: Colors.black, size: 24),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black),
        ),
      ],
    );
  }
}
