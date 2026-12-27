import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/app_database.dart';

import '../mappers/species_seed_mapper.dart';
import '../sources/local/fish_seed_local_data_source.dart';

/// Наполнение справочника из ассетов.
///
/// Вынесено из [AppDatabase] намеренно: база не должна знать про
/// `rootBundle`, формат сидов и сущности фичи — иначе её нельзя поднять
/// в тесте без Flutter-биндингов.
final class FishCatalogSeeder {
  const FishCatalogSeeder(this._db, this._source);

  final AppDatabase _db;
  final FishSeedLocalDataSource _source;

  Future<void> ensureSeeded() async {
    if (await _count() > 0) return;
    await reseed();
  }

  /// Полная перезаливка. Нужна при обновлении ассета с сидами.
  Future<void> reseed() async {
    final bundle = await _source.loadSeedBundle();

    // словари
    final dictCompanions = <FishDictionariesTableCompanion>[];
    for (final categoryEntry in bundle.dictionaries.entries) {
      final category = categoryEntry.key;
      for (final item in categoryEntry.value.values) {
        dictCompanions.add(
          FishDictionariesTableCompanion.insert(
            category: category,
            code: item.code,
            labels: item.labels,
            icon: Value(item.icon),
          ),
        );
      }
    }

    // виды рыб
    final mapper = SpeciesSeedMapper(bundle.profiles);
    final fishCompanions = [
      for (final p in bundle.profiles) mapper.toCompanion(p),
    ];

    await _db.transaction(() async {
      await _db.delete(_db.fishDictionariesTable).go();
      await _db.delete(_db.fishesTable).go();

      await _db.batch((batch) {
        batch.insertAll(_db.fishDictionariesTable, dictCompanions);
        batch.insertAll(_db.fishesTable, fishCompanions);
      });
    });
  }

  Future<int> _count() {
    final expression = _db.fishesTable.id.count();
    final query = _db.selectOnly(_db.fishesTable)..addColumns([expression]);
    return query.map((row) => row.read(expression) ?? 0).getSingle();
  }
}
