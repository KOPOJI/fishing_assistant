import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/converters/drift_converters.dart';

class FishDictionariesTable extends Table {
  /// Категория словаря: 'baits', 'lures', 'methods', 'prey_items', 'bottom_type'
  TextColumn get category => text()();

  /// Ключ элемента: 'bloodworm', 'feeder'
  TextColumn get code => text()();

  /// Переводы: {'ru': 'Мотыль', 'en': 'Bloodworm'}
  TextColumn get labels => text().map(const StringMapConverter())();

  /// Код иконки: 'svg:assets/icons/baits/worm.svg' или 'material:eco'
  TextColumn get icon => text().nullable()();

  @override
  Set<Column> get primaryKey => {category, code};

  @override
  String get tableName => 'fish_dictionaries';
}
