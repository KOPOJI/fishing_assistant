import '../../../domain/entities/recognition_result.dart';

abstract interface class RecognitionResultLocalDataSource {
  Stream<List<RecognitionResult>> watchRecentList([int limit = 10]);
  Future<List<RecognitionResult>> getRecentList([int limit = 10]);
  Future<List<RecognitionResult>> getAll();
  Future<RecognitionResult?> getById(int id);
  Future<RecognitionResult> save(RecognitionResult result);
  Future<void> updateUserChoice({
    required int recognitionResultId,
    int? selectedFishId,
    String? customUserLabel,
  });
  Future<String?> deleteById(int id);
}
