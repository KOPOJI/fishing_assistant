part of 'weather_cubit.dart';

sealed class WeatherState {
  const WeatherState();
}

final class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

final class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

final class WeatherLoaded extends WeatherState {
  final City city;
  final TodayWeather weather;
  final BiteForecast forecast;

  const WeatherLoaded({
    required this.city,
    required this.weather,
    required this.forecast,
  });
}

final class WeatherFailure extends WeatherState {
  final String failure;

  const WeatherFailure(this.failure);
}
