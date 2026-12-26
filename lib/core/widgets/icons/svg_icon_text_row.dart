import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import 'svg_icon.dart';

class SvgIconTextRow extends StatelessWidget {
  final String iconPath;
  final double iconSize;
  final double iconBlockSize;
  final String title;

  /// По умолчанию — текст на тёмной медиа-подложке (hero-карточка).
  final Color? color;
  final Color? iconColor;
  final double? fontSize;

  const SvgIconTextRow({
    super.key,
    required this.iconPath,
    required this.title,
    this.iconSize = 16,
    this.iconBlockSize = 20,
    this.color,
    this.iconColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: iconBlockSize,
          child: SvgIcon(iconPath, size: iconSize, color: iconColor),
        ),
        const SizedBox(width: 5),
        Text(
          title,
          style: TextStyle(
            color: color ?? context.colors.textOnMedia,
            fontWeight: FontWeight.w600,
            fontSize: fontSize,
          ),
        ),
      ],
    );
  }
}
