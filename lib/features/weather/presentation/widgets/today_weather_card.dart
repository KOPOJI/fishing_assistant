import 'package:fishing_assistant/core/constants/default_city.dart';
import 'package:fishing_assistant/core/widgets/widgets.dart';
import 'package:fishing_assistant/features/location/presentation/bloc/location_cubit.dart';
import 'package:fishing_assistant/features/weather/presentation/extensions/moon_phase_l10n.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/bite_forecast.dart';
import '../../../location/domain/entities/city.dart';
import '../../domain/entities/today_weather.dart';
import '../bloc/weather_cubit.dart';
import 'bite_forecast_bottom_sheet.dart';
import 'bite_score_circular_indicator.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class TodayWeatherCard extends StatelessWidget {
  const TodayWeatherCard({super.key});

  static const _radius = BorderRadius.all(Radius.circular(24));

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationCubit, LocationState>(
      listenWhen: (prev, curr) =>
          curr.selectedCity != null &&
          prev.selectedCity?.id != curr.selectedCity?.id,
      listener: (context, state) {
        context.read<WeatherCubit>().load(state.selectedCity!.id);
      },
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 266),
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 25),
        decoration: BoxDecoration(
          borderRadius: _radius,
          gradient: context.colors.gradientHero,
          boxShadow: context.colors.shadowHero,
          image: const DecorationImage(
            image: AssetImage('assets/images/weather_bg.png'),
            fit: BoxFit.contain,
          ),
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: _radius,
          gradient: context.colors.gradientHeroShine,
        ),
        child: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            return switch (state) {
              WeatherInitial() || WeatherLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              WeatherFailure(:final failure) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      failure,
                      style: TextStyle(color: context.colors.textOnMedia),
                    ),
                    TextButton(
                      onPressed: () {
                        final cityId =
                            context
                                .read<LocationCubit>()
                                .state
                                .selectedCity
                                ?.id ??
                            defaultCity.id;
                        context.read<WeatherCubit>().load(cityId);
                      },
                      child: Text(context.translations.repeat),
                    ),
                  ],
                ),
              ),
              WeatherLoaded(:final city, :final weather, :final forecast) =>
                _SuccessView(city: city, weather: weather, forecast: forecast),
            };
          },
        ),
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  final City city;
  final TodayWeather weather;
  final BiteForecast forecast;
  const _SuccessView({
    required this.city,
    required this.weather,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 7,
                children: [
                  Text(
                    context.translations.weatherToday.toUpperCase(),
                    style: context.typo.rowTitle.copyWith(
                      color: context.colors.textOnMediaLabel,
                      letterSpacing: .9,
                    ),
                  ),
                  const SizedBox(height: 3),
                  SvgIconTextRow(
                    iconPath: 'assets/icons/weather_icon.svg',
                    title: '${weather.tempC}°C',
                  ),
                  SvgIconTextRow(
                    iconPath: 'assets/icons/wind.svg',
                    title: weather.windSpeed < 1
                        ? context.translations.calm
                        : context.translations.windSpeedMs(
                            weather.windSpeed.round(),
                          ),
                  ),
                  SvgIconTextRow(
                    iconPath: 'assets/icons/atmospheric_pressure.svg',
                    title: context.translations.pressureMmHg(
                      weather.pressureMmHg,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => BiteForecastBottomSheet.show(context, forecast),
              borderRadius: BorderRadius.circular(20),
              child: BiteScoreCircularIndicator(percent: forecast.percent),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          children: [
            SvgIconTextShadowed(
              iconPath: 'assets/icons/clock.svg',
              title: weather.dayTime,
              fontSize: context.typo.caption.fontSize,
            ),
            SvgIconTextShadowed(
              iconPath: 'assets/icons/moon.svg',
              title: weather.moonPhase.getTitle(context),
              fontSize: context.typo.caption.fontSize,
            ),
            SvgIconTextShadowed(
              iconPath: 'assets/icons/water_drop.svg',
              title: '${weather.humidity}%',
              fontSize: context.typo.caption.fontSize,
            ),
          ],
        ),
      ],
    );
  }
}
