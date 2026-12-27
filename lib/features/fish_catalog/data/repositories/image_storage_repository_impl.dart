import 'dart:io';
import 'dart:typed_data';

import 'package:fishing_assistant/core/error/failures.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../domain/repositories/image_storage_repository.dart';

final class ImageStorageRepositoryImpl implements ImageStorageRepository {
  @override
  Future<Result<String>> saveTempImage(Uint8List bytes) async {
    File? tempFile;
    try {
      final tempDir = await getTemporaryDirectory();
      tempFile = File(
        path.join(
          tempDir.path,
          'mlkit_tmp_${DateTime.now().microsecondsSinceEpoch}.jpg',
        ),
      );

      await tempFile.writeAsBytes(bytes, flush: true);
      return SuccessResult(tempFile.path);
    } catch (e) {
      if (tempFile != null && await tempFile.exists()) {
        await tempFile.delete();
      }
      return const FailureResult(FileWriteFailure('Cannot save the file'));
    }
  }

  @override
  Future<Result<String>> savePermanentImage(String sourcePath) async {
    try {
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        return const FailureResult(
          FileWriteFailure('Source image file not found'),
        );
      }

      final docsDir = await getApplicationDocumentsDirectory();
      final scansDir = Directory(path.join(docsDir.path, 'scans'));
      if (!await scansDir.exists()) {
        await scansDir.create(recursive: true);
      }

      final ext = path.extension(sourcePath).isNotEmpty
          ? path.extension(sourcePath)
          : '.jpg';
      final fileName = 'scan_${DateTime.now().microsecondsSinceEpoch}$ext';
      final permanentFile = await sourceFile.copy(
        path.join(scansDir.path, fileName),
      );

      return SuccessResult(permanentFile.path);
    } catch (e) {
      return const FailureResult(
        FileWriteFailure('Cannot copy image to permanent storage'),
      );
    }
  }

  @override
  Future<Result<void>> deleteImage(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        final deletedFile = await file.delete(recursive: false);
        if (await deletedFile.exists()) {
          return const FailureResult(
            FileWriteFailure('Cannot delete the image'),
          );
        }
      }
      return const SuccessResult(null);
    } catch (e) {
      return FailureResult(FileWriteFailure('Cannot delete the image: $e'));
    }
  }
}
