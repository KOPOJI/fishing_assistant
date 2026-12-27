import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class IconText extends StatelessWidget {
  final String? text;

  const IconText({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    if (text == null) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.all(7),
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.bgIconTile,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 2,
        children: [
          Icon(
            Icons.family_restroom,
            color: context.colors.iconAccent,
            size: 14,
          ),
          Text(
            text!,
            style: context.typo.body.copyWith(color: context.colors.iconAccent),
          ),
        ],
      ),
    );
  }
}
