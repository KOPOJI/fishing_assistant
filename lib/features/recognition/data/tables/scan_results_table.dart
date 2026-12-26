import 'package:drift/drift.dart';
import 'package:fishing_assistant/features/fish_catalog/data/tables/fishes_table.dart';

class ScanResultsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get imagePath => text().nullable()();
  BoolColumn get isFishDetected => boolean()();

  IntColumn get selectedFishId =>
      integer().nullable().references(FishesTable, #id)();
  TextColumn get customUserLabel => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'scan_results';
}
