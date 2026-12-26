import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/icons/book_icon_blue.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';

import '../../domain/entities/recognition_result.dart';
import '../utils/fish_joke_helper.dart';
import 'fish_match_badge.dart';

class BestMatch extends StatelessWidget {
  final RecognitionResult result;
  final ValueChanged<int>? onDetailPressed;
  final VoidCallback? onEditPressed;
  const BestMatch({
    super.key,
    required this.result,
    this.onDetailPressed,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isRu = Localizations.localeOf(context).languageCode == 'ru';
    final fish = result.bestMatch;
    final isFish = result.isFishDetected;

    final joke = FishJokeHelper.forResult(context.translations, result);

    final localizedFishName = isRu
        ? fish.candidate.ruName
        : fish.candidate.enName;

    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: context.colors.gradientFeatureCard,
          border: Border.all(color: context.colors.borderFeatureCard),
          borderRadius: BorderRadius.circular(24),
          boxShadow: context.colors.shadowCardElevated,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FishMatchBadge(isFish: isFish, percent: fish.confidence),
                Row(
                  spacing: 8,
                  children: [
                    if (onEditPressed != null)
                      InkWell(
                        onTap: onEditPressed,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.colors.bgIconTile,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: context.colors.borderIconTile,
                            ),
                          ),
                          child: Icon(
                            Icons.edit_outlined,
                            size: 16,
                            color: context.colors.iconAccent,
                          ),
                        ),
                      ),
                    if (isFish) const BookIconBlue(),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isFish ? localizedFishName : joke.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              isFish ? fish.candidate.scientificName : joke.subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 13,
                fontStyle: isFish ? FontStyle.italic : FontStyle.normal,
              ),
            ),
            if (isFish && !fish.candidate.isUnknown)
              TextButton.icon(
                onPressed: () => onDetailPressed?.call(fish.candidate.fishId!),
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.textLink,
                  padding: const EdgeInsets.only(top: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                label: Text(
                  context.translations.moreDetails,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 12),
                iconAlignment: IconAlignment.end,
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  context.translations.aiStillThinksIts(
                    localizedFishName.toLowerCase(),
                  ),
                  style: TextStyle(
                    color: context.colors.textHint,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
