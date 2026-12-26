import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/catalog_repository.dart';

import '../entities/fish.dart';

final class GetFishByCodeUseCase {
  final CatalogRepository _catalogRepository;

  GetFishByCodeUseCase({required this._catalogRepository});
  Future<Result<Fish>> call(String fishCode) =>
      _catalogRepository.getByCode(fishCode);
}
