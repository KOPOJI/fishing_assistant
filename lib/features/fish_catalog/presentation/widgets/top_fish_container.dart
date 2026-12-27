import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import 'fish_short_description.dart';
import 'icon_text.dart';

class TopFishContainer extends StatelessWidget {
  const TopFishContainer({super.key, required this.fish});

  final Fish fish;

  @override
  Widget build(BuildContext context) {
    final isRu = Localizations.localeOf(context).languageCode == 'ru';
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(minWidth: double.infinity),
        decoration: BoxDecoration(
          gradient: context.colors.gradientFeatureCard,
          border: Border.all(color: context.colors.borderFeatureCard),
          borderRadius: BorderRadius.circular(24),
          boxShadow: context.colors.shadowCardElevated,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isRu ? fish.ruName : fish.enName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 22.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              fish.scientificName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 15,
                fontStyle: FontStyle.italic,
              ),
            ),
            IconText(text: fish.taxonomy.family),
            FishShortDescription(description: context.tr(fish.description.short)),
          ],
        ),
      ),
    );
  }
}
