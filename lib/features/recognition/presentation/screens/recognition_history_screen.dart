import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/fishing_assistant_app_bar.dart';
import 'package:fishing_assistant/core/widgets/preloader.dart';
import 'package:fishing_assistant/core/widgets/relative_time_text.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/recognition_history_cubit.dart';
import '../utils/fish_joke_helper.dart';
import '../widgets/fish_match_badge.dart';
import '../../../../core/widgets/preview_image_big.dart';

class RecognitionHistoryScreen extends StatelessWidget {
  const RecognitionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.translations;
    final isRu = Localizations.localeOf(context).languageCode == 'ru';

    return Scaffold(
      appBar: const FishingAssistantAppBar(),
      body: SafeArea(
        child: BlocConsumer<RecognitionHistoryCubit, RecognitionHistoryState>(
          listenWhen: (prev, curr) =>
              curr is RecognitionHistoryLoaded && curr.deletionError != null,
          listener: (context, state) {
            if (state is RecognitionHistoryLoaded &&
                state.deletionError != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.deletionError!),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
          builder: (context, state) {
            return switch (state) {
              RecognitionHistoryLoading() => const Center(child: Preloader()),
              RecognitionHistoryFailure(:final message) => Center(
                child: Text(message),
              ),
              RecognitionHistoryLoaded(:final items) when items.isEmpty =>
                Center(
                  child: Text(
                    l10n.recentScans, // или ключ пустого состояния
                    style: TextStyle(color: context.colors.textSecondary),
                  ),
                ),
              RecognitionHistoryLoaded(:final items) => ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final result = items[index];
                  final fish = result.bestMatch;
                  final isFish = result.isFishDetected;
                  final title = isFish
                      ? (isRu ? fish.candidate.ruName : fish.candidate.enName)
                      : FishJokeHelper.forResult(l10n, result).title;
                  final subtitle = isFish
                      ? fish.candidate.scientificName
                      : FishJokeHelper.forResult(l10n, result).subtitle;

                  return Dismissible(
                    key: ValueKey(result.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        color: Colors.red.shade600,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.delete_outline,
                        color: Colors.white,
                      ),
                    ),
                    onDismissed: (_) {
                      if (result.id != null) {
                        context.read<RecognitionHistoryCubit>().deleteScan(
                          result.id!,
                        );
                      }
                    },
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: context.colors.bgCard,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: InkWell(
                        onTap: () =>
                            context.push(AppRoutes.recognition, extra: result),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: SizedBox(
                                  width: 76,
                                  height: 76,
                                  child: PreviewImageBig(
                                    imagePath: result.imagePath,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    FishMatchBadge(
                                      isFish: isFish,
                                      percent: fish.confidence,
                                      isShort: true,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: context.colors.textPrimary,
                                      ),
                                    ),
                                    Text(
                                      subtitle,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontStyle: isFish
                                            ? FontStyle.italic
                                            : FontStyle.normal,
                                        color: context.colors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    RelativeTimeText(
                                      dateTime: fish.candidate.createdAt,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: context.colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: context.colors.textSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            };
          },
        ),
      ),
    );
  }
}
