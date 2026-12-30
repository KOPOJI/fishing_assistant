import 'dart:typed_data';

import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/fish_summary.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/scan_result.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/catalog_repository.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/image_storage_repository.dart';
import 'package:fishing_assistant/features/recognition/domain/entities/recognition_outcome.dart';
import 'package:fishing_assistant/features/recognition/domain/repositories/recognition_result_repository.dart';

import '../entities/fish_prediction.dart';
import '../entities/label_prediction.dart';
import '../entities/recognition_result.dart';
import '../repositories/ml_repository.dart';

final class RecognizeFishUseCase {
  final MlRepository mlRepository;
  final CatalogRepository catalogRepository;
  final ImageStorageRepository imageStorageRepository;
  final RecognitionResultRepository recognitionResultRepository;

  const RecognizeFishUseCase({
    required this.mlRepository,
    required this.catalogRepository,
    required this.imageStorageRepository,
    required this.recognitionResultRepository,
  });

  Future<Result<RecognitionOutcome>> call(RecognizeImageParams params) async {
    final String imagePath;
    switch (params) {
      case RecognizeFromBytes(:final bytes):
        switch (await imageStorageRepository.saveTempImage(bytes)) {
          case SuccessResult(:final value):
            imagePath = value;
          case FailureResult<String>(:final failure):
            return FailureResult(failure);
        }
      case RecognizeFromPath(:final path):
        imagePath = path;
    }

    final mlResult = await switch (params) {
      RecognizeFromBytes(:final bytes) => mlRepository.predictFromBytes(bytes),
      RecognizeFromPath(:final path) => mlRepository.predictFromPath(path),
    };
    final List<LabelPrediction> rawPredictions;
    final bool isFishDetected;
    switch (mlResult) {
      case SuccessResult(:final value):
        (isFishDetected, rawPredictions) = value;
        break;
      case FailureResult(:final failure):
        return FailureResult(failure);
    }

    final String permanentImagePath;
    if (rawPredictions.isEmpty) {
      switch (await imageStorageRepository.savePermanentImage(imagePath)) {
        case SuccessResult(:final value):
          permanentImagePath = value;
        case FailureResult(:final failure):
          return FailureResult(failure);
      }
      return SuccessResult(NothingDetected(imagePath: permanentImagePath));
    }

    print(isFishDetected);
    print(rawPredictions.map((e) => '${e.code} => ${e.confidence}'));

    final catalogResult = await catalogRepository.getSummariesByCodes(
      rawPredictions.map((e) => e.code).toList(),
    );

    final Map<String, FishSummary> fishesMap;
    switch (catalogResult) {
      case SuccessResult(:final value):
        fishesMap = value;
        break;
      case FailureResult(:final failure):
        return FailureResult(failure);
    }

    final now = DateTime.now();
    final List<FishPrediction> predictions = [];
    for (final raw in rawPredictions) {
      final foundFish = fishesMap[raw.code];

      predictions.add(
        FishPrediction(
          candidate: foundFish != null
              ? ScanResult(
                  code: foundFish.code,
                  scientificName: foundFish.scientificName,
                  labels: foundFish.names.labels,
                  imagePath: foundFish.referenceImageUrl ?? imagePath,
                  createdAt: now,
                  fishId: foundFish.id,
                )
              : ScanResult.unknown(raw.code, imagePath),
          confidence: raw.confidence,
        ),
      );
    }

    switch (await imageStorageRepository.savePermanentImage(imagePath)) {
      case SuccessResult(:final value):
        permanentImagePath = value;
      case FailureResult(:final failure):
        return FailureResult(failure);
    }

    final result = RecognitionResult(
      imagePath: permanentImagePath,
      bestMatch: predictions.first,
      alternatives: predictions.skip(1).toList(),
      isFishDetected: isFishDetected,
    );

    final saveResult = await recognitionResultRepository.save(result);

    return switch (saveResult) {
      SuccessResult(:final value) => SuccessResult(FishRecognized(value)),
      FailureResult(:final failure) => FailureResult(failure),
    };
  }
}

sealed class RecognizeImageParams {
  const RecognizeImageParams();

  const factory RecognizeImageParams.bytes(Uint8List bytes) =
      RecognizeFromBytes;
  const factory RecognizeImageParams.path(String path) = RecognizeFromPath;
}

final class RecognizeFromBytes extends RecognizeImageParams {
  final Uint8List bytes;
  const RecognizeFromBytes(this.bytes);
}

final class RecognizeFromPath extends RecognizeImageParams {
  final String path;
  const RecognizeFromPath(this.path);
}
