import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/features/home/presentation/screens/home_screen.dart';
import 'package:fishing_assistant/features/weather/presentation/bloc/weather_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class HomeRoutes {
  static const path = AppRoutes.home;

  static List<RouteBase> get routes => [
    GoRoute(
      path: path,
      builder: (_, _) => BlocProvider(
        create: (_) => GetIt.instance<WeatherCubit>()..load(503550),
        child: const HomeScreen(),
      ),
    ),
  ];
}
