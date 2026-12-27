import 'package:fishing_assistant/core/widgets/dictionary_chip.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';

class FishDiet extends StatelessWidget {
  final Fish fish;
  const FishDiet({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.preyItemsLabel),
        const SizedBox(height: 7),
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [
            for (final item in fish.habits.preyItems)
              DictionaryChip(item: item),
          ],
        ),
      ],
    );
  }
}
