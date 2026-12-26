import 'dart:math' show Random;
import '../../domain/entities/recognition_result.dart';

class FishJoke {
  final String title;
  final String subtitle;
  const FishJoke(this.title, this.subtitle);
}

abstract final class FishJokeHelper {
  static List<FishJoke> _getJokes(dynamic translations) => [
    // Про рыбалку и улов
    FishJoke(translations.joke1Title, translations.joke1Subtitle),
    FishJoke(translations.joke2Title, translations.joke2Subtitle),
    FishJoke(translations.joke3Title, translations.joke3Subtitle),
    FishJoke(translations.joke4Title, translations.joke4Subtitle),
    FishJoke(translations.joke5Title, translations.joke5Subtitle),
    FishJoke(translations.joke6Title, translations.joke6Subtitle),
    FishJoke(translations.joke7Title, translations.joke7Subtitle),

    // Про ИИ и ихтиологов
    FishJoke(translations.joke11Title, translations.joke11Subtitle),
    FishJoke(translations.joke12Title, translations.joke12Subtitle),
    FishJoke(translations.joke13Title, translations.joke13Subtitle),
    FishJoke(translations.joke14Title, translations.joke14Subtitle),
    FishJoke(translations.joke15Title, translations.joke15Subtitle),
    FishJoke(translations.joke16Title, translations.joke16Subtitle),
    FishJoke(translations.joke17Title, translations.joke17Subtitle),
    FishJoke(translations.joke18Title, translations.joke18Subtitle),

    // Короткие и едкие
    FishJoke(translations.joke19Title, translations.joke19Subtitle),
    FishJoke(translations.joke20Title, translations.joke20Subtitle),
    FishJoke(translations.joke21Title, translations.joke21Subtitle),
    FishJoke(translations.joke22Title, translations.joke22Subtitle),
  ];

  /// Возвращает стабильную шутку для конкретного скана (по id из БД)
  static FishJoke forResult(dynamic translations, RecognitionResult result) {
    final jokes = _getJokes(translations);
    // Используем result.id (если сохранён в БД), иначе identityHashCode
    final seed = result.id ?? identityHashCode(result);
    return jokes[Random(seed).nextInt(jokes.length)];
  }
}
