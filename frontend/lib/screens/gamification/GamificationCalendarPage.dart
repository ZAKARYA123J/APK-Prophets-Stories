import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/GamificationCalendarInfoCard.dart';
import 'package:histoires_prophetes/widgets/GamificationChallengeHeader.dart';
import 'package:histoires_prophetes/widgets/GamificationFullCalendarDialog.dart';

class GamificationCalendarPage extends StatefulWidget {
  const GamificationCalendarPage({Key? key}) : super(key: key);

  @override
  State<GamificationCalendarPage> createState() => _GamificationCalendarPageState();
}

class _GamificationCalendarPageState extends State<GamificationCalendarPage> {
  int selectedDate = 23;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GamificationChallengeHeader(
        title: "Calendar",
        subtitle: "Engage in events and claim unique prizes.",
        coins: 100,
        onBack: () => Navigator.pop(context),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Carte réutilisable en haut
            const GamificationCalendarInfoCard(
              icon: Icons.book,
              title: "Week of the Prophets",
              description: "7 days of lessons and quizzes on a Prophet’s life",
            ),
            const SizedBox(height: 20),

            // Carte calendrier
            Center(
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Colors.grey, width: 1),
                ),
                child: SizedBox(
                  width: 380,
                  height: 220, // légèrement augmenté pour éviter overflow
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text(
                          "Calendar and Events",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: const [
                            Text("Mo", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Tu", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("We", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Th", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Fr", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Sa", style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Su", style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: List.generate(7, (index) {
                            int day = 22 + index;
                            bool isSelected = day == selectedDate;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedDate = day;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.yellowColor : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  "$day",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? Colors.black : Colors.black87,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.yellowColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => const GamificationFullCalendarDialog(),
                              );
                            },
                            child: const Text(
                              "See more",
                              style: TextStyle(
                                color: AppColors.greenColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
