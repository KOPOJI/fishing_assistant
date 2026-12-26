import 'package:fishing_assistant/core/di/injection.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/ensure_catalog_seeded_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/default_city.dart';
import 'core/settings/app_settings_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/location/presentation/bloc/location_cubit.dart';
import 'features/recognition/domain/usecases/initialize_ml_usecase.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();

  //сидим БД сначала
  final seeded = await sl<EnsureCatalogSeededUseCase>()();
  if (seeded case FailureResult(:final failure)) {
    debugPrint('Catalog seed failed: ${failure.message}');
  }
  // сразу прогреваем модельку, с пылу с жару
  final initUseCase = sl<InitializeMlUseCase>();
  await initUseCase();

  runApp(const FishAssistantApp());
}

class FishAssistantApp extends StatelessWidget {
  const FishAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = sl<AppSettingsController>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<LocationCubit>()..init(defaultCity: defaultCity),
        ),
      ],
      child: ListenableBuilder(
        // Слушаем оба нотифаера одновременно
        listenable: settings,
        builder: (context, _) {
          return MaterialApp.router(
            title: 'Fishing Assistant',
            locale: settings.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
            routerConfig: appRouter,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
