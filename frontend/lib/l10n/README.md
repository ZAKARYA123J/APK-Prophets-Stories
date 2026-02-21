# App localizations (l10n)

- **Source:** `app_*.arb` files (edit these to add or change strings).
- **Generated:** Run `flutter gen-l10n` to regenerate `app_localizations_*.dart` from the ARB files.
- **Trimmed:** `app_localizations.dart` has long generator comments removed for readability. Re-run `flutter gen-l10n` then trim again if you add new ARB keys.
- **App-wide:** The selected language is applied to the whole app via `MaterialApp.locale`. For a screen to show translated text, use `AppLocalizations.of(context)!.keyName` and add the key to the ARB files.
