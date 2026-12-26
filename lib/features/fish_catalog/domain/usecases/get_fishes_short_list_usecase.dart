import 'package:fishing_assistant/core/error/failures.dart';

import '../entities/fish_summary.dart';
import '../repositories/catalog_repository.dart';

class GetFishesShortListUseCase {
  final CatalogRepository repository;
  GetFishesShortListUseCase(this.repository);

  Future<Result<List<FishSummary>>> call() => repository.getSummaries();
}
