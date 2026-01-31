import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/GamificationMainHeader.dart';

class GamificationScreen extends StatelessWidget {
  const GamificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
         GamificationMainHeader(
          onBack: () => Navigator.pop(context),
          title: "Your Spiritual Progress",
          subtitle: "Keep learning and earning rewards",
        ),


          
        ],
      ),
    );
  }
}
