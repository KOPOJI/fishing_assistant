import 'package:async/async.dart' hide Result;
import 'package:fishing_assistant/features/recognition/domain/entities/recognition_outcome.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/recognize_fish_usecase.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/update_recognition_result_choice_use_case.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/fish_prediction.dart';
import '../../domain/entities/recognition_result.dart';

part 'recognition_state.dart';

class RecognitionCubit extends Cubit<RecognitionState> {
  final RecognizeFishUseCase recognizeFishUseCase;
  final UpdateRecognitionResultChoiceUseCase
  updateRecognitionResultChoiceUseCase;
  final ImagePicker imagePicker;
  CancelableOperation<Result<RecognitionOutcome>>? _recognitionOperation;

  RecognitionCubit({
    required this.recognizeFishUseCase,
    required this.updateRecognitionResultChoiceUseCase,
    required this.imagePicker,
    RecognitionResult? initialResult,
  }) : super(
         initialResult != null
             ? RecognitionSuccess(
                 imagePath: initialResult.imagePath ?? '',
                 recognitionResult: initialResult,
               )
             : const RecognitionInitial(),
       );

  Future<void> recognizeFromGallery() => recognizeFish(ImageSource.gallery);
  Future<void> recognizeFromCamera() => recognizeFish(ImageSource.camera);

  void reset() {
    _recognitionOperation?.cancel();
    _recognitionOperation = null;
    emit(const RecognitionInitial());
  }

  Future<void> recognizeFish(ImageSource source) async {
    if (state is RecognitionLoading) {
      return;
    }

    final XFile? file;

    try {
      file = await imagePicker.pickImage(
        source: source,
        maxWidth: 1080,
        maxHeight: 1080,
      );

      if (file == null) {
        return;
      }

      emit(RecognitionLoading(file.path));

      await _recognizeFishFromPath(file.path);
    } on PlatformException catch (e) {
      emit(
        RecognitionFailure(
          message:
              'Нет доступа к ${source == ImageSource.gallery ? 'галерее' : 'камере'}: ${e.message ?? e.code}',
        ),
      );
    } catch (e) {
      emit(
        const RecognitionFailure(
          message: 'Ошибка получения изображения',
          imagePath: null,
        ),
      );
    }
  }

  Future<void> _recognizeFishFromPath(String path) async {
    await _recognitionOperation?.cancel();

    _recognitionOperation = CancelableOperation.fromFuture(
      recognizeFishUseCase(RecognizeImageParams.path(path)),
    );

    final result = await _recognitionOperation?.valueOrCancellation();

    if (result == null || isClosed) {
      // отменили операцию или старая задача
      return;
    }

    switch (result) {
      case SuccessResult(:final value):
        switch (value) {
          case FishRecognized(:final result):
            emit(
              RecognitionSuccess(imagePath: path, recognitionResult: result),
            );
          case NothingDetected():
            emit(RecognitionNothingDetected(imagePath: path));
        }
      case FailureResult(:final failure):
        emit(RecognitionFailure(message: failure.message, imagePath: path));
    }
  }

  void showSavedResult(RecognitionResult result) => emit(
    RecognitionSuccess(
      imagePath: result.imagePath ?? '',
      recognitionResult: result,
    ),
  );

  Future<void> updateUserChoice({
    int? selectedFishId,
    String? customUserLabel,
    FishPrediction? selectedAlternative,
  }) async {
    final currentState = state;
    if (currentState is! RecognitionSuccess) return;

    final currentResult = currentState.recognitionResult;
    final recognitionResultId = currentResult.id;
    if (recognitionResultId == null) return;

    final res = await updateRecognitionResultChoiceUseCase(
      recognitionResultId: recognitionResultId,
      selectedFishId: selectedFishId,
      customUserLabel: customUserLabel,
    );

    if (isClosed) return;

    switch (res) {
      case SuccessResult():
        final updatedResult = _applyChoiceLocally(
          currentResult,
          customUserLabel: customUserLabel,
          selectedAlternative: selectedAlternative,
        );
        emit(
          RecognitionSuccess(
            imagePath: currentState.imagePath,
            recognitionResult: updatedResult,
          ),
        );
      case FailureResult(:final failure):
        emit(
          RecognitionSuccess(
            imagePath: currentState.imagePath,
            recognitionResult: currentResult,
            actionError: failure.message,
          ),
        );
    }
  }

  RecognitionResult _applyChoiceLocally(
    RecognitionResult current, {
    String? customUserLabel,
    FishPrediction? selectedAlternative,
  }) {
    final oldBest = current.bestMatch;
    // Возвращаем прежний bestMatch в список альтернатив, если его там нет
    final updatedAlternatives = [
      if (!current.alternatives.any(
        (a) => a.candidate.code == oldBest.candidate.code,
      ))
        oldBest,
      ...current.alternatives,
    ];

    if (selectedAlternative != null) {
      return current.copyWith(
        isFishDetected: true,
        bestMatch: selectedAlternative,
        alternatives: updatedAlternatives,
      );
    }
    if (customUserLabel != null) {
      return current.copyWith(
        isFishDetected: true,
        bestMatch: FishPrediction(
          confidence: oldBest.confidence,
          candidate: oldBest.candidate.copyWith(
            fishId: null,
            customUserLabel: customUserLabel,
          ),
        ),
        alternatives: updatedAlternatives,
      );
    }
    return current;
  }

  @override
  Future<void> close() {
    _recognitionOperation?.cancel();
    return super.close();
  }
}
