import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/default_city.dart' show defaultCity;
import 'core/presentation/bloc/app_startup_cubit.dart';
import 'core/presentation/screens/startup_error_screen.dart';
import 'core/presentation/screens/startup_splash_screen.dart';
import 'core/router/app_router.dart';
import 'core/settings/app_settings_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/location/presentation/bloc/location_cubit.dart';
import 'l10n/app_localizations.dart';

class FishAssistantApp extends StatelessWidget {
  const FishAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = GetIt.instance<AppSettingsController>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetIt.instance<AppStartupCubit>()..init()),
        BlocProvider(
          create: (_) =>
              GetIt.instance<LocationCubit>()..init(defaultCity: defaultCity),
        ),
      ],
      child: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => MaterialApp.router(
          onGenerateTitle: (context) => context.translations.appName,
          locale: settings.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          routerConfig: appRouter,
          debugShowCheckedModeBanner: false,
          builder: (context, child) =>
              BlocBuilder<AppStartupCubit, AppStartupState>(
                builder: (context, state) => switch (state) {
                  StartupInProgress() => const StartupSplashScreen(),
                  StartupReady() => child!,
                  final StartupFailed f => StartupErrorScreen(failure: f),
                },
              ),
        ),
      ),
    );
  }
}
