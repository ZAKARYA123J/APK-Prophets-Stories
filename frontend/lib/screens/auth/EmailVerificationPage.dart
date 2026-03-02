import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/services/AuthService.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/textField.dart';

class EmailVerificationPage extends StatefulWidget {
  final String email;
  const EmailVerificationPage({super.key, required this.email});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  final TextEditingController otpController = TextEditingController();
  String? otpError;
  bool isLoading = false;

  Future<void> _verifyOtp() async {
    if (otpController.text.isEmpty) {
      setState(() {
        otpError = AppLocalizations.of(context)!.pleaseEnterVerificationCode;
      });
      return;
    }

    setState(() {
      isLoading = true;
      otpError = null;
    });

    final result = await AuthService.verifyOtp(widget.email, otpController.text);

    if (mounted) {
      setState(() {
        isLoading = false;
      });

      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Email vérifié avec succès')),
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
          (route) => false,
        );
      } else {
        setState(() {
          otpError = result['error'] ?? 'Code OTP invalide';
        });
      }
    }
  }

  Future<void> _resendOtp() async {
    setState(() {
      isLoading = true;
    });

    final result = await AuthService.resendOtp(widget.email);

    if (mounted) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['success'] == true 
          ? (result['message'] ?? 'Nouveau code envoyé') 
          : (result['error'] ?? 'Erreur lors de l\'envoi'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                l10n.emailVerification,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.pleaseEnter4DigitCodeSentToEmail.replaceAll('4', '6'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.greyColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.email,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 40),
              textField(
                label: l10n.enterVerificationCode,
                icon: Icons.lock_outline,
                controller: otpController,
                errorText: otpError,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 40),
              if (isLoading)
                const Center(child: CircularProgressIndicator())
              else
                CustomButton(
                  text: l10n.verify,
                  onPressed: _verifyOtp,
                ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: isLoading ? null : _resendOtp,
                child: Text(
                  l10n.didntReceiveCodeResendOtp,
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
