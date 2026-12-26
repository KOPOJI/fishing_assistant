import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import 'svg_icon.dart';

class BookIconBlue extends StatelessWidget {
  const BookIconBlue({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: context.colors.bgIconTile,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.borderIconTile),
      ),
      child: SvgIcon(
        'assets/icons/book.svg',
        size: 14,
        color: context.colors.iconAccent,
      ),
    );
  }
}
