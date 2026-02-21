import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/models/Duaa/DuaaModel.dart';
import 'package:histoires_prophetes/screens/duaa/duaa_data.dart';
import 'package:histoires_prophetes/widgets/DuaaCard.dart';

class DuaaSearchPage extends StatefulWidget {
  const DuaaSearchPage({super.key});

  @override
  State<DuaaSearchPage> createState() => _DuaaSearchPageState();
}

class _DuaaSearchPageState extends State<DuaaSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String keyword = "";

  late final List<DuaaModel> allDuaas = getAllDuaas();

  List<DuaaModel> filteredDuaas(BuildContext context) {
    if (keyword.isEmpty) return [];
    final locale = Localizations.localeOf(context).languageCode;
    return allDuaas.where((duaa) =>
      duaa.getTitle(locale).toLowerCase().contains(keyword.toLowerCase()) ||
      duaa.getTexte(locale).toLowerCase().contains(keyword.toLowerCase()) ||
      duaa.categoryKey.toLowerCase().contains(keyword.toLowerCase())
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

            if (keyword.isNotEmpty && filteredDuaas(context).isEmpty)
              const Center(
                child: Text(
                  "No duas found\nTry another keyword or browse categories.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),

            if (filteredDuaas(context).isNotEmpty)
              Column(
                children: filteredDuaas(context).map((duaa) => DuaaCard(duaa: duaa)).toList(),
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
