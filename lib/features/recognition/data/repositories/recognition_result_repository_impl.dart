import 'package:drift/native.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/image_storage_repository.dart';
import '../../domain/entities/recognition_result.dart';
import '../../domain/repositories/recognition_result_repository.dart';
import '../sources/local/recognition_result_local_data_source.dart';

final class RecognitionResultRepositoryImpl
    implements RecognitionResultRepository {
  final RecognitionResultLocalDataSource _dataSource;
  final ImageStorageRepository _imageStorageRepository;

  RecognitionResultRepositoryImpl(
    this._dataSource,
    this._imageStorageRepository,
  );

  @override
  Stream<Result<List<RecognitionResult>>> watchRecentList([
    int limit = 10,
  ]) async* {
    try {
      yield* _dataSource
          .watchRecentList(limit)
          .map<Result<List<RecognitionResult>>>(
            (scans) => SuccessResult(scans),
          );
    } catch (e) {
      yield FailureResult(DatabaseFailure('Cannot watch recent scans: $e'));
    }
  }

  @override
  Future<Result<void>> updateUserChoice({
    required int recognitionResultId,
    int? selectedFishId,
    String? customUserLabel,
  }) async {
    try {
      await _dataSource.updateUserChoice(
        recognitionResultId: recognitionResultId,
        selectedFishId: selectedFishId,
        customUserLabel: customUserLabel,
      );
      return const SuccessResult(null);
    } on SqliteException catch (e) {
      return FailureResult(
        DatabaseFailure('Ошибка SQLite при обновлении: ${e.message}'),
      );
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot update scan choice: $e'));
    }
  }

  @override
  Future<Result<List<RecognitionResult>>> getRecentList([
    int limit = 10,
  ]) async {
    try {
      return SuccessResult(await _dataSource.getRecentList(limit));
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot load recent scans: $e'));
    }
  }

  @override
  Future<Result<List<RecognitionResult>>> getAll() async {
    try {
      return SuccessResult(await _dataSource.getAll());
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot load the scans: $e'));
    }
  }

  @override
  Future<Result<RecognitionResult?>> getById(int id) async {
    try {
      final result = await _dataSource.getById(id);
      if (result == null) {
        return FailureResult(NotFoundFailure('Scan result #$id was not found'));
      }

      return SuccessResult(result);
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot load the scan result: $e'));
    }
  }

  @override
  Future<Result<RecognitionResult>> save(RecognitionResult result) async {
    try {
      final savedRecognitionResult = await _dataSource.save(result);
      return SuccessResult(savedRecognitionResult);
    } on SqliteException catch (e) {
      return FailureResult(
        DatabaseFailure('Ошибка SQLite при сохранении: ${e.message}'),
      );
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot save the scan result: $e'));
    }
  }

  @override
  Future<Result<void>> deleteById(int id) async {
    try {
      final imagePath = await _dataSource.deleteById(id);
      if (imagePath != null && imagePath.isNotEmpty) {
        await _imageStorageRepository.deleteImage(imagePath);
      }
      return const SuccessResult(null);
    } on Exception catch (e) {
      return FailureResult(DatabaseFailure('Cannot delete scan: $e'));
    }
  }
}
