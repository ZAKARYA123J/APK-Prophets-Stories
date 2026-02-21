import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({super.key});

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  late List<String> _faqKeys;
  final Map<String, bool> _expandedState = {};

  @override
  void initState() {
    super.initState();
    _faqKeys = [
      'faqWhatIsAppFor',
      'faqNeedAccount',
      'faqContentAuthentic',
      'faqNotifications',
      'faqFavoritesNotSyncing',
      'faqAppFree',
    ];
    for (var key in _faqKeys) {
      _expandedState[key] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.faq,
            subtitle: l10n.frequentlyAskedQuestions,
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _faqKeys.length,
              itemBuilder: (context, index) {
                final questionKey = _faqKeys[index];
                final question = questionKey == 'faqWhatIsAppFor'
                    ? l10n.faqWhatIsAppFor
                    : questionKey == 'faqNeedAccount'
                        ? l10n.faqNeedAccount
                        : questionKey == 'faqContentAuthentic'
                            ? l10n.faqContentAuthentic
                            : questionKey == 'faqNotifications'
                                ? l10n.faqNotifications
                                : questionKey == 'faqFavoritesNotSyncing'
                                    ? l10n.faqFavoritesNotSyncing
                                    : l10n.faqAppFree;
                final answer = questionKey == 'faqWhatIsAppFor'
                    ? l10n.faqWhatIsAppForAnswer
                    : questionKey == 'faqNeedAccount'
                        ? l10n.faqNeedAccountAnswer
                        : questionKey == 'faqContentAuthentic'
                            ? l10n.faqContentAuthenticAnswer
                            : questionKey == 'faqNotifications'
                                ? l10n.faqNotificationsAnswer
                                : questionKey == 'faqFavoritesNotSyncing'
                                    ? l10n.faqFavoritesNotSyncingAnswer
                                    : l10n.faqAppFreeAnswer;
                final isExpanded = _expandedState[questionKey]!;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _expandedState[questionKey] = !isExpanded;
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
                              key: ValueKey(questionKey),
                              margin:
                                  const EdgeInsets.only(top: 8, bottom: 16),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: Colors.grey.shade300),
                                boxShadow: [
                                  const BoxShadow(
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
