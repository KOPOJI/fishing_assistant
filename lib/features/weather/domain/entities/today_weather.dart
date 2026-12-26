import 'package:fishing_assistant/features/weather/domain/entities/weather_code.dart';

import 'moon_phase.dart';

final class TodayWeather {
  final double tempC;
  final int humidity;
  final String sunrise;
  final String sunset;
  final MoonPhase moonPhase;
  final WeatherCode weatherCode;
  final int pressureMmHg;
  final double windSpeed;

  String get dayTime => '$sunrise - $sunset';

  const TodayWeather({
    required this.tempC,
    required this.humidity,
    required this.sunrise,
    required this.sunset,
    required this.moonPhase,
    required this.weatherCode,
    required this.pressureMmHg,
    required this.windSpeed,
  });
}
