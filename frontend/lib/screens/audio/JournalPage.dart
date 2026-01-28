import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/JournalCard.dart'; 

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "My Journal",
              subtitle: "Prophet YUSUF",
              onBack: () {
                Navigator.pop(context);
              },
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Write New Entry",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    maxLines: 8,
                    style: const TextStyle(color: Colors.grey),
                    decoration: InputDecoration(
                      hintText:
                          "Share your thoughts, reflections and what you’ve learned",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white, 
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade400), 
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade600), 
                      ),
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),

                  const SizedBox(height: 24),

                  CustomButton(
                    text: "Save Entry",
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Entry saved successfully!"),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  JournalCard(
                    date: "Yesterday",
                    content:
                      "The dream interpretation is fascinating. I need to reflect more on how Allah communicates with us in different ways.",
                    onDelete: () {
                    },
                  ),


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
