import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/section_title.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish.dart';
import '../formatters/fish_formatter.dart';

class FishHabitats extends StatelessWidget {
  final Fish fish;
  const FishHabitats({super.key, required this.fish});

  @override
  Widget build(BuildContext context) {
    final formatter = FishFormatter(context.translations);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: context.translations.habitatsTitle),
        const SizedBox(height: 7),
        if (fish.habitat.description != null) ...[
          Text(
            fish.habitat.description!,
            style: TextStyle(
              color: context.colors.textPrimary.withValues(alpha: .8),
            ),
          ),
          const SizedBox(height: 7),
        ],
        if (fish.range.regions.isNotEmpty) ...[
          for (final region in fish.range.regions)
            Container(
              padding: const EdgeInsets.only(
                left: 0,
                right: 5,
                top: 6,
                bottom: 6,
              ),
              margin: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: context.colors.bgCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on,
                    color: context.colors.iconAccent,
                    size: 40,
                  ),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          region.name,
                          maxLines: 2,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            overflow: TextOverflow.clip,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${context.translations.abundanceLabel}: ${formatter.abundance(region.abundance)}',
                          style: TextStyle(
                            color: context.colors.textSecondary,
                            fontSize: 12.5,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 7),
        ],
      ],
    );
  }
}
