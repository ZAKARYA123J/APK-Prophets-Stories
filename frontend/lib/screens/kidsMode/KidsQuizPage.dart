import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/KidsQuizHeader.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class KidsQuizPage extends StatefulWidget {
  const KidsQuizPage({super.key});

  @override
  State<KidsQuizPage> createState() => _KidsQuizPageState();
}

class _KidsQuizPageState extends State<KidsQuizPage> {
  String? selectedAnswer;
  bool isAnswered = false;
  static const int _correctIndex = 1; // Prophet Nuh

  void selectAnswer(int index) {
    setState(() {
      selectedAnswer = index.toString();
      isAnswered = true;
    });
  }

  Color getBorderColor(int index) {
    if (!isAnswered) return Colors.grey.shade300;
    if (selectedAnswer == index.toString() && index == _correctIndex) return AppColors.greenColor;
    if (selectedAnswer == index.toString() && index != _correctIndex) return Colors.red;
    return Colors.grey.shade300;
  }

  Color getTextColor(int index) {
    if (!isAnswered) return Colors.black87;
    if (selectedAnswer == index.toString() && index == _correctIndex) return AppColors.greenColor;
    if (selectedAnswer == index.toString() && index != _correctIndex) return Colors.red;
    return Colors.black87;
  }

  Color getBackgroundColor(int index) {
    if (!isAnswered) return Colors.white;
    if (selectedAnswer == index.toString() && index == _correctIndex) return AppColors.greenColor.withOpacity(0.1);
    if (selectedAnswer == index.toString() && index != _correctIndex) return Colors.red.withOpacity(0.1);
    return Colors.white;
  }

  List<String> _optionTitles(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      l10n.prophetAdamAs,
      l10n.prophetNuhAs,
      l10n.prophetIbrahimAs,
      l10n.prophetMusaAs,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          KidsQuizHeader(
            coins: 0,
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200, 
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/image13.png',
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppLocalizations.of(context)!.whoBuiltTheBigBoatArk,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  ..._optionTitles(context).asMap().entries.map((entry) {
                    final index = entry.key;
                    final option = entry.value;
                    return GestureDetector(
                      onTap: () => selectAnswer(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: getBackgroundColor(index),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: getBorderColor(index),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selectedAnswer == index.toString()
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: getBorderColor(index),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              option,
                              style: TextStyle(
                                fontSize: 15,
                                color: getTextColor(index),
                                fontWeight: selectedAnswer == index.toString()
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 12),

                  Opacity(
                    opacity: selectedAnswer != null ? 1 : 0.4,
                    child: AbsorbPointer(
                      absorbing: selectedAnswer == null,
                      child: CustomButton(
                        text: AppLocalizations.of(context)!.nextQuestion,
                        onPressed: () {
                          debugPrint("Answer selected: $selectedAnswer");
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
