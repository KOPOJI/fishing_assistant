import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/icons/filled_icon_button.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class EstimateSize extends StatelessWidget {
  const EstimateSize({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledIconButton(
      icon: Icon(Icons.balance, color: context.colors.iconAccent),
      text: context.translations.calculateSize,
      color: context.colors.bgButtonSecondary,
      border: Border.all(color: context.colors.borderButtonSecondary),
      boxShadow: context.colors.shadowCard,
      foregroundColor: context.colors.textPrimary,
      height: 56,
      onPressed: () {},
    );
  }
}
