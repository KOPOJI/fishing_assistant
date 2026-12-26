import 'package:fishing_assistant/core/error/failures.dart';

import '../repositories/recognition_result_repository.dart';

class UpdateRecognitionResultChoiceUseCase {
  final RecognitionResultRepository repository;
  UpdateRecognitionResultChoiceUseCase(this.repository);

  Future<Result<void>> call({
    required int recognitionResultId,
    int? selectedFishId,
    String? customUserLabel,
  }) {
    return repository.updateUserChoice(
      recognitionResultId: recognitionResultId,
      selectedFishId: selectedFishId,
      customUserLabel: customUserLabel,
    );
  }
}
