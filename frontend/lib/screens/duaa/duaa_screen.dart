import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:histoires_prophetes/models/Duaa/DuaaModel.dart';
import 'package:histoires_prophetes/widgets/DuaaCard.dart';
import 'package:histoires_prophetes/widgets/DuaaCategorySelector.dart';
import 'package:histoires_prophetes/widgets/DuaaHeader.dart';
import 'package:histoires_prophetes/widgets/DuaaOfTheDayCard.dart';
import 'package:histoires_prophetes/screens/duaa/duaa_data.dart';
import 'package:histoires_prophetes/widgets/HeaderHome.dart';
import 'package:histoires_prophetes/constants/colors.dart';
class DuaaScreen extends StatefulWidget {
  const DuaaScreen({super.key});

  @override
  State<DuaaScreen> createState() => _DuaaScreenState();
}

class _DuaaScreenState extends State<DuaaScreen> {
  String selectedCategory = "All";
  late final List<DuaaModel> allDuaas = getAllDuaas();

  static const List<String> categoryKeys = [
    "All",
    "Morning",
    "Evening",
    "Protection",
    "Gratitude",
    "Forgiveness",
    "Parents",
    "Anxiety",
    "Travel",
  ];

  List<DuaaModel> get filteredDuaas {
    if (selectedCategory == "All") return allDuaas;
    return allDuaas.where((d) => d.categoryKey == selectedCategory).toList();
  }

  // @override
  // void initState() {
  //   super.initState();
  //   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
  //     statusBarColor: AppColors.greenColor,
  //     statusBarIconBrightness: Brightness.light,
  //   ));
  // }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1B5E20),
            padding: EdgeInsets.only(top: statusBarHeight),
            child: const Duaaheader(),
          ),
          const SizedBox(height: 16),
          DuaaCategorySelector(
            categoryKeys: categoryKeys,
            onSelected: (value) {
              setState(() {
                selectedCategory = value;
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              physics: const ClampingScrollPhysics(), // ✅ Prevents overscroll bounce
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: filteredDuaas.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    children: [
                      DuaaOfTheDayCard(
                        arabic: "اللّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ",
                        transliteration: "Allāhumma innī as'aluka al-'afwa wal-'āfiyah",
                        translation: "O Allah, I ask You for forgiveness and well-being.",
                        onViewFull: () {},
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