import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/fishing_assistant_app_bar.dart';
import 'package:fishing_assistant/core/widgets/preloader.dart';
import 'package:fishing_assistant/core/widgets/preview_image_big.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/fish_summary.dart';
import '../bloc/fish_list_cubit.dart';

class FishListScreen extends StatelessWidget {
  const FishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FishListCubit, FishListState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          appBar: const FishingAssistantAppBar(),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: switch (state) {
                FishListInitial() => throw UnimplementedError('111'),
                FishListLoading() => const Preloader(),
                FishListLoaded(:final items, :final filteredItems) =>
                  _SuccessView(
                    key: const ValueKey('success'),
                    items: filteredItems ?? items,
                  ),
                FishListFailure() => throw UnimplementedError('333'),
              },
            ),
          ),
        );
      },
    );
  }
}

class _SuccessView extends StatelessWidget {
  final List<FishSummary> items;
  const _SuccessView({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final isRu = Localizations.localeOf(context).languageCode == 'ru';
    return Column(
      spacing: 4,
      children: [
        Center(
          child: Text(
            context.translations.fishSpeciesGuideTitle,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(height: 10),
        FishSearchField(
          hintText: context.translations.filterFishSearchInitial,
          onChanged: (String query) =>
              context.read<FishListCubit>().search(query),
        ),
        const SizedBox(height: 10),
        if (items.isEmpty)
          EmptySearchView(title: context.translations.fishSearchEmpty)
        else
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              itemBuilder: (context, index) {
                final fish = items[index];
                final title = isRu ? fish.ruName : fish.enName;
                final subtitle = fish.scientificName;

                return Card(
                  margin: EdgeInsets.zero,
                  color: context.colors.bgCard,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.speciesDetailPath(fish.id)),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox(
                              width: 76,
                              height: 76,
                              child: PreviewImageBig(
                                imagePath: fish.referenceImageUrl,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: context.colors.textPrimary,
                                  ),
                                ),
                                Text(
                                  subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    color: context.colors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: context.colors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class FishSearchField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String hintText;

  const FishSearchField({
    super.key,
    required this.onChanged,
    required this.hintText,
  });

  @override
  State<FishSearchField> createState() => _FishSearchFieldState();
}

class _FishSearchFieldState extends State<FishSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          widget.onChanged(value);
          setState(() {}); // Чтобы показать/скрыть крестик очистки
        },
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: _clear,
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: context.colors.borderControl),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: context.colors.borderControl),
          ),
        ),
      ),
    );
  }
}

class EmptySearchView extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onReset;

  const EmptySearchView({
    super.key,
    required this.title,
    this.subtitle,
    this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: context.colors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: context.colors.textPrimary,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: context.colors.textSecondary,
                ),
              ),
            ],
            if (onReset != null) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: onReset,
                child: const Text('Сбросить поиск'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
