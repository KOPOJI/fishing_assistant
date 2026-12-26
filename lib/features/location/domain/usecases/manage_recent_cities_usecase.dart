import '../entities/city.dart';
import '../repositories/location_repository.dart';

final class GetRecentCitiesUseCase {
  final LocationRepository _repository;
  GetRecentCitiesUseCase(this._repository);

  List<City> call() => _repository.getRecentCities();
}

final class SelectCityUseCase {
  final LocationRepository _repository;
  SelectCityUseCase(this._repository);

  Future<void> call(City city) => _repository.saveRecentCity(city);
}

final class RemoveRecentCityUseCase {
  final LocationRepository _repository;
  RemoveRecentCityUseCase(this._repository);

  Future<void> call(int cityId) => _repository.removeRecentCity(cityId);
}
