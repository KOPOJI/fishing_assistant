import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/icons/filled_icon_button.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class SaveCatchResult extends StatelessWidget {
  const SaveCatchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledIconButton(
      icon: const Icon(Icons.bookmark),
      text: context.translations.saveCatch,
      gradient: context.colors.gradientButtonCta,
      boxShadow: context.colors.shadowButtonCta,
      foregroundColor: context.colors.textOnCta,
      height: 56,
      onPressed: () {},
    );
  }
}
