import 'dart:convert';

import 'package:drift/drift.dart';

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class IntListConverter extends TypeConverter<List<int>, String> {
  const IntListConverter();

  @override
  List<int> fromSql(String fromDb) => (jsonDecode(fromDb) as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList();

  @override
  String toSql(List<int> value) => jsonEncode(value);
}

class StringMapConverter extends TypeConverter<Map<String, String>, String> {
  const StringMapConverter();

  @override
  Map<String, String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as Map<String, dynamic>).cast<String, String>();

  @override
  String toSql(Map<String, String> value) => jsonEncode(value);
}

/// {'en': ['Pike', 'Jackfish'], 'de': ['Hecht']}
class StringListMapConverter
    extends TypeConverter<Map<String, List<String>>, String> {
  const StringListMapConverter();

  @override
  Map<String, List<String>> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as Map<String, dynamic>).map(
            (k, v) => MapEntry(k, (v as List<dynamic>).cast<String>()),
      );

  @override
  String toSql(Map<String, List<String>> value) => jsonEncode(value);
}

/// Список произвольных JSON-объектов. Конкретная типизация — на стороне
/// фичи: core не должен знать о `RegionPresence`.
class JsonObjectListConverter
    extends TypeConverter<List<Map<String, dynamic>>, String> {
  const JsonObjectListConverter();

  @override
  List<Map<String, dynamic>> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).cast<Map<String, dynamic>>();

  @override
  String toSql(List<Map<String, dynamic>> value) => jsonEncode(value);
}