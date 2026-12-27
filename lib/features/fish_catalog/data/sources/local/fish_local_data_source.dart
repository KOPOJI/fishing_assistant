import '../../../domain/entities/fish.dart';
import '../../../domain/entities/fish_summary.dart';

abstract interface class FishLocalDataSource {
  Future<List<FishSummary>> getSummaries();
  Future<Map<String, FishSummary>> getSummariesByCodes(List<String> codes);
  Future<Map<int, FishSummary>> getSummariesByIds(List<int> ids);
  Future<Fish?> getByCode(String code);
  Future<Fish?> getById(int id);
  Future<Fish> save(Fish fish);
}
