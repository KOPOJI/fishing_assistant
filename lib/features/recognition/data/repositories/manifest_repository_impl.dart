import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/core/manifest/manifest_local_data_source.dart';
import 'package:fishing_assistant/core/manifest/manifest_dto.dart';

import '../../domain/entities/manifest.dart';

import '../../domain/repositories/manifest_repository.dart';

final class ManifestRepositoryImpl implements ManifestRepository {
  final ManifestLocalDataSource _dataSource;

  const ManifestRepositoryImpl(this._dataSource);

  @override
  Future<Result<Manifest>> load({
    String path = ManifestLocalDataSource.defaultPath,
  }) async {
    final dtoResult = await _dataSource.getManifestDto(path);

    return switch (dtoResult) {
      FailureResult(:final failure) => FailureResult(failure),
      SuccessResult(:final value) => _mapToEntity(value),
    };
  }

  Result<Manifest> _mapToEntity(ManifestDto dto) {
    try {
      return SuccessResult(dto.toEntity());
    } on FormatException catch (e) {
      return FailureResult(
        ModelFailure('Incorrect manifest values: ${e.message}'),
      );
    }
  }
}
