import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/confusable_species_model.dart';
import '../models/region_presence_model.dart';

/// Конвертеры, знающие о моделях каталога. Лежат в фиче, а не в core:
/// core о видах рыб не осведомлён и осведомляться не должен.
class RegionPresenceListConverter
    extends TypeConverter<List<RegionPresenceModel>, String> {
  const RegionPresenceListConverter();

  @override
  List<RegionPresenceModel> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(RegionPresenceModel.fromJson)
          .toList();

  @override
  String toSql(List<RegionPresenceModel> value) =>
      jsonEncode([for (final v in value) v.toJson()]);
}

class ConfusableSpeciesListConverter
    extends TypeConverter<List<ConfusableSpeciesModel>, String> {
  const ConfusableSpeciesListConverter();

  @override
  List<ConfusableSpeciesModel> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(ConfusableSpeciesModel.fromJson)
          .toList();

  @override
  String toSql(List<ConfusableSpeciesModel> value) =>
      jsonEncode([for (final v in value) v.toJson()]);
}
