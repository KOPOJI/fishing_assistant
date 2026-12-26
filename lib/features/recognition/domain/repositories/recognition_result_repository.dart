import 'package:fishing_assistant/core/error/failures.dart';
import '../entities/recognition_result.dart';

abstract interface class RecognitionResultRepository {
  Stream<Result<List<RecognitionResult>>> watchRecentList([int limit = 10]);
  Future<Result<List<RecognitionResult>>> getRecentList([int limit = 10]);
  Future<Result<List<RecognitionResult>>> getAll();
  Future<Result<RecognitionResult?>> getById(int id);
  Future<Result<RecognitionResult>> save(RecognitionResult result);
  Future<Result<void>> updateUserChoice({
    required int recognitionResultId,
    int? selectedFishId,
    String? customUserLabel,
  });
  Future<Result<void>> deleteById(int id);
}
