import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';
import 'package:fishing_assistant/core/widgets/fishing_assistant_app_bar.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/fish_summary.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/widgets/fish_picker_bottom_sheet.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish_prediction.dart';
import '../../domain/entities/recognition_result.dart';
import '../bloc/recognition_cubit.dart';
import '../widgets/best_match.dart';
import '../widgets/estimate_size.dart';
import '../widgets/recognized_fish_with_buttons.dart';
import '../widgets/save_catch_result.dart';
import '../widgets/similar_matches.dart';
import '../../../../core/widgets/preview_image_big.dart';

class RecognitionScreen extends StatelessWidget {
  final RecognitionResult? initialResult;
  const RecognitionScreen({super.key, this.initialResult});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecognitionCubit, RecognitionState>(
      listenWhen: (prev, curr) =>
          curr is RecognitionSuccess && curr.actionError != null,
      listener: (context, state) {
        if (state is RecognitionFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state is RecognitionSuccess && state.actionError != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionError!),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: const FishingAssistantAppBar(),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: switch (state) {
                RecognitionInitial() => const Center(
                  key: ValueKey('initial'),
                  child: CircularProgressIndicator(),
                ),
                RecognitionLoading(:final imagePath) => _LoadingView(
                  key: const ValueKey('loading'),
                  imagePath: imagePath,
                ),
                RecognitionFailure(:final message, :final imagePath) =>
                  _FailureView(
                    key: const ValueKey('failure'),
                    message: message,
                    imagePath: imagePath,
                  ),
                RecognitionSuccess(
                  :final recognitionResult,
                  :final imagePath,
                ) =>
                  _SuccessView(
                    key: const ValueKey('success'),
                    result: recognitionResult,
                    imagePath: imagePath,
                  ),
                RecognitionNothingDetected(:final imagePath) =>
                  _NothingFoundView(
                    key: const ValueKey('nothing_found'),
                    imagePath: imagePath,
                  ),
              },
            ),
          ),
        );
      },
    );
  }
}

class _LoadingView extends StatelessWidget {
  final String imagePath;
  const _LoadingView({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PreviewImageBig(imagePath: imagePath),
        Transform.translate(
          offset: const Offset(0, -20),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(14),
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: context.colors.gradientFeatureCard,
              border: Border.all(color: context.colors.borderFeatureCard),
              borderRadius: BorderRadius.circular(24),
              boxShadow: context.colors.shadowCardElevated,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: context.colors.accentPrimary),
                const SizedBox(height: 16),
                Text(
                  context.translations.analyzingPhoto,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: context.colors.textLink,
                  ),
                  onPressed: () {
                    context.read<RecognitionCubit>().reset();
                    context.go(AppRoutes.home);
                  },
                  icon: const Icon(Icons.close, size: 16),
                  label: Text(context.translations.cancelRecognition),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FailureView extends StatelessWidget {
  final String message;
  final String? imagePath;

  const _FailureView({super.key, required this.message, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (imagePath != null) ...[
          PreviewImageBig(imagePath: imagePath!),
          const SizedBox(height: 16),
        ],
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.bgCard,
            border: Border.all(color: context.colors.borderBadgeWarning),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(Icons.error_outline, color: context.colors.iconWarning),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(color: context.colors.textPrimary),
                ),
              ),
            ],
          ),
        ),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: context.colors.textLink),
          onPressed: () {
            context.read<RecognitionCubit>().reset();
            context.go(AppRoutes.home);
          },
          icon: const Icon(Icons.home_outlined, size: 18),
          label: Text(context.translations.backToHome),
        ),
      ],
    );
  }
}

class _NothingFoundView extends StatelessWidget {
  final String imagePath;
  const _NothingFoundView({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PreviewImageBig(imagePath: imagePath),
        SvgPicture.asset('assets/images/fish_unknown.svg'),
        Text(
          context.translations.nothingDetectedTitle,
          style: context.typo.cardTitle,
        ),
        const SizedBox(height: 3.5),
        Text(
          context.translations.nothingDetectedSubtitle,
          style: context.typo.subtitle,
        ),
        const SizedBox(height: 25),
        ElevatedButton.icon(
          onPressed: () => context.go(AppRoutes.home),
          style: ElevatedButton.styleFrom(
            backgroundColor: context.colors.bgButtonGhost,
            foregroundColor: context.colors.textButtonGhost,
            elevation: 0,
            side: BorderSide(color: context.colors.borderButtonGhost),
            shape: const StadiumBorder(),
            minimumSize: const Size(0, 44),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
          ),
          icon: const Icon(Icons.home_outlined, size: 22),
          label: Text(
            context.translations.backToHome,
            style: context.typo.chip.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _SuccessView extends StatelessWidget {
  final RecognitionResult result;
  final String imagePath;
  const _SuccessView({
    super.key,
    required this.result,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RecognizedFishWithButtons(imagePath: imagePath),
        BestMatch(
          result: result,
          onDetailPressed: (int fishId) =>
              context.push(AppRoutes.speciesDetailPath(fishId)),
          onEditPressed: () {
            final cubit = context.read<RecognitionCubit>();
            FishPickerBottomSheet.show(
              context,
              onSelectFromCatalog: (FishSummary fish) {
                cubit.updateUserChoice(
                  selectedFishId: fish.id,
                  selectedAlternative: FishPrediction(
                    confidence: result.bestMatch.confidence,
                    candidate: result.bestMatch.candidate.copyWith(
                      fishId: fish.id,
                      code: fish.code,
                      scientificName: fish.scientificName,
                      labels: fish.names.labels,
                      customUserLabel: null,
                    ),
                  ),
                );
              },
              onSaveCustomLabel: (String label) {
                cubit.updateUserChoice(customUserLabel: label);
              },
            );
          },
        ),
        if (result.isFishDetected) ...[
          SimilarMatches(
            result: result,
            onSelectAlternative: (FishPrediction alt) {
              context.read<RecognitionCubit>().updateUserChoice(
                selectedFishId: alt.candidate.fishId,
                selectedAlternative: alt,
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 7, horizontal: 10),
            child: Row(
              spacing: 12,
              children: [
                Expanded(child: EstimateSize()),
                Expanded(child: SaveCatchResult()),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
