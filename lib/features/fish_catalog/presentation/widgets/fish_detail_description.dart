import 'package:fishing_assistant/core/widgets/decorated_container.dart';
import 'package:fishing_assistant/core/widgets/expandable_text.dart';
import 'package:fishing_assistant/core/widgets/icons/book_icon_blue.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class FishDetailDescription extends StatelessWidget {
  final String? description;
  const FishDetailDescription({super.key, this.description});

  @override
  Widget build(BuildContext context) {
    if (description == null) {
      return const SizedBox.shrink();
    }
    return DecoratedContainer(
      child: Column(
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              const BookIconBlue(),
              SectionTitle(title: context.translations.aboutFish),
            ],
          ),
          ExpandableText(text: description!, trimLines: 8),
        ],
      ),
    );
  }
}
