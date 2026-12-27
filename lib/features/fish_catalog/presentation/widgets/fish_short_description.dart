import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/expandable_text.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class FishShortDescription extends StatelessWidget {
  final String? description;
  const FishShortDescription({super.key, this.description});

  @override
  Widget build(BuildContext context) {
    if (description == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Divider(
            height: 1,
            thickness: 1,
            color: context.colors.borderFeatureCard.withValues(alpha: 0.5),
          ),
        ),
        Text(
          context.translations.shortDescription,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 6),
        ExpandableText(
          text: description!,
          style: TextStyle(
            color: context.colors.textPrimary.withValues(alpha: .8),
            fontSize: 14,
            fontStyle: FontStyle.normal,
          ),
          showMoreFontSize: 13,
        ),
      ],
    );
  }
}
