import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/location/domain/entities/city.dart';
import 'package:fishing_assistant/features/location/domain/repositories/location_repository.dart';
import 'package:fishing_assistant/features/weather/domain/entities/today_weather.dart';
import 'package:fishing_assistant/features/weather/domain/repositories/weather_repository.dart';

final class GetTodayWeatherUseCase {
  final WeatherRepository _weatherRepository;
  final LocationRepository _locationRepository;

  GetTodayWeatherUseCase(this._weatherRepository, this._locationRepository);

  Future<Result<({City city, TodayWeather weather})>> call(int cityId) async {
    final City city;

    final cityResponse = await _locationRepository.loadCityInfo(cityId);

    switch (cityResponse) {
      case SuccessResult(:final value):
        city = value;
      case FailureResult(:final failure):
        return FailureResult(failure);
    }

    final weatherResponse = await _weatherRepository.loadForecast(
      city.latitude,
      city.longitude,
    );

    switch (weatherResponse) {
      case FailureResult(:final failure):
        return FailureResult(failure);
      case SuccessResult(:final value):
        return SuccessResult((city: city, weather: value));
    }
  }
}
