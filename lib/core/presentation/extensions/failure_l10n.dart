import 'package:flutter/widgets.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';

extension FailureL10n on Failure {
  String toUserMessage(BuildContext context) => switch (this) {
    ModelFailure() => context.translations.failureModel,
    CatalogFailure() => context.translations.failureCatalog,
    ImageFailure() => context.translations.failureImage,
    ValidationFailure() => context.translations.failureValidation,
    InferenceFailure() => context.translations.failureInference,
    CancelledByUser() => context.translations.failureCancelled,
    NetworkError() => context.translations.failureNetwork,
    ExternalServiceError() => context.translations.failureExternalService,
    NotFoundFailure() => context.translations.failureNotFound,
    DatabaseFailure() => context.translations.failureDatabase,
    FileWriteFailure() => context.translations.failureFileWrite,
  };
}
