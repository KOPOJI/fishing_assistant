import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';

class BestLuresAndBaits extends StatelessWidget {
  const BestLuresAndBaits({super.key, required this.fish});

  final Fish fish;

  @override
  Widget build(BuildContext context) {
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
          children: [
            for (final baitOrLure in fish.angling.baits + fish.angling.lures)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4.5,
                ),
                decoration: BoxDecoration(
                  color: context.colors.bgCard,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  baitOrLure,
                  style: TextStyle(
                    color: context.colors.textPrimary.withValues(alpha: .8),
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
