import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({super.key});

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  final Map<String, String> faqData = {
    "What is this app for?":
        "This app helps you learn and save duas, read stories of the prophets, take quizzes, and grow spiritually.",
    "Do I need an account?":
        "An account is required to save your progress, favorites, and streaks.",
    "Is the content authentic?":
        "We use widely recognized Islamic sources. However, we encourage users to confirm important matters with trusted scholars.",
    "How can I turn on/off notifications?":
        "Go to Settings → Notifications and choose the reminders you want.",
    "Why are my favorites not syncing?":
        "Make sure you are logged in and have a stable internet connection.",
    "Is the app free?":
        "Yes, the app is free. Some optional features may require an upgrade.",
  };

  final Map<String, bool> expandedState = {};

  @override
  void initState() {
    super.initState();
    for (var key in faqData.keys) {
      expandedState[key] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "FAQ",
            subtitle: "Frenquently Asked Questions ",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: faqData.length,
              itemBuilder: (context, index) {
                final question = faqData.keys.elementAt(index);
                final answer = faqData[question]!;
                final isExpanded = expandedState[question]!;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          expandedState[question] = !isExpanded;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                question,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Icon(
                              isExpanded
                                  ? Icons.expand_less
                                  : Icons.expand_more,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: isExpanded
                          ? Container(
                              key: ValueKey(question),
                              margin:
                                  const EdgeInsets.only(top: 8, bottom: 16),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: Colors.grey.shade300),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                answer,
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87),
                              ),
                            )
                          : const SizedBox(height: 16),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
