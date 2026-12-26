import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/weather/data/dto/today_weather_dto.dart';
import 'package:fishing_assistant/features/weather/domain/entities/today_weather.dart';
import 'package:fishing_assistant/features/weather/domain/repositories/weather_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class OpenMeteoWeatherRepositoryImpl implements WeatherRepository {
  final Dio _dio;
  final SharedPreferencesWithCache _prefs;

  OpenMeteoWeatherRepositoryImpl(this._dio, this._prefs);

  static const _cacheTtl = Duration(minutes: 45);

  @override
  Future<Result<TodayWeather>> loadForecast(
    double latitude,
    double longitude, {
    bool forceRefresh = false,
  }) async {
    final cacheKey =
        'weather_${latitude.toStringAsFixed(2)}_${longitude.toStringAsFixed(2)}';
    final timeKey = '${cacheKey}_time';

    TodayWeatherDto? cachedDto;
    final cachedJson = _prefs.getString(cacheKey);
    final cachedTimeMs = _prefs.getInt(timeKey);

    if (cachedJson != null) {
      try {
        cachedDto = TodayWeatherDto.fromJson(cachedJson);
        final isFresh =
            cachedTimeMs != null &&
            DateTime.now().difference(
                  DateTime.fromMillisecondsSinceEpoch(cachedTimeMs),
                ) <
                _cacheTtl;

        if (!forceRefresh && isFresh) {
          return SuccessResult(cachedDto.toEntity());
        }
      } catch (_) {
        await _prefs.remove(cacheKey);
        await _prefs.remove(timeKey);
        cachedDto = null;
      }
    }

    try {
      final response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'current':
              'temperature_2m,relative_humidity_2m,weather_code,surface_pressure,wind_speed_10m',
          'daily': 'sunrise,sunset',
          'wind_speed_unit': 'ms',
          'timezone': 'auto',
          'forecast_days': 1,
        },
      );

      final rawData = response.data is String
          ? jsonDecode(response.data as String) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      final current = rawData['current'] as Map<String, dynamic>;
      final daily = rawData['daily'] as Map<String, dynamic>;

      final flatMap = {
        ...current,
        'sunrise': (daily['sunrise'] as List).first,
        'sunset': (daily['sunset'] as List).first,
      };

      final dto = TodayWeatherDto.fromMap(flatMap);
      await _prefs.setString(cacheKey, dto.toJson());
      await _prefs.setInt(timeKey, DateTime.now().millisecondsSinceEpoch);

      return SuccessResult(dto.toEntity());
    } on DioException {
      // Если сети нет или сервер не ответил, но есть старый кэш — отдаем его
      if (cachedDto != null) {
        return SuccessResult(cachedDto.toEntity());
      }
      return const FailureResult(NetworkError('Network is unreachable'));
    } catch (e) {
      return const FailureResult(NetworkError('Cannot load weather'));
    }
  }
}
