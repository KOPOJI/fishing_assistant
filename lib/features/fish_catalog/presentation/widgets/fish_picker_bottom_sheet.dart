import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/preloader.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entities/fish_summary.dart';
import '../bloc/fish_picker_cubit.dart';

class FishPickerBottomSheet extends StatefulWidget {
  final ValueChanged<FishSummary> onSelectFromCatalog;
  final ValueChanged<String>? onSaveCustomLabel;
  final String? title;
  final String? searchHint;

  const FishPickerBottomSheet({
    super.key,
    required this.onSelectFromCatalog,
    this.onSaveCustomLabel,
    this.title,
    this.searchHint,
  });

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<FishSummary> onSelectFromCatalog,
    ValueChanged<String>? onSaveCustomLabel,
    String? title,
    String? searchHint,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider(
        create: (_) => GetIt.instance<FishPickerCubit>(),
        child: FishPickerBottomSheet(
          onSelectFromCatalog: onSelectFromCatalog,
          onSaveCustomLabel: onSaveCustomLabel,
          title: title,
          searchHint: searchHint,
        ),
      ),
    );
  }

  @override
  State<FishPickerBottomSheet> createState() => _FishPickerBottomSheetState();
}

class _FishPickerBottomSheetState extends State<FishPickerBottomSheet> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRu = Localizations.localeOf(context).languageCode == 'ru';
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.65,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.colors.borderControl,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              widget.title ?? context.translations.specifyFishSpecies,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: (val) => context.read<FishPickerCubit>().search(val),
              decoration: InputDecoration(
                hintText:
                   widget.searchHint ?? context.translations.searchFishHint,
                hintStyle: const TextStyle(fontSize: 14),
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: ValueListenableBuilder(
                  valueListenable: _searchController,
                  builder: (_, value, _) => value.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            context.read<FishPickerCubit>().search('');
                          },
                        ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<FishPickerCubit, FishPickerState>(
                builder: (context, state) {
                  return switch (state) {
                    FishPickerLoading() => const Center(child: Preloader()),
                    FishPickerFailure(:final message) => Center(
                      child: Text(message),
                    ),
                    FishPickerLoaded(:final filteredFishes, :final query) =>
                      ListView(
                        children: [
                          // Кнопка сохранения своего текста, если пользователь что-то ввёл
                          if (widget.onSaveCustomLabel != null &&
                              query.trim().isNotEmpty)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: context.colors.bgIconTile,
                                child: Icon(
                                  Icons.edit_note_rounded,
                                  color: context.colors.iconAccent,
                                ),
                              ),
                              title: Text(
                                context.translations.saveCustomFish(
                                  query.trim(),
                                ),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                context.translations.customFishSubtitle,
                              ),
                              onTap: () {
                                Navigator.of(context).pop();
                                widget.onSaveCustomLabel!(query.trim());
                              },
                            ),
                          for (final fish in filteredFishes)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                isRu
                                    ? (fish.names.labels['ru'] ?? fish.code)
                                    : (fish.names.labels['en'] ?? fish.code),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                fish.scientificName,
                                style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontSize: 12,
                                  color: context.colors.textSecondary,
                                ),
                              ),
                              trailing: const Icon(
                                Icons.chevron_right_rounded,
                                size: 18,
                              ),
                              onTap: () {
                                Navigator.of(context).pop();
                                widget.onSelectFromCatalog(fish);
                              },
                            ),
                        ],
                      ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
