import '../../domain/entities/dictionary_item.dart';

/// Кэш динамических справочников из БД (наживки, приманки, методы, грунт).
final class FishDictionaries {
  const FishDictionaries(this._data);

  const FishDictionaries.empty() : _data = const {};

  final Map<String, Map<String, DictionaryItem>> _data;

  List<DictionaryItem> resolveList(String category, List<String> codes) {
    final bucket = _data[category];
    if (codes.isEmpty) return const [];
    return [
      for (final code in codes)
        bucket?[code] ?? DictionaryItem(code: code, labels: {'ru': code}),
    ];
  }
}
