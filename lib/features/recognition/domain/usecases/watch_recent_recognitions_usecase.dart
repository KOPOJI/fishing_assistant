import '../../../../core/error/failures.dart';
import '../entities/recognition_result.dart';
import '../repositories/recognition_result_repository.dart';

class WatchRecentRecognitionsUseCase {
  final RecognitionResultRepository repository;

  WatchRecentRecognitionsUseCase(this.repository);

  Stream<Result<List<RecognitionResult>>> call([int limit = 10]) {
    return repository.watchRecentList(limit);
  }
}
