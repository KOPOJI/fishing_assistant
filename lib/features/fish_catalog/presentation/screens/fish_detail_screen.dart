import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/fishing_assistant_app_bar.dart';
import 'package:fishing_assistant/core/widgets/preloader.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_detail_cubit.dart';
import 'package:fishing_assistant/core/widgets/preview_image_big.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/widgets/fishing_tips_grid.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/widgets/pro_tips.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import '../widgets/alternative_names.dart';
import '../widgets/best_lures_and_baits.dart';
import '../widgets/fish_detail_description.dart';
import '../widgets/fish_diet.dart';
import '../widgets/fish_habitats.dart';
import '../widgets/habits_grid.dart';
import '../widgets/stats_grid.dart';
import '../widgets/top_fish_container.dart';

class FishDetailScreen extends StatelessWidget {
  const FishDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FishDetailCubit, FishDetailState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          appBar: const FishingAssistantAppBar(),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: switch (state) {
                FishDetailInitial() => throw UnimplementedError('111'),
                FishDetailLoading() => const Preloader(),
                FishDetailSuccess(:final fish) => _SuccessView(
                  key: const ValueKey('success'),
                  fish: fish,
                ),
                FishDetailFailure(:final message) => throw UnimplementedError(
                  message,
                ),
              },
            ),
          ),
        );
      },
    );
  }
}

class _SuccessView extends StatelessWidget {
  final Fish fish;
  const _SuccessView({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    final String langCode = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewImageBig(imagePath: fish.media.referenceImageUrl),
        TopFishContainer(fish: fish),
        Transform.translate(
          offset: const Offset(0, -20),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 7,
              children: [
                const SizedBox(height: 10),
                AlternativeNames(
                  alternativeNames: fish.names.aliases[langCode] ?? [],
                ),
                const SizedBox(height: 7),
                StatsGrid(fish: fish),
                const SizedBox(height: 7),
                FishDetailDescription(
                  description: context.trOrNull(fish.description.full),
                ),
                const SizedBox(height: 7),
                HabitsGrid(fish: fish),
                const SizedBox(height: 7),
                FishDiet(fish: fish),
                const SizedBox(height: 7),
                FishHabitats(fish: fish),
                const SizedBox(height: 7),
                FishingTipsGrid(fish: fish),
                const SizedBox(height: 7),
                if (fish.angling.tips != null) ...[
                  SectionTitle(title: context.translations.anglingTitle),
                  Text(
                    context.tr(fish.angling.tips),
                    style: TextStyle(
                      color: context.colors.textPrimary.withValues(alpha: .8),
                    ),
                  ),
                  const SizedBox(height: 7),
                ],
                BestLuresAndBaits(fish: fish),
                const SizedBox(height: 7),
                if (fish.angling.proTips.isNotEmpty)
                  ProTipsCard(tips: context.trList(fish.angling.proTips)),
                const SizedBox(height: 7),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
