import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class ServicesGrid extends StatelessWidget {
  final VoidCallback? onSpawningTap;
  final VoidCallback? onWeightCalcTap;
  final VoidCallback? onSpeciesTap;
  final VoidCallback? onTrophiesTap;
  const ServicesGrid({
    super.key,
    this.onSpawningTap,
    this.onWeightCalcTap,
    this.onSpeciesTap,
    this.onTrophiesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.translations.services,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
        const SizedBox(height: 7),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ServiceToolButton(
                  text: context.translations.spawningRestrictionsTitle,
                  title: context.translations.spawningRestrictionsSubtitle,
                  icon: Icon(
                    Icons.event_busy,
                    color: context.colors.glowToolSpawning,
                  ),
                  iconGradient: context.colors.gradientToolSpawning,
                  onPressed: onSpawningTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ServiceToolButton(
                  text: context.translations.weightCalculatorTitle,
                  title: context.translations.weightCalculatorSubtitle,
                  icon: Icon(
                    Icons.balance,
                    color: context.colors.glowToolWeight,
                  ),
                  iconGradient: context.colors.gradientToolWeight,
                  onPressed: onWeightCalcTap,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 7),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ServiceToolButton(
                  text: context.translations.fishSpeciesGuideTitle,
                  title: context.translations.fishSpeciesGuideSubtitle(50),
                  icon: Icon(
                    Icons.menu_book,
                    color: context.colors.glowToolSpecies,
                  ),
                  iconGradient: context.colors.gradientToolSpecies,
                  onPressed: onSpeciesTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ServiceToolButton(
                  text: context.translations.trophyBoardTitle,
                  title: context.translations.trophyBoardSubtitle,
                  icon: Icon(
                    Icons.emoji_events_outlined,
                    color: context.colors.glowToolTrophies,
                  ),
                  iconGradient: context.colors.gradientToolTrophies,
                  onPressed: onTrophiesTap,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServiceToolButton extends StatelessWidget {
  final String text;
  final String title;
  final Icon icon;
  final Gradient iconGradient;
  final VoidCallback? onPressed;
  const _ServiceToolButton({
    required this.text,
    required this.title,
    required this.icon,
    required this.iconGradient,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.colors.bgCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 3,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: iconGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: icon,
            ),
            const SizedBox(height: 7),
            Text(
              text,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
