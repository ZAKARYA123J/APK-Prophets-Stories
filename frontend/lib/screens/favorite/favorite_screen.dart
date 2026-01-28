import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/header.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool showStories = true;
  String selectedSort = 'Newest';

    void _showSortDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Spacer(),
                  const Text(
                    "Sort By",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.black),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.access_time, color: Colors.black),
                    title: Text(
                      "Newest",
                      style: TextStyle(
                        color: selectedSort == "Newest"
                            ? AppColors.greenColor
                            : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: selectedSort == "Newest"
                        ? const Icon(Icons.check_circle,
                            color: AppColors.greenColor)
                        : null,
                    onTap: () {
                      setState(() => selectedSort = "Newest");
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.arrow_downward, color: Colors.black),
                    title: Text(
                      "A-Z",
                      style: TextStyle(
                        color: selectedSort == "A-Z"
                            ? AppColors.greenColor
                            : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: selectedSort == "A-Z"
                        ? const Icon(Icons.check_circle,
                            color: AppColors.greenColor)
                        : null,
                    onTap: () {
                      setState(() => selectedSort = "A-Z");
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.arrow_upward, color: Colors.black),
                    title: Text(
                      "Z-A",
                      style: TextStyle(
                        color: selectedSort == "Z-A"
                            ? AppColors.greenColor
                            : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: selectedSort == "Z-A"
                        ? const Icon(Icons.check_circle,
                            color: AppColors.greenColor)
                        : null,
                    onTap: () {
                      setState(() => selectedSort = "Z-A");
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }


  final List<_FavoriteItem> favoriteStories = [
    _FavoriteItem(title: 'Prophet Nuh (AS)', subtitle: 'The Builder of the Ark', icon: Icons.person, onTap: () {}),
    _FavoriteItem(title: 'Prophet Hud (AS)', subtitle: 'Messenger to ʿĀd', icon: Icons.person, onTap: () {}),
    _FavoriteItem(title: 'Prophet Isa (AS)', subtitle: 'The Spirit of Allah', icon: Icons.person, onTap: () {}),
    _FavoriteItem(title: 'Prophet Ibrahim (AS)', subtitle: 'The Friend of Allah', icon: Icons.person, onTap: () {}),
    _FavoriteItem(title: 'Prophet Musa (AS)', subtitle: 'The Chosen Messenger', icon: Icons.person, onTap: () {}),
  ];

  final List<_FavoriteItem> favoriteDuas = [
    _FavoriteItem(title: 'Dua for Patience', subtitle: 'From Surah Al-Baqarah', icon: Icons.favorite_border, onTap: () {}),
    _FavoriteItem(title: 'Dua for Protection', subtitle: 'From Surah Al-Falaq', icon: Icons.favorite_border, onTap: () {}),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: 'Favorites',
              subtitle: 'Your saved Surahs and Duas',
              onBack: () => Navigator.pop(context),
            ),

            // ✅ Bouton Sort By placé après le header
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: _showSortDialog,
                  icon: const Icon(Icons.sort, color: Colors.black),
                  label: const Text(
                    "Sort By",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ✅ Toggle Stories / Duas
            Container(
  decoration: BoxDecoration(
    color: Colors.grey.shade200,
    borderRadius: BorderRadius.circular(12),
  ),
  padding: const EdgeInsets.all(4),
  child: Row(
    children: [
      Expanded(
        child: GestureDetector(
          onTap: () => setState(() => showStories = true),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: showStories ? AppColors.greenColor : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'Stories',
                style: TextStyle(
                  color: showStories ? Colors.white : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
      Expanded(
        child: GestureDetector(
          onTap: () => setState(() => showStories = false),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: !showStories ? AppColors.greenColor : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'Duas',
                style: TextStyle(
                  color: !showStories ? Colors.white : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  ),
),


            const SizedBox(height: 8),

            // ✅ Liste des favoris
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: showStories ? favoriteStories.length : favoriteDuas.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = showStories ? favoriteStories[index] : favoriteDuas[index];
                return _FavoriteCard(
                  title: item.title,
                  subtitle: item.subtitle,
                  icon: item.icon,
                  onTap: item.onTap,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  _FavoriteItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });
}

class _FavoriteCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _FavoriteCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.greenColor, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 13)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
