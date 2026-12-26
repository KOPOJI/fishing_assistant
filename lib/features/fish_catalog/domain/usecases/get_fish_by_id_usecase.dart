import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/catalog_repository.dart';

import '../entities/fish.dart';

final class GetFishByIdUseCase {
  final CatalogRepository _catalogRepository;

  GetFishByIdUseCase({required this._catalogRepository});
  Future<Result<Fish>> call(int fishId) => _catalogRepository.getById(fishId);
}
