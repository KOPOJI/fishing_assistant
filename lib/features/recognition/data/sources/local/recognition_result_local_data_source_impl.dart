import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/app_database.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/scan_result.dart';

import '../../../domain/entities/fish_prediction.dart';
import '../../../domain/entities/recognition_result.dart';
import 'recognition_result_local_data_source.dart';

final class RecognitionResultLocalDataSourceImpl
    implements RecognitionResultLocalDataSource {
  final AppDatabase _db;

  RecognitionResultLocalDataSourceImpl(this._db);

  // Реактивный поток для Cubit (автообновление при любом INSERT / UPDATE / DELETE)
  @override
  Stream<List<RecognitionResult>> watchRecentList([int limit = 10]) {
    final recentIdsSubquery = _db.selectOnly(_db.scanResultsTable)
      ..addColumns([_db.scanResultsTable.id])
      ..orderBy([
        OrderingTerm.desc(_db.scanResultsTable.createdAt),
        OrderingTerm.desc(_db.scanResultsTable.id),
      ])
      ..limit(limit);

    final query = _baseJoinQuery()
      ..where(_db.scanResultsTable.id.isInQuery(recentIdsSubquery));

    return query.watch().map(_groupRowsToEntities);
  }

  @override
  Future<List<RecognitionResult>> getRecentList([int limit = 10]) {
    return watchRecentList(limit).first;
  }

  @override
  Future<List<RecognitionResult>> getAll() async {
    final rows = await _baseJoinQuery().get();
    return _groupRowsToEntities(rows);
  }

  @override
  Future<RecognitionResult?> getById(int id) async {
    final query = _baseJoinQuery()..where(_db.scanResultsTable.id.equals(id));
    final rows = await query.get();
    return _groupRowsToEntities(rows).firstOrNull;
  }

  // Базовый запрос со всеми JOIN (скан + предсказания + выбранная рыба из каталога)
  JoinedSelectStatement<HasResultSet, dynamic> _baseJoinQuery() {
    return _db.select(_db.scanResultsTable).join([
      leftOuterJoin(
        _db.scanPredictionsTable,
        _db.scanPredictionsTable.scanResultId.equalsExp(
          _db.scanResultsTable.id,
        ),
      ),
      leftOuterJoin(
        _db.fishesTable,
        _db.fishesTable.id.equalsExp(_db.scanResultsTable.selectedFishId),
      ),
    ])..orderBy([
      OrderingTerm.desc(_db.scanResultsTable.createdAt),
      OrderingTerm.desc(_db.scanResultsTable.id),
      OrderingTerm.desc(_db.scanPredictionsTable.confidence),
    ]);
  }

  List<RecognitionResult> _groupRowsToEntities(List<TypedResult> rows) {
    final grouped =
        <
          int,
          ({
            ScanResultsTableData scan,
            FishesTableData? selectedFish,
            List<ScanPredictionsTableData> predictions,
          })
        >{};

    for (final row in rows) {
      final scan = row.readTable(_db.scanResultsTable);
      final fish = row.readTableOrNull(_db.fishesTable);
      final prediction = row.readTableOrNull(_db.scanPredictionsTable);

      final entry = grouped.putIfAbsent(
        scan.id,
        () => (scan: scan, selectedFish: fish, predictions: []),
      );

      if (prediction != null &&
          !entry.predictions.any((p) => p.id == prediction.id)) {
        entry.predictions.add(prediction);
      }
    }

    return grouped.values
        .where((entry) => entry.predictions.any((p) => p.isBestMatch))
        .map((entry) {
          final bestRow = entry.predictions.firstWhere((p) => p.isBestMatch);

          // 1. Формируем bestMatch (с учётом ручного выбора пользователя)
          var bestMatch = _mapPrediction(bestRow, entry.scan);
          if (entry.selectedFish != null) {
            bestMatch = FishPrediction(
              confidence: bestMatch.confidence,
              candidate: bestMatch.candidate.copyWith(
                fishId: entry.selectedFish!.id,
                code: entry.selectedFish!.code,
                scientificName: entry.selectedFish!.scientificName,
                labels: entry.selectedFish!.labels,
                customUserLabel: null,
              ),
            );
          } else if (entry.scan.customUserLabel != null) {
            bestMatch = FishPrediction(
              confidence: bestMatch.confidence,
              candidate: bestMatch.candidate.copyWith(
                fishId: null,
                customUserLabel: entry.scan.customUserLabel,
              ),
            );
          }

          // 2. В альтернативы кладём ВСЕ предсказания ML, кроме того, которое сейчас выбрано в bestMatch
          final altRows = entry.predictions.where((p) {
            if (entry.selectedFish != null) {
              // Если выбрана рыба из каталога — исключаем её из альтернатив,
              // а исходный топ-1 от нейросети (если это другая рыба) сам попадёт в список!
              return p.fishId != entry.selectedFish!.id;
            }
            if (entry.scan.customUserLabel != null) {
              // Если пользователь ввёл свой текст — оставляем ВСЕ предсказания нейросети в списке
              return true;
            }
            // По умолчанию (пользователь ничего не менял) — исключаем топ-1
            return !p.isBestMatch;
          });

          return RecognitionResult(
            id: entry.scan.id,
            isFishDetected: entry.scan.isFishDetected,
            imagePath: entry.scan.imagePath,
            bestMatch: bestMatch,
            alternatives: altRows
                .map((p) => _mapPrediction(p, entry.scan))
                .toList(),
          );
        })
        .toList();
  }

  @override
  Future<RecognitionResult> save(RecognitionResult result) {
    return _db.transaction(() async {
      final scanCompanion = ScanResultsTableCompanion(
        id: result.id != null ? Value(result.id!) : const Value.absent(),
        imagePath: Value(result.imagePath),
        isFishDetected: Value(result.isFishDetected),
        createdAt: Value(result.bestMatch.candidate.createdAt),
        selectedFishId: Value(result.bestMatch.candidate.fishId),
        customUserLabel: Value(result.bestMatch.candidate.customUserLabel),
      );

      final savedScan = await _db
          .into(_db.scanResultsTable)
          .insertReturning(scanCompanion, mode: InsertMode.insertOrReplace);

      // На случай пересохранения: чистим старые предсказания этого скана
      await (_db.delete(
        _db.scanPredictionsTable,
      )..where((t) => t.scanResultId.equals(savedScan.id))).go();

      final allPredictions = [
        (pred: result.bestMatch, isBest: true),
        ...result.alternatives.map((alt) => (pred: alt, isBest: false)),
      ];

      await _db.batch((batch) {
        batch.insertAll(
          _db.scanPredictionsTable,
          allPredictions.map((item) {
            final c = item.pred.candidate;
            return ScanPredictionsTableCompanion.insert(
              scanResultId: savedScan.id,
              fishId: Value(c.fishId),
              confidence: item.pred.confidence,
              isBestMatch: item.isBest,
              code: c.code,
              scientificName: c.scientificName,
              labels: c.labels,
            );
          }).toList(),
        );
      });

      return (await getById(savedScan.id))!;
    });
  }

  @override
  Future<void> updateUserChoice({
    required int recognitionResultId,
    int? selectedFishId,
    String? customUserLabel,
  }) async {
    final hasUserChoice =
        selectedFishId != null || (customUserLabel?.trim().isNotEmpty ?? false);

    await (_db.update(
      _db.scanResultsTable,
    )..where((t) => t.id.equals(recognitionResultId))).write(
      ScanResultsTableCompanion(
        selectedFishId: Value(selectedFishId),
        customUserLabel: Value(customUserLabel),
        isFishDetected: hasUserChoice
            ? const Value(true)
            : const Value.absent(),
      ),
    );
  }

  @override
  Future<String?> deleteById(int id) async {
    return _db.transaction(() async {
      final scan = await (_db.select(
        _db.scanResultsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();

      if (scan == null) return null;

      await (_db.delete(
        _db.scanPredictionsTable,
      )..where((t) => t.scanResultId.equals(id))).go();
      await (_db.delete(
        _db.scanResultsTable,
      )..where((t) => t.id.equals(id))).go();

      return scan.imagePath;
    });
  }

  FishPrediction _mapPrediction(
    ScanPredictionsTableData pred,
    ScanResultsTableData scan,
  ) {
    return FishPrediction(
      confidence: pred.confidence,
      candidate: ScanResult(
        id: pred.id,
        code: pred.code,
        scientificName: pred.scientificName,
        labels: pred.labels,
        createdAt: scan.createdAt,
        imagePath: scan.imagePath ?? '',
        fishId: pred.fishId,
        customUserLabel: null,
      ),
    );
  }
}
