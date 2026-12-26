import 'package:fishing_assistant/core/error/failures.dart';

import '../entities/city.dart';
import '../repositories/location_repository.dart';

final class SearchCitiesUseCase {
  final LocationRepository _repository;

  SearchCitiesUseCase(this._repository);

  Future<Result<List<City>>> call(String query) {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      return Future.value(const SuccessResult([]));
    }
    return _repository.searchCities(trimmed);
  }
}
