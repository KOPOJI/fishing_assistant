import 'package:fishing_assistant/core/error/failures.dart';
import '../entities/fish_summary.dart';
import '../repositories/catalog_repository.dart';

final class GetFishSummariesUseCase {
  const GetFishSummariesUseCase(this._repository);
  final CatalogRepository _repository;

  Future<Result<List<FishSummary>>> call() => _repository.getSummaries();
}
