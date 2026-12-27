import 'package:dio/dio.dart';
import 'package:fishing_assistant/core/database/app_database.dart';
import 'package:fishing_assistant/features/fish_catalog/data/repositories/fishes_catalog_repository_impl.dart';
import 'package:fishing_assistant/features/fish_catalog/data/repositories/image_storage_repository_impl.dart';
import 'package:fishing_assistant/features/fish_catalog/data/seed/fish_catalog_seeder.dart';
import 'package:fishing_assistant/features/fish_catalog/data/sources/local/fish_local_data_source.dart';
import 'package:fishing_assistant/features/fish_catalog/data/sources/local/fish_local_data_source_impl.dart';
import 'package:fishing_assistant/features/fish_catalog/data/sources/local/fish_seed_local_data_source.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/catalog_repository.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/repositories/image_storage_repository.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/ensure_catalog_seeded_usecase.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fish_by_code_usecase.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fish_by_id_usecase.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fish_summaries_usecase.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fishes_short_list_usecase.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_detail_cubit.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_list_cubit.dart';
import 'package:fishing_assistant/features/fish_catalog/presentation/bloc/fish_picker_cubit.dart';
import 'package:fishing_assistant/features/location/data/repositories/open_meteo_location_repository_impl.dart';
import 'package:fishing_assistant/features/location/domain/repositories/location_repository.dart';
import 'package:fishing_assistant/features/location/domain/usecases/manage_recent_cities_usecase.dart';
import 'package:fishing_assistant/features/location/domain/usecases/search_cities_usecase.dart';
import 'package:fishing_assistant/features/location/presentation/bloc/location_cubit.dart';
import 'package:fishing_assistant/features/recognition/data/repositories/manifest_repository_impl.dart';
import 'package:fishing_assistant/features/recognition/data/repositories/ml_repository_impl.dart';
import 'package:fishing_assistant/features/recognition/data/repositories/recognition_result_repository_impl.dart';
import 'package:fishing_assistant/features/recognition/data/sources/local/recognition_result_local_data_source.dart';
import 'package:fishing_assistant/features/recognition/data/sources/local/recognition_result_local_data_source_impl.dart';
import 'package:fishing_assistant/features/recognition/domain/repositories/manifest_repository.dart';
import 'package:fishing_assistant/features/recognition/domain/repositories/ml_repository.dart';
import 'package:fishing_assistant/features/recognition/domain/repositories/recognition_result_repository.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/delete_recognition_result_use_case.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/initialize_ml_usecase.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/recognize_fish_usecase.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/update_recognition_result_choice_use_case.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/watch_recent_recognitions_usecase.dart';
import 'package:fishing_assistant/features/recognition/presentation/bloc/recognition_cubit.dart';
import 'package:fishing_assistant/features/recognition/presentation/bloc/recognition_history_cubit.dart';
import 'package:fishing_assistant/features/weather/data/repositories/open_meteo_weather_repository_impl.dart';
import 'package:fishing_assistant/features/weather/domain/repositories/weather_repository.dart';
import 'package:fishing_assistant/features/weather/domain/usecases/calculate_bite_forecast.dart';
import 'package:fishing_assistant/features/weather/domain/usecases/calculate_fishing_forecast_usecase.dart';
import 'package:fishing_assistant/features/weather/domain/usecases/get_today_weather_usecase.dart';
import 'package:fishing_assistant/features/weather/presentation/bloc/weather_cubit.dart';
import 'package:fishing_assistant/core/manifest/manifest_local_data_source.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../settings/app_settings_controller.dart';

final sl = GetIt.instance;

/// Геометрия подготовки кадра для классификатора.
///
/// Единственный источник истины на стороне клиента. Значения обязаны
/// совпадать с прогоном `fishcrop`, которым собиралась обучающая выборка:
///
///   fishcrop --margin 0.08 --max-crop-aspect 2.0
///            --min-area 0.008 --max-area 0.97
///
/// Расхождение здесь не проявляется ни в логах, ни в метриках обучения —
/// приложение просто работает хуже, чем artifacts/evaluation.json.
/// Проверяется тестом test/crop_geometry_test.dart против golden-файла,
/// снятого с Python-реализации.
const _cropGeometry = CropGeometryConfig(
  expandMargin: 0.08,
  maxCropAspect: 2.0,
  minBoxAreaRatio: 0.008,
  maxBoxAreaRatio: 0.97,
  fallbackFraction: 0.85,
  minCropSidePx: 160,
);

/// Усреднение предсказания с горизонтально отражённым входом.
///
/// Удваивает время инференса, а выигрыш неочевиден: модель обучалась
/// с RandomFlip("horizontal") и уже инвариантна к отражению. Решение
/// принимается по выводу `python -m tools.measure_tta`: если
/// «исправлено ≤ сломано», значение надо сменить на false.
const _flipTta = true;

/// Регистрация зависимостей.
///
/// Асинхронный, потому что SharedPreferences и зависящий от него
/// AppSettingsController готовы не сразу. Вызывающая сторона обязана
/// дождаться завершения до runApp, иначе первое обращение к настройкам
/// бросит StateError.
Future<void> setupDependencies() async {
  // Core/Database
  sl.registerLazySingleton<AppDatabase>(
    () => AppDatabase(),
  );

  setupDataSources();
  setupRepositories();
  setupUseCases();
  setupBloc();
  setupUtils();

  // Порядок вызовов выше значения не имеет: все регистрации, кроме
  // асинхронных, ленивые и разрешаются при первом обращении. А вот
  // дождаться асинхронных нужно явно.
  await sl.allReady();
}

void setupDataSources() {
  sl.registerLazySingleton<ManifestLocalDataSource>(
    () => ManifestLocalDataSource(),
  );
  sl.registerLazySingleton<FishLocalDataSource>(
    () => FishLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<FishSeedLocalDataSource>(
        () => const FishSeedLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<RecognitionResultLocalDataSource>(
    () => RecognitionResultLocalDataSourceImpl(sl()),
  );
}

void setupRepositories() {
  sl.registerLazySingleton<ManifestRepository>(
    () => ManifestRepositoryImpl(sl()),
  );

  // Пороги уверенности здесь не задаются намеренно: они приходят из
  // recommended_thresholds манифеста при initialize() и принадлежат
  // конкретной модели. Зашитые в контейнер значения устаревали бы
  // при каждом переобучении, причём незаметно.
  sl.registerLazySingleton<MlRepository>(
    () => MlRepositoryImpl(
      geometry: _cropGeometry,
      flipTta: _flipTta,
      logger: kDebugMode ? debugPrint : null,
    ),
    // Репозиторий держит нативный интерпретатор TFLite, изолят и
    // ObjectDetector — всё вне управления GC. Без dispose они переживут
    // sl.reset() и утекут: в тестах это проявляется как падение процесса
    // на втором прогоне.
    dispose: (repository) => repository.dispose(),
  );

  sl.registerLazySingleton<ImageStorageRepository>(
    () => ImageStorageRepositoryImpl(),
  );
  sl.registerLazySingleton<FishCatalogSeeder>(
        () => FishCatalogSeeder(sl(), sl()),
  );
  sl.registerLazySingleton<CatalogRepository>(
        () => FishesCatalogRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<RecognitionResultRepository>(
    () => RecognitionResultRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<WeatherRepository>(
    () => OpenMeteoWeatherRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<LocationRepository>(
    () => OpenMeteoLocationRepositoryImpl(sl(), sl(), sl()),
  );
}

void setupUseCases() {
  sl.registerLazySingleton<InitializeMlUseCase>(
    () => InitializeMlUseCase(
      manifestRepository: sl(),
      catalogRepository: sl(),
      mlRepository: sl(),
    ),
  );
  sl.registerLazySingleton<RecognizeFishUseCase>(
    () => RecognizeFishUseCase(
      mlRepository: sl(),
      catalogRepository: sl(),
      imageStorageRepository: sl(),
      recognitionResultRepository: sl(),
    ),
  );
  sl.registerLazySingleton<WatchRecentRecognitionsUseCase>(
    () => WatchRecentRecognitionsUseCase(sl()),
  );
  sl.registerLazySingleton<UpdateRecognitionResultChoiceUseCase>(
    () => UpdateRecognitionResultChoiceUseCase(sl()),
  );
  sl.registerLazySingleton<DeleteRecognitionResultUseCase>(
    () => DeleteRecognitionResultUseCase(sl()),
  );
  sl.registerLazySingleton(() => EnsureCatalogSeededUseCase(sl()));
  sl.registerLazySingleton(() => GetFishSummariesUseCase(sl()));
  sl.registerLazySingleton<GetFishesShortListUseCase>(
    () => GetFishesShortListUseCase(sl()),
  );
  sl.registerLazySingleton<GetFishByIdUseCase>(
    () => GetFishByIdUseCase(catalogRepository: sl()),
  );
  sl.registerLazySingleton<GetFishByCodeUseCase>(
    () => GetFishByCodeUseCase(catalogRepository: sl()),
  );
  sl.registerLazySingleton<CalculateBiteForecast>(
    () => CalculateBiteForecast(),
  );
  sl.registerLazySingleton<CalculateFishingForecastUseCase>(
    () => CalculateFishingForecastUseCase(),
  );
  sl.registerLazySingleton<GetTodayWeatherUseCase>(
    () => GetTodayWeatherUseCase(sl(), sl()),
  );
  sl.registerLazySingleton<SearchCitiesUseCase>(
    () => SearchCitiesUseCase(sl()),
  );
  sl.registerLazySingleton<GetRecentCitiesUseCase>(
    () => GetRecentCitiesUseCase(sl()),
  );
  sl.registerLazySingleton<SelectCityUseCase>(() => SelectCityUseCase(sl()));
  sl.registerLazySingleton<RemoveRecentCityUseCase>(
    () => RemoveRecentCityUseCase(sl()),
  );
}

void setupBloc() {
  sl.registerFactory(
    () => RecognitionCubit(
      recognizeFishUseCase: sl(),
      imagePicker: sl(),
      updateRecognitionResultChoiceUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => RecognitionHistoryCubit(
      watchRecentRecognitionsUseCase: sl(),
      deleteRecognitionResultUseCase: sl(),
    ),
  );
  sl.registerFactory(() => FishPickerCubit(sl()));
  sl.registerFactory(() => FishListCubit(sl()));
  sl.registerFactory(() => FishDetailCubit(sl()));
  sl.registerFactory(
    () =>
        WeatherCubit(getTodayWeatherUseCase: sl(), calculateBiteForecast: sl()),
  );
  sl.registerFactory(
    () => LocationCubit(
      getRecentCities: sl(),
      removeRecentCity: sl(),
      searchCities: sl(),
      selectCity: sl(),
    ),
  );
}

void setupUtils() {
  sl.registerLazySingleton(() => ImagePicker());
  sl.registerLazySingleton(
    () => Dio(),
    dispose: (dio) => dio.close(force: true),
  );

  sl.registerSingletonAsync<SharedPreferencesWithCache>(
    () => SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    ),
  );

  sl.registerSingletonWithDependencies<AppSettingsController>(
    () => AppSettingsController(sl<SharedPreferencesWithCache>()),
    dependsOn: [SharedPreferencesWithCache],
  );
}
