sealed class Failure {
  const Failure(this.message);

  /// Техническое сообщение для логов и отладки
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Модель не загрузилась или её контракт не совпал с ожидаемым.
/// Фатально: приложение не должно стартовать, иначе будет врать молча.
final class ModelFailure extends Failure {
  const ModelFailure(super.message);
}

/// Справочник видов не прочитался или не покрывает классы модели.
final class CatalogFailure extends Failure {
  const CatalogFailure(super.message);
}

/// Изображение не декодировалось: битый файл, HEIC без поддержки, пустые байты.
final class ImageFailure extends Failure {
  const ImageFailure(super.message);
}

/// Некорректный пользовательский ввод (длина рыбы вне разумных границ).
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Сбой во время инференса.
final class InferenceFailure extends Failure {
  const InferenceFailure(super.message);
}

/// Пользователь закрыл камеру или галерею, ничего не выбрав.
final class CancelledByUser extends Failure {
  const CancelledByUser() : super('Canceled by user');
}

final class NetworkError extends Failure {
  const NetworkError(super.message);
}

final class ExternalServiceError extends Failure {
  const ExternalServiceError(super.message);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

final class FileWriteFailure extends Failure {
  const FileWriteFailure(super.message);
}

sealed class Result<T> {
  const Result();

  bool get isSuccess => this is SuccessResult<T>;
  bool get isFailure => this is FailureResult<T>;

  T? get valueOrNull => switch (this) {
    SuccessResult(:final value) => value,
    FailureResult() => null,
  };

  Failure? get failureOrNull => switch (this) {
    SuccessResult() => null,
    FailureResult(:final failure) => failure,
  };
}

final class SuccessResult<T> extends Result<T> {
  final T value;
  const SuccessResult(this.value);
}

final class FailureResult<T> extends Result<T> {
  final Failure failure;
  const FailureResult(this.failure);
}
