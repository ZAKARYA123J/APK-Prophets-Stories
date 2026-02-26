import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/StatusBanner.dart';

class VerificationCode extends StatefulWidget {
  final String title;
  final String message;
  final String heading;
  final String codeLabel;
  final String verifyButtonText;
  final String resendText;
  final VoidCallback onVerify;
  /// Called when user taps resend. Return true if code was sent, false otherwise.
  /// Result is shown as green (success) or red (failure) banner instead of bottom snackbar.
  final Future<bool> Function() onResend;
  final List<TextEditingController> controllers;
  final VoidCallback? onBack;

  /// Resend cooldown in seconds (e.g. 60 = 1 minute).
  final int resendCooldownSeconds;

  const VerificationCode({
    super.key,
    required this.title,
    required this.message,
    required this.onVerify,
    required this.onResend,
    required this.controllers,
    this.onBack,
    this.resendCooldownSeconds = 60,
    String? heading,
    String? codeLabel,
    String? verifyButtonText,
    String? resendText,
  })  : heading = heading ?? 'Get Your Code',
        codeLabel = codeLabel ?? 'Enter Verification code',
        verifyButtonText = verifyButtonText ?? 'Verify',
        resendText = resendText ?? "Didn't receive the code? Resend OTP";

  @override
  State<VerificationCode> createState() => _VerificationCodeState();
}

class _VerificationCodeState extends State<VerificationCode> {
  late List<FocusNode> _focusNodes;
  int _cooldownRemaining = 0;
  Timer? _cooldownTimer;
  /// null = hide, true = green (code sent), false = red (failed to send)
  bool? _sendBannerSuccess;
  /// Shown when user taps Verify with incomplete code (red banner).
  String? _verifyError;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(widget.controllers.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final fn in _focusNodes) {
      fn.dispose();
    }
    _cooldownTimer?.cancel();
    super.dispose();
  }

  String _formatCooldown(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _startCooldown() {
    _cooldownTimer?.cancel();
    setState(() => _cooldownRemaining = widget.resendCooldownSeconds);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _cooldownRemaining--;
        if (_cooldownRemaining <= 0) t.cancel();
      });
    });
  }

  void _onVerifyPressed() {
    final code = widget.controllers.map((c) => c.text.trim()).join();
    if (code.length != widget.controllers.length) {
      final l10n = AppLocalizations.of(context)!;
      setState(() => _verifyError = l10n.pleaseEnterVerificationCode);
      return;
    }
    setState(() => _verifyError = null);
    widget.onVerify();
  }

  void _clearVerifyError() {
    if (_verifyError != null) setState(() => _verifyError = null);
  }

  /// One banner slot: send result > verify error > cooldown. Returns (message, isSuccess).
  String? _buildBannerMessage(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_sendBannerSuccess != null) {
      return _sendBannerSuccess! ? l10n.codeSent : l10n.failedToSendCode;
    }
    if (_verifyError != null) return _verifyError;
    if (_cooldownRemaining > 0) {
      return l10n.pleaseWaitBeforeResend(_formatCooldown(_cooldownRemaining));
    }
    return null;
  }

  bool? _buildBannerIsSuccess(BuildContext context) {
    if (_sendBannerSuccess != null) return _sendBannerSuccess;
    if (_verifyError != null) return false;
    if (_cooldownRemaining > 0) return false;
    return null;
  }

  Future<void> _onResendPressed() async {
    if (_cooldownRemaining > 0) {
      // Banner is already shown in build() when _cooldownRemaining > 0
      return;
    }
    final success = await widget.onResend();
    if (!mounted) return;
    setState(() => _sendBannerSuccess = success);
    if (success) _startCooldown();
    // Auto-hide banner after 4 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) setState(() => _sendBannerSuccess = null);
    });
  }

  Widget _buildCodeBox(int index) {
    final controller = widget.controllers[index];
    final focusNode = _focusNodes[index];
    final isLast = index == widget.controllers.length - 1;
    final isFirst = index == 0;

    final maxLen = index == 0 ? 4 : 1;
    return SizedBox(
      width: 50,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: maxLen,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.greenColor, width: 2),
          ),
        ),
        onChanged: (value) {
          _clearVerifyError();
          if (index == 0 && value.length == 4 && RegExp(r'^\d{4}$').hasMatch(value)) {
            for (var i = 0; i < widget.controllers.length; i++) {
              widget.controllers[i].text = value[i];
            }
            FocusScope.of(context).unfocus();
            return;
          }
          if (value.length == 1) {
            if (!isLast) {
              FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
            } else {
              focusNode.unfocus();
            }
          } else if (value.isEmpty && !isFirst) {
            FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
          }
        },
        onTap: () {
          controller.selection = TextSelection(
            baseOffset: 0,
            extentOffset: controller.text.length,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: widget.onBack ?? () => Navigator.pop(context),
                    ),
                  ),
                  Center(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_buildBannerMessage(context) != null) ...[
                StatusBanner(
                  isSuccess: _buildBannerIsSuccess(context)!,
                  message: _buildBannerMessage(context)!,
                ),
                const SizedBox(height: 16),
              ],
              const SizedBox(height: 20),
              Text(
                widget.heading,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                widget.codeLabel,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  widget.controllers.length,
                  (i) => _buildCodeBox(i),
                ),
              ),
              const SizedBox(height: 40),
              CustomButton(
                text: widget.verifyButtonText,
                onPressed: _onVerifyPressed,
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _onResendPressed,
                child: Text(
                  _cooldownRemaining > 0
                      ? '${widget.resendText} (${_formatCooldown(_cooldownRemaining)})'
                      : widget.resendText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: _cooldownRemaining > 0
                        ? Colors.grey
                        : Colors.black,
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
