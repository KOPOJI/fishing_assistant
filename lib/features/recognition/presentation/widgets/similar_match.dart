import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:percent_indicator/linear_percent_indicator.dart'
    show LinearPercentIndicator;

class SimilarMatch extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subTitle;
  final double percent;

  const SimilarMatch({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.percent,
  }) : assert(
         percent >= 0.0 && percent <= 1.0,
         'Percent must be between 0.0 and 1.0',
       );

  @override
  Widget build(BuildContext context) {
    final safePercent = percent.clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.bgCard,
        border: Border.all(color: context.colors.borderDefault),
        borderRadius: BorderRadius.circular(20),
        boxShadow: context.colors.shadowCard,
      ),
      child: Row(
        spacing: 12,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: context.colors.borderDefault,
            child: CircleAvatar(
              radius: 21,
              backgroundImage: AssetImage(imagePath),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: context.colors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            subTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: context.colors.textSecondary,
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      NumberFormat.percentPattern().format(safePercent),
                      style: TextStyle(
                        color: context.colors.textEmphasis,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
                LinearPercentIndicator(
                  animation: true,
                  percent: safePercent,
                  padding: EdgeInsets.zero,
                  linearGradient: context.colors.gradientProgress,
                  backgroundColor: context.colors.bgProgressTrack,
                  lineHeight: 6,
                  barRadius: const Radius.circular(9999),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
