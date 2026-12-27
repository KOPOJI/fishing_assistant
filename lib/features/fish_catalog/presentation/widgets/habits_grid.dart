import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/formatters/fish_formatter.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import 'info_card_row.dart';

class HabitsGrid extends StatelessWidget {
  final Fish fish;
  const HabitsGrid({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    final formatter = FishFormatter(context.translations);

    // Собираем список только из тех показателей, которые не null
    final items = <Widget>[
      if (fish.habits.feeding != null)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.feedingBehavior(fish.habits.feeding!),
          title: context.translations.feedingBehaviorLabel,
          icon: Icon(Icons.straighten, color: context.colors.glowToolSpawning),
          gradient: context.colors.gradientToolSpawning.withOpacity(.7),
        ),
      if (fish.habits.activityPeriods.isNotEmpty)
        InfoCardRow.withGradientIcon(
          subtitle: fish.habits.activityPeriods
              .map((p) => formatter.activityPeriod(p))
              .join(', '),
          title: context.translations.activityPeriodLabel,
          icon: Icon(Icons.waves, color: context.colors.glowToolWeight),
          gradient: context.colors.gradientToolWeight.withOpacity(.7),
        ),
      if (fish.spawning.months.isNotEmpty)
        InfoCardRow.withGradientIcon(
          subtitle: [
            formatter.monthsRange(fish.spawning.months),
            formatter.range(
              fish.spawning.tempC,
              context.translations.unitCelsius,
            ),
          ].join(', '),
          title: context.translations.spawningMonthsLabel,
          icon: Icon(
            Icons.emoji_events_outlined,
            color: context.colors.glowToolSpecies,
          ),
          gradient: context.colors.gradientToolSpecies.withOpacity(.7),
        ),
      if (fish.habits.social != null)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.socialBehavior(fish.habits.social!),
          title: context.translations.socialBehaviorLabel,
          icon: Icon(
            Icons.hourglass_empty_rounded,
            color: context.colors.glowToolTrophies,
          ),
          gradient: context.colors.gradientToolTrophies.withOpacity(.7),
        ),
    ];

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.habitsTitle),
        const SizedBox(height: 7),
        ...items,
      ],
    );
  }
}
