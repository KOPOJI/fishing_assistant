import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/location/domain/entities/city.dart';
import 'package:fishing_assistant/features/weather/domain/usecases/calculate_bite_forecast.dart';
import 'package:fishing_assistant/features/weather/domain/usecases/get_today_weather_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/bite_forecast.dart';
import '../../domain/entities/today_weather.dart';
part 'weather_state.dart';

final class WeatherCubit extends Cubit<WeatherState> {
  final GetTodayWeatherUseCase _getTodayWeatherUseCase;
  final CalculateBiteForecast _calculateBiteForecast;

  WeatherCubit({
    required this._getTodayWeatherUseCase,
    required this._calculateBiteForecast,
  }) : super(const WeatherInitial());

  int? _currentCityId;

  Future<void> refresh() async {
    if (_currentCityId == null) {
      return;
    }

    await _loadWeather(_currentCityId!);
  }

  Future<void> load(int cityId) async {
    _currentCityId = cityId;

    emit(const WeatherLoading());

    await _loadWeather(cityId);
  }

  Future<void> _loadWeather(int cityId) async {
    final result = await _getTodayWeatherUseCase(cityId);

    switch (result) {
      case SuccessResult(:final value):
        final forecast = _calculateBiteForecast(value.weather);
        emit(
          WeatherLoaded(
            city: value.city,
            weather: value.weather,
            forecast: forecast,
          ),
        );
      case FailureResult(:final failure):
        emit(WeatherFailure(failure.message));
    }
  }
}
