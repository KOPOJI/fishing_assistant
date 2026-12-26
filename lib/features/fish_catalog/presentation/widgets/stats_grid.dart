import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import 'stat_item.dart';

class StatsGrid extends StatelessWidget {
  final Fish fish;
  const StatsGrid({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    const spacing = 8.0;

    // Собираем список только из тех показателей, которые не null
    final items = <Widget>[
      if (fish.biology.lengthRangeText.isNotEmpty)
        StatItem(
          title: fish.biology.lengthRangeText,
          text: context.translations.avgLength,
          icon: Icon(Icons.straighten, color: context.colors.glowToolSpawning),
          iconGradient: context.colors.gradientToolSpawning.withOpacity(.7),
        ),
      if (fish.habitat.depthRangeText.isNotEmpty)
        StatItem(
          title: fish.habitat.depthRangeText,
          text: context.translations.depth,
          icon: Icon(Icons.waves, color: context.colors.glowToolWeight),
          iconGradient: context.colors.gradientToolWeight.withOpacity(.7),
        ),
      if (fish.biology.recordWeightKg != null)
        StatItem(
          title: context.translations.weightKg(fish.biology.recordWeightKg!),
          text: context.translations.maxRecord,
          icon: Icon(
            Icons.emoji_events_outlined,
            color: context.colors.glowToolSpecies,
          ),
          iconGradient: context.colors.gradientToolSpecies.withOpacity(.7),
        ),
      if (fish.biology.lifespanYears.max != null)
        StatItem(
          title: context.translations.maxLifespanYears(
            fish.biology.lifespanYears.max!,
          ),
          text: context.translations.lifetime,
          icon: Icon(
            Icons.hourglass_empty_rounded,
            color: context.colors.glowToolTrophies,
          ),
          iconGradient: context.colors.gradientToolTrophies.withOpacity(.7),
        ),
    ];

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.quickStats),
        const SizedBox(height: 7),
        LayoutBuilder(
          builder: (context, constraints) {
            // Вычисляем точную ширину одной карточки для 2 колонок
            final itemWidth = (constraints.maxWidth - spacing) / 2;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: items
                  .map((item) => SizedBox(width: itemWidth, child: item))
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}
