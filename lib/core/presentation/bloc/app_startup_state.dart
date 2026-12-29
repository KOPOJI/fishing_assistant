part of 'app_startup_cubit.dart';

sealed class AppStartupState {
  const AppStartupState();
}

class StartupInProgress extends AppStartupState {
  const StartupInProgress();
}

class StartupReady extends AppStartupState {
  const StartupReady({this.mlFailure});
  final String? mlFailure; // некритичный фейл — покажем в фиче распознавания
}

class StartupFailed extends AppStartupState {
  const StartupFailed({required this.reason, this.showRetry = false});
  final String reason;
  final bool
  showRetry; // true — если битый ассет (обновите приложение), false — если БД (можно ретраить)
}
