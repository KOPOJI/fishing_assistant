import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_detail_cubit.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_list_cubit.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/screens/fish_list_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'presentation/screens/fish_detail_screen.dart';

class FishCatalogRoutes {
  static const path = AppRoutes.species;

  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.species,
      builder: (context, GoRouterState state) => BlocProvider(
        create: (_) => GetIt.instance<FishListCubit>()..load(),
        child: const FishListScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.speciesDetail,
      redirect: (context, state) {
        final fishId = int.tryParse(state.pathParameters['fishId'] ?? '');

        if (fishId == null) return AppRoutes.home;
        return null;
      },
      builder: (context, GoRouterState state) => BlocProvider(
        create: (_) =>
            GetIt.instance<FishDetailCubit>()
              ..loadById(int.parse(state.pathParameters['fishId'] ?? '')),
        child: const FishDetailScreen(),
      ),
    ),
  ];
}
