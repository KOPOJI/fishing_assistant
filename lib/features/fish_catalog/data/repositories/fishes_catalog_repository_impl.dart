import 'package:drift/drift.dart' show DriftWrappedException;
import 'package:drift/native.dart' show SqliteException;
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/services.dart' show PlatformException;

import '../../domain/entities/fish.dart';
import '../../domain/entities/fish_summary.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../seed/fish_catalog_seeder.dart';
import '../sources/local/fish_local_data_source.dart';

final class FishesCatalogRepositoryImpl implements CatalogRepository {
  const FishesCatalogRepositoryImpl(this._dataSource, this._seeder);

  final FishLocalDataSource _dataSource;
  final FishCatalogSeeder _seeder;

  @override
  Future<Result<void>> ensureSeeded() async {
    try {
      await _seeder.ensureSeeded();
      return const SuccessResult(null);
    } on FlutterError catch (e) {
      return FailureResult(CatalogFailure('Cannot read species seeds error: $e'));
    } on PlatformException catch (e) {
      // Ассет сидов не найден или повреждён — это не сбой БД.
      return FailureResult(CatalogFailure('Cannot read species seeds: $e'));
    } on FormatException catch (e) {
      return FailureResult(CatalogFailure('Malformed species seeds: $e'));
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot seed the catalog: $e'));
    }
  }

  @override
  Future<Result<List<FishSummary>>> getSummaries() =>
      _guard(() => _dataSource.getSummaries());

  @override
  Future<Result<Map<String, FishSummary>>> getSummariesByCodes(
    List<String> codes,
  ) => _guard(() => _dataSource.getSummariesByCodes(codes));

  @override
  Future<Result<Map<int, FishSummary>>> getSummariesByIds(List<int> ids) =>
      _guard(() => _dataSource.getSummariesByIds(ids));

  @override
  Future<Result<Fish>> getById(int id) =>
      _guardNotNull(() => _dataSource.getById(id), 'Fish #$id was not found');

  @override
  Future<Result<Fish>> getByCode(String code) => _guardNotNull(
    () => _dataSource.getByCode(code),
    'Fish "$code" was not found',
  );

  @override
  Future<Result<Fish>> save(Fish fish) => _guard(() => _dataSource.save(fish));

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return SuccessResult(await action());
    } on SqliteException catch (e) {
      return FailureResult(DatabaseFailure('SQLite: ${e.message}'));
    } on DriftWrappedException catch (e) {
      return FailureResult(DatabaseFailure('Drift: ${e.message}'));
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Catalog query failed: $e'));
    }
  }

  Future<Result<T>> _guardNotNull<T extends Object>(
    Future<T?> Function() action,
    String notFoundMessage,
  ) async {
    final result = await _guard(action);
    return switch (result) {
      FailureResult(:final failure) => FailureResult(failure),
      SuccessResult(:final value) when value == null => FailureResult(
        NotFoundFailure(notFoundMessage),
      ),
      SuccessResult(:final value) => SuccessResult(value as T),
    };
  }
}
