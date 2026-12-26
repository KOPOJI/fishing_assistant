import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import 'icons/svg_icon.dart';

class RegionSwitcher extends StatelessWidget {
  final String? cityName;
  final VoidCallback onTap;

  const RegionSwitcher({
    super.key,
    required this.cityName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 13,
              backgroundColor: context.colors.borderIconTile,
              child: CircleAvatar(
                radius: 9,
                backgroundColor: context.colors.bgIconTile,
                child: SvgIcon(
                  'assets/icons/point.svg',
                  size: 14,
                  color: context.colors.iconAccent,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                cityName ?? context.translations.selectCity,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down,
              color: context.colors.iconSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
