import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/services.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'manifest_dto.dart';

final class ManifestLocalDataSource {
  static const String defaultPath = 'assets/models/manifest.json';

  ManifestDto? _cachedDto;

  Future<Result<ManifestDto>> getManifestDto([
    String path = defaultPath,
  ]) async {
    if (_cachedDto != null) {
      return SuccessResult(_cachedDto!);
    }

    try {
      final raw = await rootBundle.loadString(path);
      final dto = ManifestDtoMapper.fromJson(raw);
      _cachedDto = dto;
      return SuccessResult(dto);
    } on MapperException catch (e) {
      return FailureResult(ModelFailure('Manifest struct error: $e'));
    } catch (e) {
      return FailureResult(
        ModelFailure('Cannot read manifest with path=$path: $e'),
      );
    }
  }
}
