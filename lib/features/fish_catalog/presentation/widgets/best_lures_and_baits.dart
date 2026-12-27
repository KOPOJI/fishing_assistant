import 'package:fishing_assistant/core/widgets/dictionary_chip.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';

class BestLuresAndBaits extends StatelessWidget {
  const BestLuresAndBaits({super.key, required this.fish});

  final Fish fish;

  @override
  Widget build(BuildContext context) {
    final items = [...fish.angling.baits, ...fish.angling.lures];
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title:
              '${context.translations.naturalBaitsLabel} / ${context.translations.artificialLuresLabel}',
        ),
        const SizedBox(height: 7),
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [for (final item in items) DictionaryChip(item: item)],
        ),
      ],
    );
  }
}
