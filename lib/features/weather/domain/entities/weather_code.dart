enum WeatherCode {
  clearSky(
    iconPath: 'assets/icons/weather_clear.svg',
    fishingScoreDelta: -5,
  ),
  partlyCloudy(
    iconPath: 'assets/icons/weather_partly_cloudy.svg',
    fishingScoreDelta: 5,
  ),
  overcast(
    iconPath: 'assets/icons/weather_cloudy.svg',
    fishingScoreDelta: 10,
  ),
  fog(
    iconPath: 'assets/icons/weather_fog.svg',
    fishingScoreDelta: 0,
  ),
  drizzle(
    iconPath: 'assets/icons/weather_drizzle.svg',
    fishingScoreDelta: 10,
  ),
  rain(
    iconPath: 'assets/icons/weather_rain.svg',
    fishingScoreDelta: 0,
  ),
  snow(
    iconPath: 'assets/icons/weather_snow.svg',
    fishingScoreDelta: -5,
  ),
  showers(
    iconPath: 'assets/icons/weather_showers.svg',
    fishingScoreDelta: -15,
  ),
  thunderstorm(
    iconPath: 'assets/icons/weather_thunderstorm.svg',
    fishingScoreDelta: -25,
  );

  const WeatherCode({
    required this.iconPath,
    required this.fishingScoreDelta,
  });

  final String iconPath;

  /// Базовая поправка к индексу клёва (в баллах)
  final int fishingScoreDelta;

  /// Парсит WMO-код из ответа Open-Meteo (`current['weather_code']`)
  factory WeatherCode.fromCode(int code) {
    return switch (code) {
      0 => WeatherCode.clearSky,
      1 || 2 => WeatherCode.partlyCloudy,
      3 => WeatherCode.overcast,
      45 || 48 => WeatherCode.fog,
      51 || 53 || 55 || 56 || 57 => WeatherCode.drizzle,
      61 || 63 || 65 || 66 || 67 => WeatherCode.rain,
      71 || 73 || 75 || 77 || 85 || 86 => WeatherCode.snow,
      80 || 81 || 82 => WeatherCode.showers,
      95 || 96 || 99 => WeatherCode.thunderstorm,
      _ => WeatherCode.partlyCloudy,
    };
  }

  /// Есть ли сейчас осадки
  bool get isPrecipitation =>
      this == drizzle ||
          this == rain ||
          this == snow ||
          this == showers ||
          this == thunderstorm;

  /// Экстремальная или опасная погода
  bool get isSevere => this == showers || this == thunderstorm;
}
