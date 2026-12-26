part of 'recognition_history_cubit.dart';

sealed class RecognitionHistoryState {
  const RecognitionHistoryState();
}

final class RecognitionHistoryLoading extends RecognitionHistoryState {
  const RecognitionHistoryLoading();
}

final class RecognitionHistoryLoaded extends RecognitionHistoryState {
  final List<RecognitionResult> items;
  final String? deletionError;
  const RecognitionHistoryLoaded(this.items, {this.deletionError});
}

final class RecognitionHistoryFailure extends RecognitionHistoryState {
  final String message;
  const RecognitionHistoryFailure(this.message);
}
