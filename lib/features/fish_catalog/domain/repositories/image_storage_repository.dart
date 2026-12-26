import 'dart:typed_data';

import 'package:fishing_assistant/core/error/failures.dart';

abstract interface class ImageStorageRepository {
  Future<Result<String>> saveTempImage(Uint8List bytes);
  Future<Result<String>> savePermanentImage(String sourcePath);
  Future<Result<void>> deleteImage(String path);
}
