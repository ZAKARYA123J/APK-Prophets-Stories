import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/VerificationCode.dart';

class EmailVerificationPage extends StatefulWidget {
  const EmailVerificationPage({super.key});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  final List<TextEditingController> codeControllers =
      List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return VerificationCode(
      title: "Email Verification",
      message: "Please enter the 4 digit code sent to your email address",
      controllers: codeControllers,
      onVerify: () {
        final code = codeControllers.map((c) => c.text).join();
        print("Email code: $code");
      },
      onResend: () {
        print("Resend email OTP");
      },
    );
  }
}
