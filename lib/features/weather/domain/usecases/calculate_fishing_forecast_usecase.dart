enum FishingVerdict { poor, average, good, excellent }

class FishingForecast {
  final int score;
  final FishingVerdict verdict;
  final List<String> factors;

  FishingForecast({
    required this.score,
    required this.verdict,
    required this.factors,
  });
}

class CalculateFishingForecastUseCase {
  FishingForecast call({
    required int pressureMmHg,
    required double tempC,
    required double windMs,
    required String moonPhaseRaw,
    required String conditionText,
    int? pressure3HoursAgo,
  }) {
    int score = 50;
    final List<String> factors = [];

    // 1. Оценка давления
    if (pressureMmHg >= 745 && pressureMmHg <= 755) {
      score += 20;
      factors.add('Оптимальное давление ($pressureMmHg мм рт. ст.)');
    } else if (pressureMmHg < 735 || pressureMmHg > 765) {
      score -= 20;
      factors.add('Неблагоприятное давление ($pressureMmHg мм рт. ст.)');
    }

    // Проверка скачка давления (если передали историю за 3 часа)
    if (pressure3HoursAgo != null) {
      final diff = (pressureMmHg - pressure3HoursAgo).abs();
      if (diff >= 3) {
        score -= 15;
        factors.add('Резкий перепад давления за последние 3 часа');
      }
    }

    // 2. Фаза луны
    if ([
      'New Moon',
      'Waxing Crescent',
      'First Quarter',
    ].contains(moonPhaseRaw)) {
      score += 15;
      factors.add('Благоприятная фаза луны');
    } else if (moonPhaseRaw == 'Full Moon') {
      score -= 15;
      factors.add('Полнолуние снижает активность клева');
    }

    // 3. Ветер
    if (windMs >= 1.0 && windMs <= 4.5) {
      score += 10;
      factors.add('Легкий ветер обогащает воду кислородом');
    } else if (windMs > 8.0) {
      score -= 15;
      factors.add('Сильный ветер мешает ловле');
    }

    // 4. Погодные условия
    final lowerCond = conditionText.toLowerCase();
    if (lowerCond.contains('пасмурно') || lowerCond.contains('облачно')) {
      score += 10;
      factors.add('Облачность комфортна для рыбы');
    } else if (lowerCond.contains('гроза') || lowerCond.contains('ливень')) {
      score -= 15;
      factors.add('Штормовая погода');
    }

    // Ограничиваем диапазон 0..100
    final finalScore = score.clamp(0, 100);

    return FishingForecast(
      score: finalScore,
      verdict: _getVerdict(finalScore),
      factors: factors,
    );
  }

  FishingVerdict _getVerdict(int score) {
    if (score >= 80) return FishingVerdict.excellent;
    if (score >= 60) return FishingVerdict.good;
    if (score >= 40) return FishingVerdict.average;
    return FishingVerdict.poor;
  }
}
