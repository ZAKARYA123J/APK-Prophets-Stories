import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class KidsStoryReading extends StatelessWidget {
  final String imagePath;
  final String content;
  final int activeIndex;
  final VoidCallback? onNext;
  final VoidCallback? onBack;

  const KidsStoryReading({
    super.key,
    required this.imagePath,
    required this.content,
    required this.activeIndex,
    this.onNext,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFirstPage = onBack == null; 

    return Scaffold(
      backgroundColor: Colors.white, 
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: SizedBox(
                      width: 380,
                      height: 292,
                      child: Image.asset(imagePath, fit: BoxFit.cover),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: 380,
                    height: 200,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      content,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const Spacer(),

                  Row(
                    mainAxisAlignment: isFirstPage
                        ? MainAxisAlignment.end 
                        : MainAxisAlignment.spaceBetween, 
                    children: [
                      if (onBack != null)
                        SizedBox(
                          width: 155,
                          height: 45,
                          child: OutlinedButton(
                            onPressed: onBack,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AppColors.yellowColor,
                                width: 2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.all(10),
                              backgroundColor: Colors.transparent,
                            ),
                            child: const Text(
                              "Back",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      if (onNext != null)
                        SizedBox(
                          width: 155,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: onNext,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.yellowColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.all(10),
                            ),
                            child: const Text("Next"),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
