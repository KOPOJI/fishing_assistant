import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/app_database.dart';

import '../../../domain/entities/dictionary_item.dart';
import '../../../domain/entities/fish.dart';
import '../../../domain/entities/fish_summary.dart';
import '../../dto/fish_dictionaries.dart';
import '../../mappers/fish_mapper.dart';
import 'fish_local_data_source.dart';

final class FishLocalDataSourceImpl implements FishLocalDataSource {
  const FishLocalDataSourceImpl(this._db);

  final AppDatabase _db;

  $FishesTableTable get _table => _db.fishesTable;

  @override
  Future<Fish?> getById(int id) async {
    final row = await (_db.select(
      _table,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;

    final dicts = await _loadDictionaries();
    return FishMapper.toDomain(row, dicts: dicts);
  }

  @override
  Future<Fish?> getByCode(String code) async {
    final row = await (_db.select(
      _table,
    )..where((t) => t.code.equals(code))).getSingleOrNull();
    if (row == null) return null;

    final dicts = await _loadDictionaries();
    return FishMapper.toDomain(row, dicts: dicts);
  }

  @override
  Future<List<FishSummary>> getSummaries() async {
    // Сортировка в SQL, а не в кубите: популярность — свойство данных,
    // и порядок должен быть одинаковым во всех экранах.
    final query = _summaryQuery()
      ..orderBy([
        OrderingTerm.desc(_table.popularity),
        OrderingTerm.asc(_table.code),
      ]);
    return [for (final row in await query.get()) _read(row)];
  }

  @override
  Future<Map<String, FishSummary>> getSummariesByCodes(
    List<String> codes,
  ) async {
    if (codes.isEmpty) return const {};
    final query = _summaryQuery()..where(_table.code.isIn(codes));
    return {
      for (final row in await query.get())
        if (_read(row) case final fish) fish.code: fish,
    };
  }

  @override
  Future<Map<int, FishSummary>> getSummariesByIds(List<int> ids) async {
    if (ids.isEmpty) return const {};
    final query = _summaryQuery()..where(_table.id.isIn(ids));
    return {
      for (final row in await query.get())
        if (_read(row) case final fish) fish.id: fish,
    };
  }

  @override
  Future<Fish> save(Fish fish) async {
    final row = await _db
        .into(_table)
        .insertReturning(
          FishMapper.toCompanion(fish),
          mode: InsertMode.insertOrReplace,
        );
    final dicts = await _loadDictionaries();
    return FishMapper.toDomain(row, dicts: dicts);
  }

  Future<FishDictionaries> _loadDictionaries() async {
    final rows = await _db.select(_db.fishDictionariesTable).get();
    final grouped = <String, Map<String, DictionaryItem>>{};

    for (final r in rows) {
      (grouped[r.category] ??= {})[r.code] = DictionaryItem(
        code: r.code,
        labels: r.labels,
        icon: r.icon,
      );
    }
    return FishDictionaries(grouped);
  }

  JoinedSelectStatement<HasResultSet, dynamic> _summaryQuery() =>
      _db.selectOnly(_table)..addColumns(FishMapper.summaryColumns(_table));

  FishSummary _read(TypedResult row) => FishMapper.summaryFromRow(row, _table);
}
