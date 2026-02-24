import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/resetForgetPasswordPage.dart';
import 'package:histoires_prophetes/widgets/VerificationCode.dart';

class PhoneVerificationPage extends StatefulWidget {
  const PhoneVerificationPage({super.key});

  @override
  State<PhoneVerificationPage> createState() => _PhoneVerificationPageState();
}

class _PhoneVerificationPageState extends State<PhoneVerificationPage> {
  final List<TextEditingController> codeControllers =
      List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return VerificationCode(
      title: l10n.phoneVerification,
      message: l10n.pleaseEnter4DigitCodeSentToPhone,
      heading: l10n.getYourCode,
      codeLabel: l10n.enterVerificationCode,
      verifyButtonText: l10n.verify,
      resendText: l10n.didntReceiveCodeResendOtp,
      controllers: codeControllers,
      onVerify: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ResetForgetPasswordPage(),
          ),
        );
      },
      onResend: () async {
        // TODO: call API to resend OTP; return false on failure
        return true;
      },
    );
  }
}
