import '../repositories/ml_repository.dart';

import 'package:fishing_assistant/core/error/failures.dart';
import '../entities/manifest.dart';
import '../../../fish_catalog/domain/repositories/catalog_repository.dart';
import '../repositories/manifest_repository.dart';

final class InitializeMlUseCase {
  final ManifestRepository _manifestRepository;
  final CatalogRepository _catalogRepository;
  final MlRepository _mlRepository;

  const InitializeMlUseCase({
    required this._manifestRepository,
    required this._catalogRepository,
    required this._mlRepository,
  });

  Future<Result<Manifest>> call() async {
    // Загружаем манифест (путь по умолчанию спрятан в репозитории)
    final manifestResult = await _manifestRepository.load();
    if (manifestResult case FailureResult(:final failure)) {
      print(failure.message);
      return FailureResult(failure);
    }
    final manifest = (manifestResult as SuccessResult<Manifest>).value;

    // Проверяем, что для всех classNames модели есть переводы в каталоге
    final catalogResult = await _catalogRepository.getSummariesByCodes(
      manifest.classNames,
    );
    switch (catalogResult) {
      case FailureResult(:final failure):
        return FailureResult(failure);
      case SuccessResult(:final value):
        final missing = manifest.classNames.where(
          (name) => !value.containsKey(name) && name != 'not_fish',
        );
        if (missing.isNotEmpty) {
          return FailureResult(
            CatalogFailure(
              'Cannot load the model translations: ${missing.join(', ')}',
            ),
          );
        }
    }

    // 3. Инициализируем TFLite модель по параметрам из манифеста
    final mlInitResult = await _mlRepository.initialize(manifest);
    if (mlInitResult case FailureResult(:final failure)) {
      return FailureResult(failure);
    }

    return SuccessResult(manifest);
  }
}
