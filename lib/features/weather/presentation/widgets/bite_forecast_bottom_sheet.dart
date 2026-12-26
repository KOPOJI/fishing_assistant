import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/features/weather/domain/entities/bite_forecast.dart';
import 'package:fishing_assistant/features/weather/presentation/extensions/bite_factor_l10n.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

class BiteForecastBottomSheet extends StatelessWidget {
  final BiteForecast forecast;

  const BiteForecastBottomSheet({super.key, required this.forecast});

  static Future<void> show(BuildContext context, BiteForecast forecast) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BiteForecastBottomSheet(forecast: forecast),
    );
  }

  @override
  Widget build(BuildContext context) {
    final percentText = NumberFormat.percentPattern().format(forecast.percent);

    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 23),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ручка (drag handle) сверху по центру
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Заголовок и итоговый процент
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.translations.bitingActivityFactors,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.accentGauge.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    percentText,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: context.colors.accentGauge,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Список факторов
            if (forecast.factors.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  context.translations.weatherConditionsNeutral,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              )
            else
              ...forecast.factors.map((factor) => _FactorTile(factor: factor)),

            const SizedBox(height: 20),

            // Кнопка закрытия
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(context.translations.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FactorTile extends StatelessWidget {
  final BiteFactor factor;

  const _FactorTile({required this.factor});

  @override
  Widget build(BuildContext context) {
    final isPositive = factor.impact == FactorImpact.positive;
    final color = isPositive ? Colors.green.shade600 : Colors.orange.shade700;
    final icon = isPositive
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                factor.getTitle(context),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
