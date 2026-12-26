import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import 'svg_icon_text_row.dart';

class SvgIconTextShadowed extends StatelessWidget {
  final String iconPath;
  final double iconSize;
  final double iconBlockSize;
  final double? fontSize;
  final String title;

  const SvgIconTextShadowed({
    super.key,
    required this.iconPath,
    required this.title,
    this.iconSize = 13,
    this.iconBlockSize = 14,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9999),
        color: c.bgMediaChip,
        border: Border.all(color: c.borderMediaChip),
      ),
      child: SvgIconTextRow(
        iconPath: iconPath,
        title: title,
        iconBlockSize: iconBlockSize,
        iconSize: iconSize,
        fontSize: fontSize,
      ),
    );
  }
}
