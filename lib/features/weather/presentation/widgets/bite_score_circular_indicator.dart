import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:percent_indicator/percent_indicator.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class BiteScoreCircularIndicator extends StatelessWidget {
  final double percent;

  const BiteScoreCircularIndicator({super.key, required this.percent})
    : assert(
        percent >= 0.0 && percent <= 1.0,
        'Percent must be between 0.0 and 1.0',
      );

  @override
  Widget build(BuildContext context) {
    final safePercent = percent.clamp(0.0, 1.0);
    final biteActivity = safePercent > .75
        ? context.translations.high
        : (safePercent > 0.35
              ? context.translations.middle
              : context.translations.low);

    return Column(
      children: [
        CircularPercentIndicator(
          radius: 70,
          lineWidth: 15,
          animation: true,
          percent: safePercent,
          circularStrokeCap: CircularStrokeCap.round,
          backgroundColor: context.colors.bgGaugeTrack,
          progressColor: context.colors.accentGauge,
          center: Transform.translate(
            offset: const Offset(0, -9),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  NumberFormat.percentPattern().format(safePercent),
                  style: context.typo.screenTitle.copyWith(
                    color: context.colors.textOnMedia,
                  ),
                ),
                const SizedBox(height: 0),
                Text(
                  context.translations.fishingForecast,
                  style: context.typo.caption.copyWith(
                    color: context.colors.textOnMediaLabel,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 23),
        Container(
          constraints: const BoxConstraints(minWidth: 170),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9999),
            color: context.colors.bgHeroBadge,
            border: Border.all(color: context.colors.borderHeroBadge),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 5),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: context.colors.iconHeroBadgeDot,
                  shape: BoxShape.circle,
                ),
              ),
              Text(
                '${context.translations.successForecast}: $biteActivity',
                style: context.typo.caption.copyWith(
                  color: context.colors.textHeroBadge,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.info_outline_rounded,
                size: 13,
                color: context.colors.textHeroBadge.withValues(alpha: 0.8),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
