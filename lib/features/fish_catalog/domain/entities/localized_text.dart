/// Текст, приходящий из сидов в виде {'ru': '...', 'en': '...'}.
final class LocalizedText {
  const LocalizedText(this.values);

  const LocalizedText.empty() : values = const {};

  final Map<String, String> values;

  bool get isEmpty => values.isEmpty;
  bool get isNotEmpty => values.isNotEmpty;

  String resolve(String lang, {String fallback = ''}) =>
      values[lang] ?? values['en'] ?? values['ru'] ?? fallback;

  String? resolveOrNull(String lang) =>
      values[lang] ?? values['en'] ?? values['ru'];
}

/// Список строк из сидов: {'ru': ['...'], 'en': ['...']}.
final class LocalizedList {
  const LocalizedList(this.values);

  const LocalizedList.empty() : values = const {};

  final Map<String, List<String>> values;

  bool get isEmpty => values.isEmpty;
  bool get isNotEmpty => values.isNotEmpty;

  List<String> resolve(String lang) =>
      values[lang] ?? values['en'] ?? values['ru'] ?? const [];
}
