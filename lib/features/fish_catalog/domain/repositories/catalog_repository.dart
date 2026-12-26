import 'package:fishing_assistant/core/error/failures.dart';

import '../entities/fish.dart';
import '../entities/fish_summary.dart';

abstract interface class CatalogRepository {
  /// Наполняет справочник из ассетов, если он пуст. Идемпотентно.
  Future<Result<void>> ensureSeeded();

  Future<Result<List<FishSummary>>> getSummaries();
  Future<Result<Map<String, FishSummary>>> getSummariesByCodes(
      List<String> codes,
      );
  Future<Result<Map<int, FishSummary>>> getSummariesByIds(List<int> ids);

  Future<Result<Fish>> getByCode(String code);
  Future<Result<Fish>> getById(int id);

  Future<Result<Fish>> save(Fish fish);
}