import 'package:fishing_assistant/core/error/failures.dart';

import '../entities/today_weather.dart';

abstract interface class WeatherRepository {
  Future<Result<TodayWeather>> loadForecast(
    double latitude,
    double longitude, {
    bool forceRefresh = false,
  });
}
