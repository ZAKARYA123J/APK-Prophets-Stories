import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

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
              title: "Search",
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 24),

            TextField(
              style: const TextStyle(color: Colors.grey),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                hintText: 'Search for a Story, Prophets, themes',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              "Popular Searches",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _SearchTag(label: "Prophet Yusuf"),
                _SearchTag(label: "Miracle"),
                _SearchTag(label: "Faith"),
                _SearchTag(label: "The great flood"),
                _SearchTag(label: "Splitting of the sea"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchTag extends StatelessWidget {
  final String label;

  const _SearchTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint("Tapped on $label");
        //  naviguer vers une page de résultats ici
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.greenColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.greenColor),
        ),
        child: Text(
          label,
          style: const TextStyle(color: AppColors.greenColor),
        ),
      ),
    );
  }
}
