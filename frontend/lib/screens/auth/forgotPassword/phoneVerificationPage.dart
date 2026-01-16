import 'package:flutter/material.dart';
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
    return VerificationCode(
      title: "Phone Verification",
      message: "Please enter the 4 digit code sent to your phone number",
      controllers: codeControllers,
      onVerify: () {
        final code = codeControllers.map((c) => c.text).join();
        print("Phone code: $code");
      },
      onResend: () {
        print("Resend phone OTP");
      },
    );
  }
}
