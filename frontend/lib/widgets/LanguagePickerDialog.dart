import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/providers/locale_provider.dart';
import 'package:provider/provider.dart';

/// Centered modal to pick app language (en / fr / ar).
/// Uses app colors: green for selected radio, orange for OK, grey for Cancel.
void showLanguagePickerDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final localeProvider = context.read<LocaleProvider>();
  final currentCode = localeProvider.locale?.languageCode ?? 'en';

  showDialog<void>(
    context: context,
    barrierColor: Colors.black54,
    builder: (ctx) => _LanguagePickerDialog(
      currentLanguageCode: currentCode,
      onConfirm: (locale) {
        localeProvider.setLocale(locale);
        Navigator.of(ctx).pop();
      },
      onCancel: () => Navigator.of(ctx).pop(),
      l10n: l10n,
    ),
  );
}

class _LanguagePickerDialog extends StatefulWidget {
  const _LanguagePickerDialog({
    required this.currentLanguageCode,
    required this.onConfirm,
    required this.onCancel,
    required this.l10n,
  });

  final String currentLanguageCode;
  final void Function(Locale) onConfirm;
  final VoidCallback onCancel;
  final AppLocalizations l10n;

  @override
  State<_LanguagePickerDialog> createState() => _LanguagePickerDialogState();
}

class _LanguagePickerDialogState extends State<_LanguagePickerDialog> {
  late String _selectedCode;

  @override
  void initState() {
    super.initState();
    _selectedCode = widget.currentLanguageCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;

    return Center(
      child: Material(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _RadioOption(
                  label: l10n.english,
                  value: 'en',
                  groupValue: _selectedCode,
                  onChanged: _onSelected,
                ),
                const SizedBox(height: 12),
                _RadioOption(
                  label: l10n.french,
                  value: 'fr',
                  groupValue: _selectedCode,
                  onChanged: _onSelected,
                ),
                const SizedBox(height: 12),
                _RadioOption(
                  label: l10n.arabic,
                  value: 'ar',
                  groupValue: _selectedCode,
                  onChanged: _onSelected,
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: widget.onCancel,
                      child: Text(
                        l10n.cancel,
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () =>
                          widget.onConfirm(Locale(_selectedCode)),
                      child: Text(
                        l10n.ok,
                        style: const TextStyle(
                          color: AppColors.yellowColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSelected(String code) {
    setState(() => _selectedCode = code);
  }
}

class _RadioOption extends StatelessWidget {
  const _RadioOption({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final String label;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Radio<String>(
                value: value,
                groupValue: groupValue,
                onChanged: (v) => onChanged(v ?? value),
                activeColor: AppColors.greenColor,
                fillColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return AppColors.greenColor;
                  }
                  return AppColors.greyColor;
                }),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
