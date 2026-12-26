import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/recognition/domain/repositories/recognition_result_repository.dart';

final class DeleteRecognitionResultUseCase {
  final RecognitionResultRepository _recognitionResultRepository;

  DeleteRecognitionResultUseCase(this._recognitionResultRepository);

  Future<Result<void>> call(int resultId) =>
      _recognitionResultRepository.deleteById(resultId);
}
