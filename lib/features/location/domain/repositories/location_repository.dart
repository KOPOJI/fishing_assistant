import 'package:fishing_assistant/core/error/failures.dart';

import '../entities/city.dart';

abstract interface class LocationRepository {
  Future<Result<City>> loadCityInfo(int id);
  Future<Result<List<City>>> searchCities(String search);
  List<City> getRecentCities();
  Future<void> saveRecentCity(City city);
  Future<void> removeRecentCity(int id);
}
