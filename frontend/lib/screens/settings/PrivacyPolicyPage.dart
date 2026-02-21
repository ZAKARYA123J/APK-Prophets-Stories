import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: AppLocalizations.of(context)!.privacyPolicy,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.privacyIntro,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyInfoWeCollect,
                    AppLocalizations.of(context)!.privacyInfoWeCollectBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyHowWeUse,
                    AppLocalizations.of(context)!.privacyHowWeUseBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyDataProtection,
                    AppLocalizations.of(context)!.privacyDataProtectionBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyPermissions,
                    AppLocalizations.of(context)!.privacyPermissionsBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyYourChoices,
                    AppLocalizations.of(context)!.privacyYourChoicesBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyChildrensPrivacy,
                    AppLocalizations.of(context)!.privacyChildrensPrivacyBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyUpdates,
                    AppLocalizations.of(context)!.privacyUpdatesBody,
                  ),
                  _section(
                    context,
                    AppLocalizations.of(context)!.privacyContact,
                    AppLocalizations.of(context)!.privacyContactBody,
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
      padding: const EdgeInsets.only(bottom: 20),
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
