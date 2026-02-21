import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/providers/locale_provider.dart';
import 'package:histoires_prophetes/screens/notification/NotificationPage.dart';
import 'package:histoires_prophetes/screens/settings/BackgroundLayersPage.dart';
import 'package:histoires_prophetes/screens/settings/ChangePasswordPage.dart';
import 'package:histoires_prophetes/screens/settings/CloudSyncPage.dart';
import 'package:histoires_prophetes/screens/settings/ContactUsPage.dart';
import 'package:histoires_prophetes/screens/settings/FAQPage.dart';
import 'package:histoires_prophetes/screens/settings/ImmersiveAudioPage.dart';
import 'package:histoires_prophetes/screens/settings/PrivacyPolicyPage.dart';
import 'package:histoires_prophetes/screens/settings/TermsOfServicePage.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/LanguagePickerDialog.dart';
import 'package:histoires_prophetes/widgets/ToggleCard.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.settings,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                ToggleCard(
                  icon: Icons.child_care,
                  title: l10n.settingsKidsMode,
                  description: l10n.settingsKidsModeDesc,
                  value: false,
                  onChanged: (val) {
                  },
                ),

                const SizedBox(height: 12),
                _buildPremiumItem(
                  icon: Icons.headphones,
                  title: l10n.immersiveAudio,
                  description: l10n.immersiveAudioDesc,
                  onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) => const ImmersiveAudioPage()), ); },
                ),
                const SizedBox(height: 12),
                _buildPremiumItem(
                  icon: Icons.cloud_sync,
                  title: l10n.cloudSync,
                  description: l10n.cloudSyncDesc,
                  onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) => const CloudSyncPage()), ); },
                ),
                const SizedBox(height: 12),
                _buildPremiumItem(
                  icon: Icons.image,
                  title: l10n.backgroundLayers,
                  description: l10n.backgroundLayersDesc,
                  onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) => const BackgroundLayersPage()), ); },
                ),

                const SizedBox(height: 24),

                ListTile(
                  leading: const Icon(Icons.map, color: Colors.black),
                  title: Text(l10n.country,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  subtitle: Text(l10n.morocco,
                      style: const TextStyle(fontSize: 13, color: Colors.grey)),
                  trailing: const Icon(Icons.arrow_forward_ios,
                      size: 16, color: Colors.grey),
                  onTap: () {},
                ),

                ListTile(
                  leading: const Icon(Icons.lock, color: Colors.black),
                  title: Text(l10n.changePassword,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  subtitle: Text(l10n.passwordMask,
                      style: const TextStyle(fontSize: 13, color: Colors.grey)),
                  trailing: const Icon(Icons.arrow_forward_ios,
                      size: 16, color: Colors.grey),
                onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) => const ChangePasswordPage()), ); },
                ),

                const SizedBox(height: 16),
                Text(
                    l10n.appPreference,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold ),
                  ),
                  const SizedBox(height: 4),

              ListTile(
                leading: const Icon(Icons.language, color: Colors.black),
                title: Text(l10n.language,
                    style: const TextStyle(fontSize: 16)),
                subtitle: Text(localeProvider.currentLanguageDisplayName,
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () => showLanguagePickerDialog(context),
              ),
              const Divider(height: 1, color: Colors.grey),

              ListTile(
                leading: const Icon(Icons.text_fields, color: Colors.black),
                title: Text(l10n.fontSize,
                    style: const TextStyle(fontSize: 16)),
                subtitle: Text(l10n.medium,
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {},
              ),
              const Divider(height: 1, color: Colors.grey),

              ListTile(
                leading: const Icon(Icons.wb_sunny, color: Colors.black),
                title: Text(l10n.themeMode,
                    style: const TextStyle(fontSize: 16)),
                subtitle: Text(l10n.light,
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
                trailing: Switch(
                  value: true,
                  onChanged: (val) {},
                  activeColor: AppColors.greenColor,
                ),
              ),
              const Divider(height: 1, color: Colors.grey),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NotificationPage()),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.notifications, size: 28, color: Colors.black),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.notifications,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(l10n.notificationsDesc,
                                style: const TextStyle(fontSize: 13, color: Colors.grey)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const SizedBox(height: 24),
              Text(
                l10n.helpSupport,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),

              ListTile(
                leading: const Icon(Icons.help_outline, color: Colors.black),
                title: Text(l10n.faq,
                    style: const TextStyle(fontSize: 16)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) => const FAQPage()), ); },
              ),

              ListTile(
                leading: const Icon(Icons.contact_support, color: Colors.black),
                title: Text(l10n.contactSupport,
                    style: const TextStyle(fontSize: 16)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {Navigator.push( context, MaterialPageRoute(builder: (context) => const ContactUsPage()), );},
              ),

              const SizedBox(height: 24),

              Text(
                l10n.termsOfUse,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),

              ListTile(
                leading: const Icon(Icons.article_outlined, color: Colors.black),
                title: Text(l10n.termsOfService,
                    style: const TextStyle(fontSize: 16)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {Navigator.push( context, MaterialPageRoute(builder: (context) => const TermsOfServicePage()), );},
              ),

              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined, color: Colors.black),
                title: Text(l10n.privacyPolicy,
                    style: const TextStyle(fontSize: 16)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {Navigator.push( context, MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()), );},
              ),

              const SizedBox(height: 24),

              Text(
                l10n.appInfo,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),

              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.black),
                title: Text(l10n.version,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                subtitle: Text(l10n.versionNumber,
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
              ),




              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(child: _buildTextBlock(title, description)),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildPremiumItem({
  required IconData icon,
  required String title,
  required String description,
  required VoidCallback onTap, 
}) {
  return InkWell(
    onTap: onTap, // action au clic
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Icon(icon, size: 28, color: Colors.black),
          const SizedBox(width: 16),
          Expanded(child: _buildTextBlock(title, description)),
          const Icon(Icons.workspace_premium, color: AppColors.yellowColor),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    ),
  );
}


  Widget _buildTextBlock(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 4),
        Text(description,
            style: const TextStyle(fontSize: 13, color: Colors.black)),
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    );
  }

}
