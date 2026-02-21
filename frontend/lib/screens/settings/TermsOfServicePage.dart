import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: AppLocalizations.of(context)!.termsOfService,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsUseOfApp,
                    AppLocalizations.of(context)!.termsUseOfAppBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsAccountsSecurity,
                    AppLocalizations.of(context)!.termsAccountsSecurityBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsContent,
                    AppLocalizations.of(context)!.termsContentBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsUserInteractions,
                    AppLocalizations.of(context)!.termsUserInteractionsBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsUpdatesChanges,
                    AppLocalizations.of(context)!.termsUpdatesChangesBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsLimitationLiability,
                    AppLocalizations.of(context)!.termsLimitationLiabilityBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsTermination,
                    AppLocalizations.of(context)!.termsTerminationBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.termsAcceptance,
                    AppLocalizations.of(context)!.termsAcceptanceBody,
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }
}
