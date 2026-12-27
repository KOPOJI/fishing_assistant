import 'dart:async';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/delete_recognition_result_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/recognition_result.dart';
import '../../domain/usecases/watch_recent_recognitions_usecase.dart';

part 'recognition_history_state.dart';

class RecognitionHistoryCubit extends Cubit<RecognitionHistoryState> {
  final WatchRecentRecognitionsUseCase watchRecentRecognitionsUseCase;
  final DeleteRecognitionResultUseCase deleteRecognitionResultUseCase;
  int _limit;
  StreamSubscription<Result<List<RecognitionResult>>>? _subscription;

  RecognitionHistoryCubit({
    required this.watchRecentRecognitionsUseCase,
    required this.deleteRecognitionResultUseCase,
    this._limit = 10,
  }) : super(const RecognitionHistoryLoading()) {
    _startWatching();
  }

  void _startWatching() {
    _subscription?.cancel();

    _subscription = watchRecentRecognitionsUseCase(_limit).listen(
      (result) {
        if (isClosed) return;

        switch (result) {
          case SuccessResult(:final value):
            emit(RecognitionHistoryLoaded(value));
          case FailureResult(:final failure):
            emit(RecognitionHistoryFailure(failure.message));
        }
      },
      onError: (_) {
        if (!isClosed) {
          emit(
            const RecognitionHistoryFailure(
              'Ошибка чтения истории из базы данных',
            ),
          );
        }
      },
    );
  }

  void updateLimit(int newLimit) {
    if (_limit == newLimit) return;
    _limit = newLimit;
    _startWatching();
  }

  Future<void> deleteScan(int resultId) async {
    final currentState = state;
    if (currentState is! RecognitionHistoryLoaded) return;

    final result = await deleteRecognitionResultUseCase(resultId);
    if (result case FailureResult(:final failure) when !isClosed) {
      // Сначала эмитим с ошибкой, чтобы сработал listener
      emit(
        RecognitionHistoryLoaded(
          currentState.items,
          deletionError: failure.message,
        ),
      );
      // Сразу сбрасываем ошибку в стейте, чтобы при возврате на экран снекбар не всплыл повторно
      emit(RecognitionHistoryLoaded(currentState.items));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
