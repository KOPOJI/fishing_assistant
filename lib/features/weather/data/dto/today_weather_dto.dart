import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/moon_phase.dart';
import '../../domain/entities/today_weather.dart';
import '../../domain/entities/weather_code.dart';

part 'today_weather_dto.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
final class TodayWeatherDto with TodayWeatherDtoMappable {
  final DateTime time;
  @MappableField(key: 'temperature_2m')
  final double temperature;
  @MappableField(key: 'relative_humidity_2m')
  final int humidity;
  final int weatherCode;
  @MappableField(key: 'wind_speed_10m')
  final double windSpeed;
  final String sunrise;
  final String sunset;
  @MappableField(key: 'surface_pressure')
  final double surfacePressure;

  const TodayWeatherDto({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.sunrise,
    required this.sunset,
    required this.surfacePressure,
    required this.weatherCode,
    required this.windSpeed,
  });

  factory TodayWeatherDto.fromJson(String json) =>
      TodayWeatherDtoMapper.fromJson(json);

  factory TodayWeatherDto.fromMap(Map<String, dynamic> map) =>
      TodayWeatherDtoMapper.fromMap(map);

  TodayWeather toEntity() => TodayWeather(
    tempC: temperature,
    humidity: humidity,
    sunrise: sunrise.split('T').last,
    sunset: sunset.split('T').last,
    moonPhase: MoonPhase.fromDateTime(time),
    weatherCode: WeatherCode.fromCode(weatherCode),
    pressureMmHg: (surfacePressure * 0.750062).round(),
    windSpeed: windSpeed,
  );
}
