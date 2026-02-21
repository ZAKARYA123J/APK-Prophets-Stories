/// Duaa model with translations for en, fr, and ar.
/// Use [getTitle] and [getTexte] with the current locale to display.
class DuaaModel {
  final String categoryKey;
  final Map<String, String> title;
  final Map<String, String> texte;

  DuaaModel({
    required this.categoryKey,
    required this.title,
    required this.texte,
  });

  String getTitle(String locale) =>
      title[locale] ?? title['en'] ?? title.values.first;

  String getTexte(String locale) =>
      texte[locale] ?? texte['en'] ?? texte.values.first;
}
