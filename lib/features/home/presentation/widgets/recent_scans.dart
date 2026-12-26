import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/preloader.dart';
import 'package:fishing_assistant/core/widgets/relative_time_text.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../recognition/domain/entities/fish_prediction.dart';
import '../../../recognition/domain/entities/recognition_result.dart';
import '../../../recognition/presentation/bloc/recognition_history_cubit.dart';
import '../../../recognition/presentation/utils/fish_joke_helper.dart';
import '../../../recognition/presentation/widgets/fish_match_badge.dart';
import '../../../../core/widgets/preview_image_big.dart';

class RecentScans extends StatelessWidget {
  final VoidCallback? onShowAllPressed;
  final ValueChanged<RecognitionResult>? onItemPressed;
  const RecentScans({super.key, this.onShowAllPressed, this.onItemPressed});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecognitionHistoryCubit, RecognitionHistoryState>(
      listener: (context, state) {},
      builder: (context, state) {
        return switch (state) {
          RecognitionHistoryLoading() => const Preloader(
            key: ValueKey('loading'),
          ),
          RecognitionHistoryLoaded(:final items) => _SuccessView(
            key: const ValueKey('success'),
            scans: items,
            onShowAllPressed: onShowAllPressed,
            onItemPressed: onItemPressed,
          ),
          RecognitionHistoryFailure() => const SizedBox.shrink(
            key: ValueKey('failure'),
          ),
        };
      },
    );
  }
}

class _SuccessView extends StatelessWidget {
  final List<RecognitionResult> scans;
  final VoidCallback? onShowAllPressed;
  final ValueChanged<RecognitionResult>? onItemPressed;

  const _SuccessView({
    super.key,
    required this.scans,
    required this.onShowAllPressed,
    required this.onItemPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (scans.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = context.translations;
    final isRu = Localizations.localeOf(context).languageCode == 'ru';

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                l10n.recentScans,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: onShowAllPressed ?? () {},
              style: TextButton.styleFrom(
                foregroundColor: context.colors.textLink,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              label: Text(
                l10n.showAll,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              icon: const Icon(Icons.arrow_forward_ios_rounded, size: 12),
              iconAlignment: IconAlignment.end,
            ),
          ],
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: scans.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (BuildContext context, int index) {
              final recognitionResult = scans[index];
              final FishPrediction fish = recognitionResult.bestMatch;
              final isFish = recognitionResult.isFishDetected;
              final imagePath = recognitionResult.imagePath;

              final localizedFishName = isRu
                  ? fish.candidate.ruName
                  : fish.candidate.enName;
              final joke = FishJokeHelper.forResult(l10n, recognitionResult);

              return SizedBox(
                width: 168,
                child: Card(
                  margin: EdgeInsets.zero,
                  color: context.colors.bgCard,
                  elevation: 2,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: InkWell(
                    onTap: () => onItemPressed?.call(recognitionResult),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxHeight: 110,
                                  maxWidth: 146,
                                ),
                                child: PreviewImageBig(imagePath: imagePath),
                              ),
                              Positioned(
                                top: 8,
                                left: 8,
                                child: FishMatchBadge(
                                  isFish: isFish,
                                  percent: fish.confidence,
                                  isShort: true,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),
                          Flexible(
                            child: Text(
                              isFish ? localizedFishName : joke.title,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: context.colors.textPrimary,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              isFish
                                  ? fish.candidate.scientificName
                                  : joke.subtitle,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 12,
                                fontStyle: isFish
                                    ? FontStyle.italic
                                    : FontStyle.normal,
                                color: context.colors.textSecondary,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Flexible(
                            child: RelativeTimeText(
                              dateTime: fish.candidate.createdAt,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: context.colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
