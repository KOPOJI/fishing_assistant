import 'package:flutter/widgets.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import '../../domain/entities/bite_forecast.dart';
import 'moon_phase_l10n.dart';
import 'weather_code_l10n.dart';

extension BiteFactorL10n on BiteFactor {
  String getTitle(BuildContext context) => switch (this) {
    OptimalPressureFactor(:final pressureMmHg) =>
      context.translations.factorOptimalPressure(pressureMmHg),
    BadPressureFactor(:final pressureMmHg) =>
      context.translations.factorBadPressure(pressureMmHg),
    FavorableMoonPhaseFactor(:final phase) =>
      context.translations.factorFavorableMoon(phase.getTitle(context)),
    WaxingMoonFactor() => context.translations.factorWaxingMoon,
    FullMoonFactor() => context.translations.factorFullMoon,
    GoodWeatherFactor(:final weatherCode) =>
      context.translations.factorGoodWeather(weatherCode.getTitle(context)),
    BadWeatherFactor(:final weatherCode) =>
      context.translations.factorBadWeather(weatherCode.getTitle(context)),
    ModerateWindFactor() => context.translations.factorModerateWind,
    StrongWindFactor() => context.translations.factorStrongWind,
  };
}
