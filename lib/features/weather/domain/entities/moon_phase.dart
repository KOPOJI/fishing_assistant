import 'dart:math' as math;

enum MoonPhase {
  newMoon(emoji: '🌑', southernEmoji: '🌑'),
  waxingCrescent(emoji: '🌒', southernEmoji: '🌘'),
  firstQuarter(emoji: '🌓', southernEmoji: '🌗'),
  waxingGibbous(emoji: '🌔', southernEmoji: '🌖'),
  fullMoon(emoji: '🌕', southernEmoji: '🌕'),
  waningGibbous(emoji: '🌖', southernEmoji: '🌔'),
  thirdQuarter(emoji: '🌗', southernEmoji: '🌓'),
  waningCrescent(emoji: '🌘', southernEmoji: '🌒');

  const MoonPhase({
    required this.emoji,
    required this.southernEmoji,
  });

  final String emoji;
  final String southernEmoji;

  /// Средний синодический месяц в сутках
  static const double _synodicMonth = 29.530588853;

  /// Опорное новолуние: 6 января 2000 года, 18:14 UTC
  static final DateTime _knownNewMoon = DateTime.utc(2000, 1, 6, 18, 14);

  /// Определяет фазу Луны для переданной даты
  factory MoonPhase.fromDateTime(DateTime date) {
    final age = getMoonAge(date);
    final cycle = age / _synodicMonth;

    if (cycle < 0.025 || cycle >= 0.975) return MoonPhase.newMoon;
    if (cycle < 0.225) return MoonPhase.waxingCrescent;
    if (cycle < 0.275) return MoonPhase.firstQuarter;
    if (cycle < 0.475) return MoonPhase.waxingGibbous;
    if (cycle < 0.525) return MoonPhase.fullMoon;
    if (cycle < 0.725) return MoonPhase.waningGibbous;
    if (cycle < 0.775) return MoonPhase.thirdQuarter;
    return MoonPhase.waningCrescent;
  }

  /// Вычисляет возраст Луны в сутках (от 0.0 до 29.53)
  static double getMoonAge(DateTime date) {
    final diffInSeconds = date.toUtc().difference(_knownNewMoon).inSeconds;
    final diffInDays = diffInSeconds / Duration.secondsPerDay;
    final age = diffInDays % _synodicMonth;
    return age < 0 ? age + _synodicMonth : age;
  }

  /// Вычисляет процент освещённости диска (от 0.0 до 100.0)
  static double getIllumination(DateTime date) {
    final age = getMoonAge(date);
    final phaseAngle = (age / _synodicMonth) * 2 * math.pi;
    return ((1 - math.cos(phaseAngle)) / 2) * 100;
  }

  /// Возвращает эмодзи с учётом широты (Северное или Южное полушарие)
  String getEmoji({double latitude = 0.0}) {
    return latitude >= 0 ? emoji : southernEmoji;
  }

  /// Растёт ли Луна в этой фазе
  bool get isWaxing =>
      this == waxingCrescent || this == firstQuarter || this == waxingGibbous;

  /// Убывает ли Луна в этой фазе
  bool get isWaning =>
      this == waningGibbous || this == thirdQuarter || this == waningCrescent;

  /// Следующая фаза по циклу
  MoonPhase get next => MoonPhase.values[(index + 1) % MoonPhase.values.length];

  /// Предыдущая фаза по циклу
  MoonPhase get previous =>
      MoonPhase.values[(index - 1 + MoonPhase.values.length) % MoonPhase.values.length];
}
