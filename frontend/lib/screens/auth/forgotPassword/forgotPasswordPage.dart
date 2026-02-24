import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/emailVerificationCodePage.dart';
import 'package:histoires_prophetes/screens/auth/forgotPassword/phoneVerificationPage.dart';
import 'package:histoires_prophetes/widgets/PasswordTemplate.dart';
import 'package:histoires_prophetes/widgets/textField.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  String? _emailError;
  String? _phoneError;
  String? _topError;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onInputChanged);
    _phoneController.addListener(_onInputChanged);
  }

  void _onInputChanged() => setState(() {});

  @override
  void dispose() {
    _emailController.removeListener(_onInputChanged);
    _phoneController.removeListener(_onInputChanged);
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  /// Show email field when phone is empty (so user can type email and phone hides).
  bool get _showEmailField => _phoneController.text.trim().isEmpty;

  /// Show phone field when email is empty (so user can type phone and email hides).
  bool get _showPhoneField => _emailController.text.trim().isEmpty;

  static bool _looksLikeEmail(String s) {
    final t = s.trim();
    if (t.isEmpty) return false;
    if (!t.contains('@')) return false;
    // Reject if it looks like a phone (mostly digits and +)
    final digits = t.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length >= 8 && digits.length >= t.length ~/ 2) return false;
    return true;
  }

  static bool _looksLikePhone(String s) {
    final t = s.trim().replaceAll(RegExp(r'[\s\-]'), '');
    if (t.isEmpty) return false;
    final digitsOnly = t.replaceAll(RegExp(r'[^0-9]'), '');
    if (t.startsWith('+')) return digitsOnly.length >= 8;
    return digitsOnly.length >= 8 && digitsOnly == t || RegExp(r'^\+?[0-9\s\-]+$').hasMatch(t);
  }

  void _onContinue() {
    final l10n = AppLocalizations.of(context)!;
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();

    setState(() {
      _emailError = null;
      _phoneError = null;
      _topError = null;
    });

    if (email.isEmpty && phone.isEmpty) {
      setState(() {
        _topError = l10n.pleaseEnterEmailOrPhone;
        _emailError = l10n.pleaseEnterEmail;
        _phoneError = l10n.pleaseEnterPhoneNumber;
      });
      return;
    }

    if (email.isNotEmpty && phone.isEmpty) {
      if (!_looksLikeEmail(email)) {
        setState(() => _emailError = l10n.validEmail);
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EmailVerificationPage(),
        ),
      );
      return;
    }

    if (phone.isNotEmpty && email.isEmpty) {
      if (!_looksLikePhone(phone)) {
        setState(() => _phoneError = l10n.validPhoneNumber);
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PhoneVerificationPage(),
        ),
      );
      return;
    }

    // Both filled: prefer email if it looks like email, else use phone
    if (_looksLikeEmail(email)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EmailVerificationPage(),
        ),
      );
    } else if (_looksLikePhone(phone)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PhoneVerificationPage(),
        ),
      );
    } else {
      setState(() {
        _emailError = l10n.validEmail;
        _phoneError = l10n.validPhoneNumber;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PasswordTemplate(
      title: l10n.forgotPassword,
      description: l10n.selectContactDetailsForReset,
      buttonText: l10n.continueButton,
      topError: _topError,
      inputWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_showEmailField) ...[
            textField(
              label: l10n.email,
              icon: Icons.email_outlined,
              controller: _emailController,
              errorText: _emailError,
            ),
            if (_showPhoneField) const SizedBox(height: 12),
          ],
          if (_showPhoneField)
            textField(
              label: l10n.phoneNumber,
              icon: Icons.phone_outlined,
              controller: _phoneController,
              errorText: _phoneError,
            ),
          if (_showEmailField && _showPhoneField) const SizedBox(height: 12),
        ],
      ),
      onPressed: _onContinue,
    );
  }
}
