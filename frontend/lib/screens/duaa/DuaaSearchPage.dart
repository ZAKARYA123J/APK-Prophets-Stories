import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/models/Duaa/DuaaModel.dart';
import 'package:histoires_prophetes/widgets/DuaaCard.dart';

class DuaaSearchPage extends StatefulWidget {
  const DuaaSearchPage({super.key});

  @override
  State<DuaaSearchPage> createState() => _DuaaSearchPageState();
}

class _DuaaSearchPageState extends State<DuaaSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String keyword = "";

  final List<DuaaModel> allDuaas = [
    DuaaModel(title: "Dua for Morning", texte: "All praise is due to Allah who gave me life this morning.", category: "Morning"),
    DuaaModel(title: "Dua for Morning", texte: "In the name of Allah, may nothing harm me today by His permission.", category: "Morning"),
    DuaaModel(title: "Dua for Evening", texte: "O Allah, thank You for guiding me through this day.", category: "Evening"),
    DuaaModel(title: "Dua for Protection", texte: "O Allah, shield me from anything that harms me, seen or unseen.", category: "Protection"),
  ];

  List<DuaaModel> get filteredDuaas {
    if (keyword.isEmpty) return [];
    return allDuaas.where((duaa) =>
      duaa.title.toLowerCase().contains(keyword.toLowerCase()) ||
      duaa.texte.toLowerCase().contains(keyword.toLowerCase()) ||
      duaa.category.toLowerCase().contains(keyword.toLowerCase())
    ).toList();
  }

  void updateSearch(String value) {
    setState(() {
      keyword = value;
    });
  }

  void selectCategory(String category) {
    setState(() {
      keyword = category;
      _searchController.text = category;
    });
  }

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
              controller: _searchController,
              onChanged: updateSearch,
              style: const TextStyle(color: Colors.grey),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                hintText: 'Search for Duaa',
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
              "Categories",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _SearchTag(label: "Morning", onTap: selectCategory),
                _SearchTag(label: "Evening", onTap: selectCategory),
                _SearchTag(label: "Parents", onTap: selectCategory),
                _SearchTag(label: "Anxiety", onTap: selectCategory),
                _SearchTag(label: "Travel", onTap: selectCategory),
                _SearchTag(label: "Protection", onTap: selectCategory),
                _SearchTag(label: "Gratitude", onTap: selectCategory),
                _SearchTag(label: "Forgiveness", onTap: selectCategory),
              ],
            ),

            const SizedBox(height: 32),

            if (keyword.isNotEmpty && filteredDuaas.isEmpty)
              const Center(
                child: Text(
                  "No duas found\nTry another keyword or browse categories.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),

            if (filteredDuaas.isNotEmpty)
              Column(
                children: filteredDuaas.map((duaa) => DuaaCard(duaa: duaa)).toList(),
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchTag extends StatelessWidget {
  final String label;
  final Function(String) onTap;

  const _SearchTag({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(label),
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
