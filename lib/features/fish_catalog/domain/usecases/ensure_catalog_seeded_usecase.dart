import 'package:fishing_assistant/core/error/failures.dart';
import '../repositories/catalog_repository.dart';

final class EnsureCatalogSeededUseCase {
  const EnsureCatalogSeededUseCase(this._repository);
  final CatalogRepository _repository;

  Future<Result<void>> call() => _repository.ensureSeeded();
}
