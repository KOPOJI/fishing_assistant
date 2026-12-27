import 'package:fishing_assistant/features/fish_catalog/routes.dart';
import 'package:fishing_assistant/features/home/presentation/routes.dart';
import 'package:fishing_assistant/features/recognition/presentation/routes.dart';
import 'package:go_router/go_router.dart';

abstract class AppRoutes {
  static const home = '/';
  static const recognition = '/recognition';
  static const recognitionHistory = '/recognition-history';
  static const spawning = '/spawning';
  static const weightCalc = '/weightCalc';
  static const species = '/species';
  static const speciesDetail = '/species/:fishId';
  static const trophies = '/trophies';

  static String speciesDetailPath(int fishId) => '/species/$fishId';
}

final appRouter = GoRouter(
  initialLocation: HomeRoutes.path,
  routes: [
    ...HomeRoutes.routes,
    ...RecognitionRoutes.routes,
    ...FishCatalogRoutes.routes,
  ],
);
