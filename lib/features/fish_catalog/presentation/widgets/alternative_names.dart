import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class AlternativeNames extends StatelessWidget {
  final List<String> alternativeNames;
  const AlternativeNames({super.key, required this.alternativeNames});

  @override
  Widget build(BuildContext context) {
    if (alternativeNames.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.alternativeNames),
        const SizedBox(height: 7),
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [
            for (final altName in alternativeNames)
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
                  altName,
                  style: context.typo.chip.copyWith(
                    color: context.colors.textPrimary.withValues(alpha: .8),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
