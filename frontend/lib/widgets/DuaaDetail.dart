import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class DuaaDetailPage extends StatelessWidget {
  final String arabic;
  final String transliteration;
  final String translation;
  final List<String> benefits;

  const DuaaDetailPage({
    super.key,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.benefits,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa Detail",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DuaaArabicCard(arabic: arabic),
                  const SizedBox(height: 16),
                  const DuaaActionBar(),
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Transliteration", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  DuaaTextCard(text: transliteration),
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Meaning", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  DuaaTextCard(text: translation),
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, size: 20),
                        SizedBox(width: 6),
                        Text("Benefits", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  DuaaBenefitsCard(benefits: benefits),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class DuaaArabicCard extends StatelessWidget {
  final String arabic;

  const DuaaArabicCard({super.key, required this.arabic});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF7F1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        arabic,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          fontFamily: 'Scheherazade',
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class DuaaActionBar extends StatelessWidget {
  const DuaaActionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          Icon(Icons.volume_up, color: Colors.black),
          Icon(Icons.share, color: Colors.black),
          Icon(Icons.favorite_border, color: Colors.black),
        ],
      ),
    );
  }
}

class DuaaTextCard extends StatelessWidget {
  final String text;

  const DuaaTextCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 15, color: Colors.black87),
      ),
    );
  }
}

class DuaaBenefitsCard extends StatelessWidget {
  final List<String> benefits;

  const DuaaBenefitsCard({super.key, required this.benefits});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: benefits.map((b) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text("• $b", style: const TextStyle(fontSize: 15)),
        )).toList(),
      ),
    );
  }
}
