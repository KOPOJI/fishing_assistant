import 'package:fishing_assistant/features/location/domain/entities/city.dart';
import 'package:fishing_assistant/features/location/presentation/bloc/location_cubit.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class CitySearchBottomSheet extends StatefulWidget {
  const CitySearchBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final locationCubit = context.read<LocationCubit>();
    locationCubit.clearSearch();

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colors.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider.value(
        value: locationCubit,
        child: const CitySearchBottomSheet(),
      ),
    );
  }

  @override
  State<CitySearchBottomSheet> createState() => _CitySearchBottomSheetState();
}

class _CitySearchBottomSheetState extends State<CitySearchBottomSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.65,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.iconSecondary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              style: TextStyle(color: c.textPrimary),
              onChanged: (value) {
                setState(() {}); // Обновляем кнопку очистки (крестик)
                context.read<LocationCubit>().onSearchChanged(value);
              },
              decoration: InputDecoration(
                hintText: context.translations.citySearchHint,
                hintStyle: TextStyle(color: c.iconSecondary),
                prefixIcon: Icon(Icons.search, color: c.iconSecondary),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close, color: c.iconSecondary),
                        onPressed: () {
                          _controller.clear();
                          setState(() {});
                          context.read<LocationCubit>().clearSearch();
                        },
                      )
                    : null,
                filled: true,
                fillColor: c.bgIconTile,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<LocationCubit, LocationState>(
                builder: (context, state) {
                  return switch (state) {
                    LocationSearchLoading() => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    LocationSearchFailure(:final message) => Center(
                      child: Text(
                        message,
                        style: TextStyle(color: c.textPrimary),
                      ),
                    ),
                    LocationSearchLoaded(:final results) => _CitiesList(
                      cities: results,
                      isSearchMode: true,
                    ),
                    LocationInitial(:final recentCities) => _CitiesList(
                      cities: recentCities,
                      isSearchMode: false,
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

class _CitiesList extends StatelessWidget {
  final List<City> cities;
  final bool isSearchMode;

  const _CitiesList({required this.cities, required this.isSearchMode});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    if (cities.isEmpty) {
      return Center(
        child: Text(
          isSearchMode
              ? context.translations.citySearchEmpty
              : context.translations.citySearchInitial,
          style: TextStyle(color: c.iconSecondary),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isSearchMode)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              context.translations.citySearchRecent,
              style: context.typo.caption.copyWith(
                color: c.iconSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        Expanded(
          child: ListView.separated(
            itemCount: cities.length,
            separatorBuilder: (_, _) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              final city = cities[index];
              final subtitle = [
                if (city.admin1 != null) city.admin1!,
                city.countryCode,
              ].join(', ');

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: Icon(
                  isSearchMode ? Icons.location_on_outlined : Icons.history,
                  color: c.iconAccent,
                ),
                title: Text(
                  city.name,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: subtitle.isNotEmpty
                    ? Text(
                        subtitle,
                        style: context.typo.caption.copyWith(
                          color: c.iconSecondary,
                        ),
                      )
                    : null,
                trailing: !isSearchMode
                    ? IconButton(
                        icon: Icon(
                          Icons.close,
                          size: 18,
                          color: c.iconSecondary,
                        ),
                        onPressed: () =>
                            context.read<LocationCubit>().removeRecent(city.id),
                      )
                    : null,
                onTap: () async {
                  await context.read<LocationCubit>().selectCity(city);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
