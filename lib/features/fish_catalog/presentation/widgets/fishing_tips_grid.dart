import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/formatters/fish_formatter.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import 'info_card_row.dart';

class FishingTipsGrid extends StatelessWidget {
  final Fish fish;
  const FishingTipsGrid({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    final formatter = FishFormatter(context.translations);

    final items = <Widget>[
      if (fish.angling.bestMonths.isNotEmpty)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.anglingBestMonths(fish.angling)!,
          title: context.translations.bestMonthsLabel,
          icon: Icon(Icons.straighten, color: context.colors.glowToolSpawning),
          gradient: context.colors.gradientToolSpawning.withOpacity(.7),
        ),
      if (fish.angling.depthM.isNotEmpty)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.habitatDepth(fish.habitat)!,
          title: context.translations.depth,
          icon: Icon(Icons.waves, color: context.colors.glowToolWeight),
          gradient: context.colors.gradientToolWeight.withOpacity(.7),
        ),
      if (fish.habitat.waterTempC.isNotEmpty)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.habitatWaterTemp(fish.habitat)!,
          title: context.translations.waterTempLabel,
          icon: Icon(
            Icons.hourglass_empty_rounded,
            color: context.colors.glowToolTrophies,
          ),
          gradient: context.colors.gradientToolTrophies.withOpacity(.7),
        ),
      if (fish.biology.recordWeightKg != null)
        InfoCardRow.withGradientIcon(
          subtitle: formatter.biologyTrophyWeight(fish.biology)!,
          title: context.translations.trophyWeightLabel,
          icon: Icon(
            Icons.emoji_events_outlined,
            color: context.colors.glowToolSpecies,
          ),
          gradient: context.colors.gradientToolSpecies.withOpacity(.7),
        ),
    ];

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.anglingTipsLabel),
        const SizedBox(height: 6),
        ...items,
      ],
    );
  }
}
