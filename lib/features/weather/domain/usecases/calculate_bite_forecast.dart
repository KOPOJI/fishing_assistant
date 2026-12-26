
import '../entities/bite_forecast.dart';
import '../entities/moon_phase.dart';
import '../entities/today_weather.dart';

final class CalculateBiteForecast {
  BiteForecast call(TodayWeather weather) {
    int score = 50;
    final factors = <BiteFactor>[];

    // 1. Давление
    final p = weather.pressureMmHg;
    if (p >= 745 && p <= 755) {
      score += 20;
      factors.add(OptimalPressureFactor(p));
    } else if (p < 735 || p > 765) {
      score -= 20;
      factors.add(BadPressureFactor(p));
    }

    // 2. Фаза луны
    final moon = weather.moonPhase;
    if (moon == MoonPhase.newMoon || moon == MoonPhase.firstQuarter) {
      score += 15;
      factors.add(FavorableMoonPhaseFactor(moon));
    } else if (moon.isWaxing) {
      score += 10;
      factors.add(const WaxingMoonFactor());
    } else if (moon == MoonPhase.fullMoon) {
      score -= 15;
      factors.add(const FullMoonFactor());
    }

    // 3. Погода
    score += weather.weatherCode.fishingScoreDelta;
    if (weather.weatherCode.fishingScoreDelta > 0) {
      factors.add(GoodWeatherFactor(weather.weatherCode));
    } else if (weather.weatherCode.fishingScoreDelta <= -15) {
      factors.add(BadWeatherFactor(weather.weatherCode));
    }

    // 4. Ветер
    final wind = weather.windSpeed;
    if (wind >= 1.5 && wind <= 4.5) {
      score += 10;
      factors.add(const ModerateWindFactor());
    } else if (wind > 8.0) {
      score -= 15;
      factors.add(const StrongWindFactor());
    }

    return BiteForecast(
      percent: (score.clamp(0, 100)) / 100.0,
      factors: factors,
    );
  }
}
