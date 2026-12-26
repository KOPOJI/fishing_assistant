part of 'location_cubit.dart';

sealed class LocationState {
  final City? selectedCity;
  final List<City> recentCities;

  const LocationState({this.selectedCity, this.recentCities = const []});
}

/// Начальное состояние (пустой поиск, показываем недавние города)
final class LocationInitial extends LocationState {
  const LocationInitial({super.selectedCity, super.recentCities});
}

/// Идет запрос автокомплита
final class LocationSearchLoading extends LocationState {
  final String query;

  const LocationSearchLoading({
    required this.query,
    super.selectedCity,
    super.recentCities,
  });
}

/// Результаты поиска успешно загружены
final class LocationSearchLoaded extends LocationState {
  final String query;
  final List<City> results;

  const LocationSearchLoaded({
    required this.query,
    required this.results,
    super.selectedCity,
    super.recentCities,
  });
}

/// Ошибка при поиске городов
final class LocationSearchFailure extends LocationState {
  final String query;
  final String message;

  const LocationSearchFailure({
    required this.query,
    required this.message,
    super.selectedCity,
    super.recentCities,
  });
}
