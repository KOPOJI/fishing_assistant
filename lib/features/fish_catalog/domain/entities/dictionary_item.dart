/// Элемент расширяемого справочника из сидов (наживка, приманка, грунт).
final class DictionaryItem {
  const DictionaryItem({required this.code, required this.labels, this.icon});

  /// Ключ из dictionaries: 'bloodworm', 'feeder' и т.д.
  final String code;

  /// Локализованные названия: {'ru': 'Мотыль', 'en': 'Bloodworm'}.
  final Map<String, String> labels;

  /// Код иконки: 'svg:assets/icons/baits/worm.svg' или 'material:eco'.
  final String? icon;

  String label(String lang, {String? fallback}) =>
      labels[lang] ?? labels['en'] ?? labels['ru'] ?? fallback ?? code;
}
