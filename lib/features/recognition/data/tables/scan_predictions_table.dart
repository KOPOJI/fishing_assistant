import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/converters/drift_converters.dart';
import 'package:fishing_assistant/features/fish_catalog/data/tables/fishes_table.dart';

import 'scan_results_table.dart';

class ScanPredictionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get scanResultId => integer().references(
    ScanResultsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get fishId => integer().nullable().references(FishesTable, #id)();

  RealColumn get confidence => real()();
  BoolColumn get isBestMatch => boolean()();
  TextColumn get code => text()();
  TextColumn get scientificName => text()();
  TextColumn get labels => text().map(const StringMapConverter())();

  @override
  String get tableName => 'scan_predictions';
}
