import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class InfoCardRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget leading;
  final bool isItalicSubtitle;

  const InfoCardRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leading,
    this.isItalicSubtitle = false,
  });

  factory InfoCardRow.withGradientIcon({
    Key? key,
    required String title,
    required String subtitle,
    required Icon icon,
    required Gradient gradient,
  }) {
    return InfoCardRow(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconTheme(
          data: IconThemeData(size: 22, color: icon.color),
          child: icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: context.colors.bgCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.typo.rowTitle,
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: context.typo.bodySecondary.copyWith(
                    fontStyle: isItalicSubtitle
                        ? FontStyle.italic
                        : FontStyle.normal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
