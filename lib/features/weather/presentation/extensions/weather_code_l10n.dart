import 'package:flutter/widgets.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import '../../domain/entities/weather_code.dart';

extension WeatherCodeL10n on WeatherCode {
  String getTitle(BuildContext context) => switch (this) {
    WeatherCode.clearSky => context.translations.weatherClearSky,
    WeatherCode.partlyCloudy => context.translations.weatherPartlyCloudy,
    WeatherCode.overcast => context.translations.weatherOvercast,
    WeatherCode.fog => context.translations.weatherFog,
    WeatherCode.drizzle => context.translations.weatherDrizzle,
    WeatherCode.rain => context.translations.weatherRain,
    WeatherCode.snow => context.translations.weatherSnow,
    WeatherCode.showers => context.translations.weatherShowers,
    WeatherCode.thunderstorm => context.translations.weatherThunderstorm,
  };
}
