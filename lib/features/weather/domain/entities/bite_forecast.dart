import 'moon_phase.dart';
import 'weather_code.dart';

enum FactorImpact { positive, negative }

sealed class BiteFactor {
  const BiteFactor({required this.impact});
  final FactorImpact impact;
}

final class OptimalPressureFactor extends BiteFactor {
  const OptimalPressureFactor(this.pressureMmHg)
    : super(impact: FactorImpact.positive);
  final int pressureMmHg;
}

final class BadPressureFactor extends BiteFactor {
  const BadPressureFactor(this.pressureMmHg)
    : super(impact: FactorImpact.negative);
  final int pressureMmHg;
}

final class FavorableMoonPhaseFactor extends BiteFactor {
  const FavorableMoonPhaseFactor(this.phase)
    : super(impact: FactorImpact.positive);
  final MoonPhase phase;
}

final class WaxingMoonFactor extends BiteFactor {
  const WaxingMoonFactor() : super(impact: FactorImpact.positive);
}

final class FullMoonFactor extends BiteFactor {
  const FullMoonFactor() : super(impact: FactorImpact.negative);
}

final class GoodWeatherFactor extends BiteFactor {
  const GoodWeatherFactor(this.weatherCode)
    : super(impact: FactorImpact.positive);
  final WeatherCode weatherCode;
}

final class BadWeatherFactor extends BiteFactor {
  const BadWeatherFactor(this.weatherCode)
    : super(impact: FactorImpact.negative);
  final WeatherCode weatherCode;
}

final class ModerateWindFactor extends BiteFactor {
  const ModerateWindFactor() : super(impact: FactorImpact.positive);
}

final class StrongWindFactor extends BiteFactor {
  const StrongWindFactor() : super(impact: FactorImpact.negative);
}

final class BiteForecast {
  final double percent;
  final List<BiteFactor> factors;

  const BiteForecast({required this.percent, required this.factors});
}
