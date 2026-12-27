import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:fishing_assistant/core/database/converters/coded_enum_converter.dart';
import 'package:fishing_assistant/core/database/converters/drift_converters.dart';
import 'package:fishing_assistant/features/fish_catalog/data/converters/fish_converters.dart';
import 'package:fishing_assistant/features/fish_catalog/data/models/confusable_species_model.dart';
import 'package:fishing_assistant/features/fish_catalog/data/models/region_presence_model.dart';
import 'package:fishing_assistant/features/fish_catalog/data/tables/fish_dictionaries_table.dart';
import 'package:fishing_assistant/features/fish_catalog/data/tables/fishes_table.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/fish_enums.dart';
import 'package:fishing_assistant/features/recognition/data/tables/scan_predictions_table.dart';
import 'package:fishing_assistant/features/recognition/data/tables/scan_results_table.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

const _emptyList = Constant('[]');
const _emptyMap = Constant('{}');

@DriftDatabase(
  tables: [
    FishesTable,
    FishDictionariesTable,
    ScanResultsTable,
    ScanPredictionsTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// v2 — расширенный профиль вида: привычки, ареал, правила вылова, медиа-галереи, календарь клёва.
  @override
  int get schemaVersion => 2;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'fishing_assistant_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Справочник видов — read-only данные из ассетов. Двадцать
        // ALTER TABLE ради них бессмысленны: таблица пересоздаётся,
        // а наполнение выполнит FishCatalogSeeder при старте.
        //
        // Сканы пользователя ссылаются на fish_species по id, поэтому
        // на время пересоздания внешние ключи отключаются, а висячие
        // ссылки обнуляются: id после перезаливки другие.
        await customStatement('PRAGMA foreign_keys = OFF');
        await m.deleteTable(fishesTable.actualTableName);
        await m.createTable(fishesTable);
        await customStatement(
          'UPDATE scan_results SET selected_fish_id = NULL',
        );
        await customStatement('UPDATE scan_predictions SET fish_id = NULL');
        await customStatement('PRAGMA foreign_keys = ON');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
