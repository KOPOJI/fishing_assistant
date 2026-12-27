import 'dart:math' as math;

import 'package:fishing_assistant/features/fish_catalog/domain/entities/dictionary_item.dart';

import 'fish_enums.dart';
import 'localized_text.dart';
import 'value_ranges.dart';

/// Названия рыбы на разных языках.
final class FishNames {
  const FishNames({required this.labels, this.aliases = const {}});

  /// Основные названия: {'ru': 'Щука', 'en': 'Northern pike'}.
  final Map<String, String> labels;

  /// Народные прозвища и синонимы: {'ru': ['щурёнок', 'травянка']}.
  final Map<String, List<String>> aliases;

  String label(String lang, {required String fallback}) =>
      labels[lang] ?? labels['en'] ?? fallback;

  List<String> aliasesFor(String lang) => aliases[lang] ?? const [];
}

/// Научная классификация (отряд, семейство, род).
final class FishTaxonomy {
  const FishTaxonomy({this.order, this.family, this.familyLatin, this.genus});

  /// Отряд («Щукообразные»).
  final String? order;

  /// Семейство («Щуковые»).
  final String? family;

  /// Семейство на латыни для бейджа («Esocidae»).
  final String? familyLatin;

  /// Род на латыни («Esox»).
  final String? genus;
}

/// Описание рыбы и как её отличить.
final class FishDescription {
  const FishDescription({
    this.short,
    this.full,
    this.identificationFeatures = const LocalizedList.empty(),
    this.safetyNote,
  });

  /// Короткое описание (1–2 предложения для превью).
  final LocalizedText? short;

  /// Подробное описание рыбы.
  final LocalizedText? full;

  /// Приметы, по которым рыбу легко узнать (пятна, форма плавников и т.д.).
  final LocalizedList identificationFeatures;

  /// Предупреждение об опасности (ядовитая икра, острые шипы, колючки).
  final LocalizedText? safetyNote;
}

/// Охранный статус и правила рыбалки (запреты, нормы вылова).
final class FishConservation {
  const FishConservation({
    this.iucnStatus = IucnStatus.notEvaluated,
    this.protectionLevel = ProtectionLevel.none,
    this.isProtected = false,
    this.protectionNote,
    this.minCatchLengthCm,
    this.dailyBagLimitKg,
    this.dailyBagLimitCount,
    this.spawningBanMonths = const [],
    this.spawningBanNote,
    this.releaseAboveKg,
    this.regulationsUrl,
  });

  /// Международный охранный статус (Красная книга МСОП).
  final IucnStatus iucnStatus;

  /// Уровень защиты у нас (нет защиты, региональная Красная книга, КК РФ).
  final ProtectionLevel protectionLevel;

  /// Охраняется ли вид (да/нет).
  final bool isProtected;

  /// Текстовое пояснение про охрану (где и почему нельзя ловить).
  final LocalizedText? protectionNote;

  /// Минимальный разрешённый размер в см (меньше — отпускать).
  final int? minCatchLengthCm;

  /// Сколько кг можно забрать за сутки.
  final double? dailyBagLimitKg;

  /// Сколько штук можно забрать за сутки.
  final int? dailyBagLimitCount;

  /// Месяцы (1..12), когда действует нерестовый запрет.
  final List<int> spawningBanMonths;

  /// Примечание про нерестовый запрет (точные даты, разрешённые снасти).
  final LocalizedText? spawningBanNote;

  /// Вес в кг, крупнее которого рыбу нужно отпускать («отпускать всех крупнее 8 кг»).
  final double? releaseAboveKg;

  /// Ссылка на официальный закон/правила рыболовства.
  final String? regulationsUrl;

  bool get isFishingForbidden => protectionLevel.forbidsFishing;

  bool get hasRules =>
      minCatchLengthCm != null ||
      dailyBagLimitKg != null ||
      dailyBagLimitCount != null ||
      spawningBanMonths.isNotEmpty ||
      releaseAboveKg != null;
}

/// Где живёт рыба и какую воду любит.
final class FishHabitat {
  const FishHabitat({
    this.waterTypes = const [],
    this.depthM = emptyDoubleRange,
    this.bottomTypes = const [],
    this.description,
    this.flow,
    this.waterTempC = emptyDoubleRange,
    this.oxygenDemand,
  });

  /// Тип водоёма (река, озеро, пруд, море).
  final List<WaterType> waterTypes;

  /// Обычная глубина обитания в метрах (от и до).
  final ValueRange<double> depthM;

  /// Какое дно любит («песок», «галька», «ил», «ракушечник»).
  final List<DictionaryItem> bottomTypes;

  /// Описание любимых мест стоянки рыбы (коряги, камыш, ямы).
  final LocalizedText? description;

  /// Любит течение или стоячую воду.
  final FlowPreference? flow;

  /// Комфортная температура воды в градусах (°C).
  final ValueRange<double> waterTempC;

  /// Насколько рыбе важен кислород в воде (например, форель задыхается в тёплой воде, а карась — нет).
  final OxygenDemand? oxygenDemand;

  String get depthRangeText => depthM.join();
}

/// Присутствие вида в регионе — строка списка «Habitats» на макете.
final class RegionPresence {
  const RegionPresence({
    required this.name,
    this.code,
    this.abundance = Abundance.common,
    this.isNative = true,
  });

  /// Код субъекта РФ (77, 50, …). null — зарубежные регионы и бассейны.
  final int? code;

  /// «Московская область», «Бассейн Волги», «Ладожское озеро».
  final LocalizedText name;

  final Abundance abundance;

  /// false — интродукция/акклиматизация (бейдж «Introduced» на карте).
  final bool isNative;
}

/// География: где водится рыба.
final class FishRange {
  const FishRange({
    this.regions = const [],
    this.rfRegionCodes = const [],
    this.description,
    this.isVerified = false,
    this.isIntroduced = false,
    this.isInvasive = false,
    this.mapImageUrl,
  });

  /// Список стран и регионов, где встречается рыба.
  final List<RegionPresence> regions;

  /// Коды регионов России (77, 50, 26 и т.д.) для быстрого фильтра «что ловится рядом».
  final List<int> rfRegionCodes;

  /// Текстовое описание ареала («вся Европа и Сибирь»).
  final LocalizedText? description;

  /// Проверено ли специалистом (для галочки «Verified range» на карте).
  final bool isVerified;

  /// Завезённый вид (искусственно заселили в водоёмы).
  final bool isIntroduced;

  /// Вредный вид-захватчик (вытесняет местных рыб, как ротан).
  final bool isInvasive;

  /// Ссылка на картинку с картой обитания.
  final String? mapImageUrl;

  Iterable<RegionPresence> get nativeRegions =>
      regions.where((r) => r.isNative);
  Iterable<RegionPresence> get introducedRegions =>
      regions.where((r) => !r.isNative);
}

/// Образ жизни, повадки и чем питается.
final class FishHabits {
  const FishHabits({
    this.feeding,
    this.activityPeriods = const [],
    this.social,
    this.winter,
    this.migration,
    this.preyItems = const [],
    this.note,
  });

  /// Тип питания (хищник, мирная, всеядная).
  final FeedingBehavior? feeding;

  /// Когда активна (утро, день, вечер, ночь).
  final List<ActivityPeriod> activityPeriods;

  /// Живёт поодиночке или в стае.
  final SocialBehavior? social;

  /// Что делает зимой (активно плавает подо льдом или спит в ямах).
  final WinterBehavior? winter;

  /// Оседлая или уходит на дальние миграции (как лосось).
  final MigrationType? migration;

  /// Что конкретно ест («окунь», «плотва», «черви», «лягушки»).
  final List<DictionaryItem> preyItems;

  /// Доп. заметки о характере и повадках.
  final LocalizedText? note;

  bool get isEmpty =>
      feeding == null &&
      activityPeriods.isEmpty &&
      social == null &&
      winter == null &&
      migration == null;
}

/// Нерест (размножение).
final class FishSpawning {
  const FishSpawning({
    this.months = const [],
    this.tempC = emptyDoubleRange,
    this.tempLabel,
    this.substrate = const [],
    this.note,
  });

  /// В какие месяцы (1..12) нерестится.
  final List<int> months;

  /// При какой температуре воды (°C) начинается нерест.
  final ValueRange<double> tempC;

  /// Текстом про температуру, если нельзя записать просто цифрами.
  final String? tempLabel;

  /// На что мечет икру («прошлогодняя трава», «галька», «песок»).
  final List<DictionaryItem> substrate;

  /// Особенности нереста (например, «самец охраняет гнездо»).
  final LocalizedText? note;
}

/// Размеры, вес, возраст и рекорды рыбы.
final class FishBiology {
  const FishBiology({
    this.lengthCm = emptyIntRange,
    this.avgWeightKg = emptyDoubleRange,
    this.lifespanYears = emptyIntRange,
    this.maturityAgeYears,
    this.recordWeightKg,
    this.recordLengthCm,
    this.recordSource,
    this.trophyWeightKg,
  });

  /// Обычная длина взрослой рыбы в сантиметрах (от и до).
  final ValueRange<int> lengthCm;

  /// Обычный вес взрослой рыбы в килограммах (от и до).
  final ValueRange<double> avgWeightKg;

  /// Сколько лет живёт (от и до).
  final ValueRange<int> lifespanYears;

  /// Возраст в годах, когда рыба становится взрослой и начинает нереститься.
  final int? maturityAgeYears;

  /// Мировой/официальный рекорд веса (в кг).
  final double? recordWeightKg;

  /// Мировой/официальный рекорд длины (в см).
  final int? recordLengthCm;

  /// Где и кем пойман рекорд (источник, год, водоём).
  final String? recordSource;

  /// С какого веса (в кг) рыба считается трофеем («Трофей от 8 кг»).
  final double? trophyWeightKg;

  bool isTrophy(double weightKg) =>
      trophyWeightKg != null && weightKg >= trophyWeightKg!;

  String get lengthRangeText => lengthCm.join();
  String get maxLifespanYears => lifespanYears.join();
}

/// Как ловить: снасти, наживки и клёв.
final class FishAngling {
  const FishAngling({
    this.methods = const [],
    this.baits = const [],
    this.lures = const [],
    this.tips,
    this.proTips = const LocalizedList.empty(),
    this.bestMonths = const [],
    this.bestTimeOfDay = const [],
    this.depthM = emptyDoubleRange,
    this.biteTempC = emptyDoubleRange,
    this.difficulty,
    this.biteActivityByMonth = const [],
  });

  /// Способы ловли («спиннинг», «фидер», «поплавок»).
  final List<DictionaryItem> methods;

  /// Живые/натуральные наживки («червь», «живец», «опарыш», «кукуруза»).
  final List<DictionaryItem> baits;

  /// Искусственные приманки («воблер», «блесна», «силикон»).
  final List<DictionaryItem> lures;

  /// Простые советы, как поймать.
  final LocalizedText? tips;

  /// Секреты и фишки от опытных рыбаков.
  final LocalizedList proTips;

  /// Лучшие месяцы для рыбалки (1..12).
  final List<int> bestMonths;

  /// Лучшее время суток для клёва (утро, вечер и т.д.).
  final List<ActivityPeriod> bestTimeOfDay;

  /// На какой глубине её обычно ловят в метрах (может отличаться от глубины, где она просто живёт).
  final ValueRange<double> depthM;

  /// При какой температуре воды (°C) лучше всего клюёт.
  final ValueRange<double> biteTempC;

  /// Сложность поимки (легко для новичка или нужна сноровка).
  final FishingDifficulty? difficulty;

  /// График клёва по месяцам (12 цифр от 0 до 3: 0 — не клюёт, 3 — жор).
  final List<int> biteActivityByMonth;

  int? activityForMonth(int month) {
    if (biteActivityByMonth.length != 12) return null;
    if (month < 1 || month > 12) return null;
    return biteActivityByMonth[month - 1];
  }
}

/// Фотографии рыбы.
final class FishMedia {
  const FishMedia({
    this.referenceImageUrl,
    this.gallery = const [],
    this.habitatGallery = const [],
  });

  /// Главная картинка рыбы для обложки карточки.
  final String? referenceImageUrl;

  /// Остальные фото самой рыбы.
  final List<String> gallery;

  /// Фото водоёмов и мест, где она водится.
  final List<String> habitatGallery;
  List<String> get allImages => <String>[
    ?referenceImageUrl,
    ...gallery.where((e) => e != referenceImageUrl),
  ];
}

/// Формула расчёта веса рыбы по её длине: W(г) = a · L(см)^b.
final class LengthWeightModel {
  const LengthWeightModel({
    required this.coefficientA,
    required this.exponentB,
    this.lengthType = LengthMeasureType.total,
    this.source,
  });

  /// Коэффициент упитанности a для конкретного вида рыбы.
  final double coefficientA;

  /// Коэффициент пропорций b (обычно около 3).
  final double exponentB;

  /// Как мерили длину для этой формулы (с хвостом или без).
  final LengthMeasureType lengthType;

  /// Откуда взята формула (научная база, например FishBase).
  final String? source;

  /// Считает примерный вес в кг по длине в см.
  double estimateWeightKg(double lengthCm) {
    if (lengthCm <= 0) return 0;
    return coefficientA * math.pow(lengthCm, exponentB) / 1000;
  }
}

/// Похожий вид — карточка блока «Similar species».
final class ConfusableSpecies {
  const ConfusableSpecies({
    required this.code,
    required this.names,
    this.differenceNote,
    this.imageUrl,
  });
  final String code;
  final FishNames? names;

  /// Чем отличается: «у судака клыки и два спинных плавника».
  final LocalizedText? differenceNote;
  final String? imageUrl;
}
