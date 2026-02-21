import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/PasswordTemplate.dart';
import 'package:histoires_prophetes/widgets/SelectableField.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PasswordTemplate(
      title: l10n.forgotPassword,
      description: l10n.selectContactDetailsForReset,
      buttonText: l10n.continueButton,
      inputWidget: Column(
        children: [
          SelectableField(
            label: l10n.email,
            icon: Icons.email_outlined,
            isSelected: selectedOption == "email",
            onTap: () => setState(() => selectedOption = "email"),
          ),
          const SizedBox(height: 12),
          SelectableField(
            label: l10n.phoneNumber,
            icon: Icons.phone_outlined,
            isSelected: selectedOption == "phone",
            onTap: () => setState(() => selectedOption = "phone"),
          ),
        ],
      ),
      onPressed: () {
        // Action
      },
    );
  }
}