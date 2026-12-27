import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class FishMatchBadge extends StatelessWidget {
  const FishMatchBadge({
    super.key,
    required this.isFish,
    required this.percent,
    this.isShort = false,
  });

  final bool isFish;
  final double percent;
  final bool isShort;

  @override
  Widget build(BuildContext context) {
    final percentText = NumberFormat.percentPattern().format(percent);
    final String badgeText = switch (true) {
      _ when isShort => percentText,
      _ when isFish => context.translations.matchPercent(percentText),
      _ => context.translations.notLikeFishPercent(percentText),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isFish
            ? context.colors.statusSuccess
            : context.colors.statusWarning,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: isFish ? context.colors.shadowBadge : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (!isShort)
            Icon(
              isFish ? Icons.check_circle : Icons.help,
              color: context.colors.textOnPrimary,
              size: 14,
            ),
          Text(
            badgeText,
            style: context.typo.caption.copyWith(
              color: context.colors.textOnPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
