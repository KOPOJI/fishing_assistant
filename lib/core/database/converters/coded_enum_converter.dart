
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/coded_enum.dart';

/// Хранит перечисление строковым кодом, а не именем Dart и не индексом.
///
/// Имя (`ambushPredator`) нельзя: в сидах и манифесте код выглядит как
/// `ambush_predator`. Индекс нельзя тем более — перестановка значений
/// в enum молча переинтерпретирует всю БД.
class CodedEnumConverter<T extends CodedEnum> extends TypeConverter<T, String> {
  const CodedEnumConverter(this._values, this._fallback);

  final List<T> _values;

  /// Неизвестный код (сид новее приложения) не должен ронять выборку.
  final T _fallback;

  @override
  T fromSql(String fromDb) => decodeCodedEnum(_values, fromDb) ?? _fallback;

  @override
  String toSql(T value) => value.code;
}

class NullableCodedEnumConverter<T extends CodedEnum>
    extends TypeConverter<T?, String?> {
  const NullableCodedEnumConverter(this._values);

  final List<T> _values;

  @override
  T? fromSql(String? fromDb) => decodeCodedEnum(_values, fromDb);

  @override
  String? toSql(T? value) => value?.code;
}

/// JSON-массив кодов. Неизвестные элементы отбрасываются молча:
/// потерять один тег лучше, чем экран целиком.
class CodedEnumListConverter<T extends CodedEnum>
    extends TypeConverter<List<T>, String> {
  const CodedEnumListConverter(this._values);

  final List<T> _values;

  @override
  List<T> fromSql(String fromDb) => [
    for (final raw in (jsonDecode(fromDb) as List<dynamic>).cast<String>())
      ?decodeCodedEnum(_values, raw),
  ];

  @override
  String toSql(List<T> value) => jsonEncode([for (final v in value) v.code]);
}

T? decodeCodedEnum<T extends CodedEnum>(List<T> values, String? code) {
  if (code == null) return null;
  for (final value in values) {
    if (value.code == code) return value;
  }
  return null;
}