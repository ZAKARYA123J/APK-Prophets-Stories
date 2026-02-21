import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/profile/UpdateProfilePage.dart';

class ProfileHeader extends StatelessWidget {
  final String userName;
  final String? imageUrl;

  const ProfileHeader({
    super.key,
    required this.userName,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Center( 
      child: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // centre verticalement
          crossAxisAlignment: CrossAxisAlignment.center, // centre horizontalement
          children: [
            CircleAvatar(
              radius: 45,
              backgroundColor: AppColors.greyColor,
              backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
              child: imageUrl == null
                  ? const Icon(Icons.person, color: Colors.white, size: 40)
                  : null,
            ),
            const SizedBox(height: 12),
            Text(
              userName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UpdateProfilePage()),
                );
              },
              child: Text(
                AppLocalizations.of(context)!.editProfile,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.greenColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
