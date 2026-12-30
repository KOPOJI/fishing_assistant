part of 'recognition_cubit.dart';

sealed class RecognitionState {
  const RecognitionState();
}

final class RecognitionInitial extends RecognitionState {
  const RecognitionInitial();
}

final class RecognitionLoading extends RecognitionState {
  final String imagePath;
  const RecognitionLoading(this.imagePath);
}

final class RecognitionSuccess extends RecognitionState {
  final String imagePath;
  final RecognitionResult recognitionResult;
  final String? actionError;

  const RecognitionSuccess({
    required this.imagePath,
    required this.recognitionResult,
    this.actionError,
  });
}

final class RecognitionNothingDetected extends RecognitionState {
  final String imagePath;

  const RecognitionNothingDetected({required this.imagePath});
}

final class RecognitionFailure extends RecognitionState {
  final String message;
  final String? imagePath;

  const RecognitionFailure({required this.message, this.imagePath});
}
