import 'dart:typed_data';

import 'package:fishing_assistant/core/error/failures.dart';
import '../entities/label_prediction.dart';
import '../entities/manifest.dart';

abstract interface class MlRepository {
  Future<Result<void>> initialize(
    Manifest manifest, {
    String baseDir = 'assets/models',
  });

  /// Вызывается при распознавании. Использует уже прогретый Interpreter.
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromBytes(Uint8List imageBytes);
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromPath(String path);

  /// Освобождение ресурсов C++ при закрытии/перезагрузке
  Future<void> dispose();
}
