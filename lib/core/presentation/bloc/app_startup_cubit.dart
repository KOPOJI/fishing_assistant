import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/ensure_catalog_seeded_usecase.dart';
import 'package:fishing_assistant/features/recognition/domain/entities/manifest.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/initialize_ml_usecase.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_startup_state.dart';

final class AppStartupCubit extends Cubit<AppStartupState> {
  final EnsureCatalogSeededUseCase _seed;
  final InitializeMlUseCase _initMl;

  AppStartupCubit(this._seed, this._initMl) : super(const StartupInProgress());

  Future<void> init() async {
    emit(const StartupInProgress());

    //сидим БД сначала
    final seeded = await _seed();
    if (seeded case FailureResult(:final failure)) {
      debugPrint('Catalog seed failed: ${failure.message}');
      emit(
        StartupFailed(
          reason: failure.message,
          showRetry:
              failure is! CatalogFailure, // битый ассет ретраем не лечится
        ),
      );
      return;
    }

    // сразу прогреваем модельку, с пылу с жару
    String? mlFailure;
    final ml = await _initMl();
    switch (ml) {
      case SuccessResult<Manifest>():
        debugPrint('The TFLite model is ready');
      case FailureResult<Manifest>(:final failure):
        mlFailure = failure.message;
        debugPrint(mlFailure);
    }

    emit(StartupReady(mlFailure: mlFailure));
  }
}
