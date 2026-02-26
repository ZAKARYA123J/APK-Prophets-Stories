import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class ConnectionOption extends StatelessWidget {
  final String bottomText;
  final VoidCallback onSignUpTap;

  const ConnectionOption({
    Key? key,
    required this.bottomText,
    required this.onSignUpTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Divider(thickness: 1, color: AppColors.greyColor),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                AppLocalizations.of(context)!.orLabel,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Expanded(
              child: Divider(thickness: 1, color: AppColors.greyColor),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Image.asset('assets/images/google_image.png'),
              iconSize: 40,
              onPressed: () {
                // Action Google
              },
            ),
            // todo: add apple login later
            // const SizedBox(width: 20),
            // IconButton(
            //   icon: Image.asset('assets/images/apple_image.png'),
            //   iconSize: 40,
            //   onPressed: () {
            //     // Action Apple
            //   },
            // ),
          ],
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: onSignUpTap,
          child: Text(bottomText, style: const TextStyle(color: Colors.black)),
        ),
      ],
    );
  }
}
