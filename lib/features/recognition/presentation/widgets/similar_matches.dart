import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish_prediction.dart';
import '../../domain/entities/recognition_result.dart';
import 'similar_match.dart';

class SimilarMatches extends StatelessWidget {
  final RecognitionResult result;
  final ValueChanged<FishPrediction>? onSelectAlternative;
  const SimilarMatches({
    super.key,
    required this.result,
    this.onSelectAlternative,
  });

  @override
  Widget build(BuildContext context) {
    final bestCandidate = result.bestMatch.candidate;
    final alternatives = result.alternatives.where((item) {
      if (item.confidence <= 0.02) return false;

      // Скрываем вариант, который сейчас выбран как основной (bestMatch)
      final candidate = item.candidate;
      if (bestCandidate.fishId != null && candidate.fishId != null) {
        return candidate.fishId != bestCandidate.fishId;
      }

      return candidate.code != bestCandidate.code;
    }).toList();

    if (alternatives.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.translations.otherMatches,
            style: TextStyle(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 7),
          _ExpandableMatchesList(
            alternatives: alternatives,
            onSelectAlternative: onSelectAlternative,
          ),
        ],
      ),
    );
  }
}

class _ExpandableMatchesList extends StatefulWidget {
  final List<FishPrediction> alternatives;
  final ValueChanged<FishPrediction>? onSelectAlternative;
  const _ExpandableMatchesList({
    required this.alternatives,
    this.onSelectAlternative,
  });

  @override
  State<_ExpandableMatchesList> createState() => _ExpandableMatchesListState();
}

class _ExpandableMatchesListState extends State<_ExpandableMatchesList> {
  static const _initialCount = 3;
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isRu = Localizations.localeOf(context).languageCode == 'ru';
    final hasMore = widget.alternatives.length > _initialCount;
    final visibleItems = _isExpanded
        ? widget.alternatives
        : widget.alternatives.take(_initialCount);

    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Column(
            children: [
              for (final item in visibleItems) ...[
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap:
                      item.candidate.fishId != null &&
                          widget.onSelectAlternative != null
                      ? () => widget.onSelectAlternative!(item)
                      : null,
                  child: SimilarMatch(
                    imagePath: item.candidate.imagePath,
                    title: isRu ? item.candidate.ruName : item.candidate.enName,
                    subTitle: item.candidate.scientificName,
                    percent: item.confidence,
                  ),
                ),
                const SizedBox(height: 3),
              ],
            ],
          ),
        ),

        if (hasMore)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.bgButtonGhost,
                  foregroundColor: context.colors.textButtonGhost,
                  elevation: 0,
                  side: BorderSide(color: context.colors.borderButtonGhost),
                  shape: const StadiumBorder(),
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                label: Text(
                  _isExpanded
                      ? context.translations.hideOptions
                      : context.translations.showMoreOptions,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                icon: AnimatedRotation(
                  turns: _isExpanded ? 0.5 : 0.0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(Icons.keyboard_arrow_down),
                ),
                iconAlignment: IconAlignment.end,
              ),
            ),
          ),
      ],
    );
  }
}
