import 'recognition_result.dart';

sealed class RecognitionOutcome {
  const RecognitionOutcome();
}

final class FishRecognized extends RecognitionOutcome {
  final RecognitionResult result;
  const FishRecognized(this.result);
}

final class NothingDetected extends RecognitionOutcome {
  final String imagePath;
  const NothingDetected({required this.imagePath});
}
