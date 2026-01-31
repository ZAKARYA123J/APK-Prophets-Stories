import 'package:flutter/material.dart';
import 'package:histoires_prophetes/models/Duaa/DuaaModel.dart';
import 'package:histoires_prophetes/widgets/DuaaCard.dart';
import 'package:histoires_prophetes/widgets/DuaaCategorySelector.dart';
import 'package:histoires_prophetes/widgets/DuaaHeader.dart';
import 'package:histoires_prophetes/widgets/DuaaOfTheDayCard.dart';
import 'package:histoires_prophetes/widgets/HeaderHome.dart';

class DuaaScreen extends StatefulWidget {
  const DuaaScreen({super.key});

  @override
  State<DuaaScreen> createState() => _DuaaScreenState();
}

class _DuaaScreenState extends State<DuaaScreen> {
  String selectedCategory = "All";

  final List<DuaaModel> allDuaas = [
  DuaaModel(title: "Dua for Morning", texte : "All praise is due to Allah who gave me life this morning.", category: "Morning"),
  DuaaModel(title: "Dua for Morning", texte : "In the name of Allah, may nothing harm me today by His permission.", category: "Morning"),
  DuaaModel(title: "Dua for Morning", texte : "O Allah, fill my heart with light and guide me throughout this day.", category: "Morning"),
  DuaaModel(title: "Dua for Morning", texte : "O Allah, I begin this morning with Your help, Your mercy, and Your blessings.", category: "Morning"),
  DuaaModel(title: "Dua for Morning", texte : "O Allah, make today’s tasks easy for me and remove every difficulty.", category: "Morning"),
  DuaaModel(title: "Dua for Morning", texte : "All praise is for Allah who gave us life after having taken it from us, and to Him is the resurrection.", category: "Morning"),
  DuaaModel(title: "Dua for Evening", texte : "O Allah, thank You for guiding me through this day.", category: "Evening"),
  DuaaModel(title: "Dua for Evening", texte : "Allah, protect me tonight from harm, fear, and anything that troubles the heart.", category: "Evening"),
  DuaaModel(title: "Dua for Evening", texte : "O Allah, grant my heart peace and let this night be a source of rest.", category: "Evening"),
  DuaaModel(title: "Dua for Evening", texte : "O Allah, forgive me for every mistake I made today.", category: "Evening"),
  DuaaModel(title: "Dua for Evening", texte : "I place my night in Your care, O Allah. Watch over me and those I love.", category: "Evening"),
  DuaaModel(title: "Dua for Evening", texte : "In Your name, O Allah, I die and I live.", category: "Evening"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, shield me from anything that harms me, seen or unseen.", category: "Protection"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, remove fear from my heart and replace it with courage.", category: "Protection"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, keep me safe from every evil around me.", category: "Protection"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, protect my mind, my heart, and my steps wherever I go.", category: "Protection"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, protect me and my family with Your mercy and care.", category: "Protection"),
  DuaaModel(title: "Dua for Protection", texte : "O Allah, protect me from in front of me, behind me, on my right, and on my left.", category: "Protection"),
  DuaaModel(title: "Dua for Gratitude", texte : "All praise is for Allah, Lord of the worlds.", category: "Gratitude"),
  DuaaModel(title: "Dua for Gratitude", texte : "All praise is to Allah for every blessing.", category: "Gratitude"),
  DuaaModel(title: "Dua for Gratitude", texte : "All praise is to Allah who granted me health and returned my soul to me.", category: "Gratitude"),
  DuaaModel(title: "Dua for Gratitude", texte : "All praise is to Allah who gave us life for a new day.", category: "Gratitude"),
  DuaaModel(title: "Dua for Gratitude", texte : "All praise is to Allah for His provision and generosity.", category: "Gratitude"),
  DuaaModel(title: "Dua for Gratitude", texte : "O Allah, make my heart grateful for Your blessings", category: "Gratitude"),
  DuaaModel(title: "Dua for Forgiveness", texte : "My Lord, forgive me and have mercy on me.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Forgiveness", texte : "O Allah, forgive all my sins the small and the great.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Forgiveness", texte : "Our Lord, we have wronged ourselves; so forgive us.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Forgiveness", texte : "Forgive my sins, O Most Merciful.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Forgiveness", texte : "I seek forgiveness from Allah, my Lord.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Forgiveness", texte : "I seek forgiveness from Allah the Magnificient.", category: "Forgiveness"),
  DuaaModel(title: "Dua for Parents", texte : "O Allah, have mercy on my parents.", category: "Parents"),
  DuaaModel(title: "Dua for Parents", texte : "My Lord, forgive me and my parents.", category: "Parents"),
  DuaaModel(title: "Dua for Parents", texte : "My Lord, have mercy on them as they raised me when I was small.", category: "Parents"),
  DuaaModel(title: "Dua for Parents", texte : "O Allah, bless my parents with health and long life.", category: "Parents"),
  DuaaModel(title: "Dua for Parents", texte : "O Allah, grant my parents the best of this world and the next.", category: "Parents"),
  DuaaModel(title: "Dua for Parents", texte : "My Lord, have mercy upon them as they brought me up when I was small.", category: "Parents"),
  DuaaModel(title: "Dua for Anxiety", texte : "O Allah, there is no ease except what You make easy.", category: "Anxiety"),
  DuaaModel(title: "Dua for Anxiety", texte : "Allah is sufficient for me; there is no deity except Him.", category: "Anxiety"),
  DuaaModel(title: "Dua for Anxiety", texte : "O Ever-Living, O Sustainer, I seek relief through Your mercy.", category: "Anxiety"),
  DuaaModel(title: "Dua for Anxiety", texte : "O Allah, send down Your tranquility upon me.", category: "Anxiety"),
  DuaaModel(title: "Dua for Anxiety", texte : "O Allah, remove my anxiety and sorrow.", category: "Anxiety"),
  DuaaModel(title: "Dua for Anxiety", texte : "O Allah, I seek refuge in You from anxiety, grief, helplessness, and laziness.", category: "Anxiety"),
  DuaaModel(title: "Dua for Travel", texte : "O Allah, You are the Companion on this journey.", category: "Travel"),
  DuaaModel(title: "Dua for Travel", texte : "O Allah, make my travel easy and safe.", category: "Travel"),
  DuaaModel(title: "Dua for Travel", texte : "In the name of Allah, I place my trust in Allah.", category: "Travel"),
  DuaaModel(title: "Dua for Travel", texte : "Glory be to Him who has made this vehicle easy for us.", category: "Travel"),
  DuaaModel(title: "Dua for Travel", texte : "O Allah, bring me back home safely.", category: "Travel"),
  DuaaModel(title: "Dua for Travel", texte : "O Allah, make this journey good for us, bless it for us.", category: "Travel"),];


  final List<String> categories = [
    "All",
    "Morning",
    "Evening",
    "Protection",
    "Gratitude",
    "Forgiveness",
    "Parents",
    "Anxiety",
    "Travel"
  ];

  List<DuaaModel> get filteredDuaas {
    if (selectedCategory == "All") return allDuaas;
    return allDuaas.where((d) => d.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const Duaaheader(),
          const SizedBox(height: 16),
          DuaaCategorySelector(
            categories: categories,
            onSelected: (value) {
              setState(() {
                selectedCategory = value;
              });
            },
          ),
          const SizedBox(height: 16),
        

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: filteredDuaas.length + 1, 
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    children: [
                      DuaaOfTheDayCard(
                        arabic: "اللّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ",
                        transliteration: "Allāhumma innī as'aluka al-'afwa wal-'āfiyah",
                        translation: "O Allah, I ask You for forgiveness and well-being.",
                        onViewFull: () {
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                  );
                } else {
                  final duaa = filteredDuaas[index - 1];
                  return DuaaCard(duaa: duaa);
                }
              },
            ),
          ),

        ],
      ),
    );
  }
}
