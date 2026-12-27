/// Весь файл seeds.json целиком: словари + профили рыб.
final class SeedBundleDto {
  const SeedBundleDto({
    required this.dictionaries,
    required this.profiles,
  });

  /// Структура: {'baits': {'bloodworm': DictEntrySeedDto(...)}, 'methods': {...}}
  final Map<String, Map<String, DictionaryEntrySeedDto>> dictionaries;
  final List<SpeciesSeedDto> profiles;

  factory SeedBundleDto.fromJson(Map<String, dynamic> json) {
    final rawDictionaries = _obj(json['dictionaries']);
    final parsedDictionaries = <String, Map<String, DictionaryEntrySeedDto>>{};

    for (final category in rawDictionaries.entries) {
      final itemsMap = _obj(category.value);
      parsedDictionaries[category.key] = {
        for (final item in itemsMap.entries)
          if (item.value is Map<String, dynamic>)
            item.key: DictionaryEntrySeedDto.fromJson(
              item.key,
              item.value as Map<String, dynamic>,
            ),
      };
    }

    final rawProfiles = (json['profiles'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>();

    return SeedBundleDto(
      dictionaries: parsedDictionaries,
      profiles: [for (final p in rawProfiles) SpeciesSeedDto.fromJson(p)],
    );
  }
}

/// Один элемент словаря (например, одна наживка или способ ловли).
final class DictionaryEntrySeedDto {
  const DictionaryEntrySeedDto({
    required this.code,
    required this.labels,
    this.icon,
  });

  final String code;
  final Map<String, String> labels;
  final String? icon;

  factory DictionaryEntrySeedDto.fromJson(String code, Map<String, dynamic> json) {
    return DictionaryEntrySeedDto(
      code: code,
      labels: _i18nText(json['label']),
      icon: json['icon'] as String?,
    );
  }
}


final class SpeciesSeedDto {
  const SpeciesSeedDto({
    required this.id,
    required this.scientificName,
    required this.russianName,
    required this.englishName,
    required this.namesI18n,
    required this.alternativeNames,
    required this.aliasesI18n,
    required this.family,
    required this.taxonomy,
    required this.waterSalinity,
    required this.dietType,
    required this.iucnStatus,
    required this.popularity,
    required this.shortDescription,
    required this.fullDescription,
    required this.identificationFeatures,
    required this.safetyNote,
    required this.conservation,
    required this.regulations,
    required this.environment,
    required this.range,
    required this.habits,
    required this.spawning,
    required this.biology,
    required this.tackle,
    required this.media,
    required this.lengthWeight,
    required this.confusableWith,
    required this.rfRegionCodes,
    required this.biteActivityByMonth,
    required this.fishingTips,
    required this.proTips,
    required this.recordWeightKg,
    required this.recordWeightSource,
    required this.legacyMaxLifespanYears,
    required this.legacyLengthRange,
  });

  final String id;
  final String scientificName;
  final String russianName;
  final String englishName;
  final Map<String, String> namesI18n;
  final Map<String, List<String>> alternativeNames;
  final Map<String, List<String>> aliasesI18n;
  final String? family;
  final TaxonomySeedDto taxonomy;
  final String? waterSalinity;
  final String? dietType;
  final String? iucnStatus;
  final int popularity;
  final Map<String, String> shortDescription;
  final Map<String, String> fullDescription;
  final Map<String, List<String>> identificationFeatures;
  final Map<String, String> safetyNote;
  final ConservationSeedDto conservation;
  final RegulationsSeedDto regulations;
  final EnvironmentSeedDto environment;
  final RangeSeedDto range;
  final HabitsSeedDto habits;
  final SpawningSeedDto spawning;
  final BiologySeedDto biology;
  final TackleSeedDto tackle;
  final MediaSeedDto media;
  final LengthWeightSeedDto? lengthWeight;
  final List<ConfusableSeedDto> confusableWith;
  final List<int> rfRegionCodes;
  final List<int> biteActivityByMonth;
  final Map<String, String> fishingTips;
  final Map<String, List<String>> proTips;
  final double? recordWeightKg;
  final String? recordWeightSource;

  /// Поля схемы v1. Используются, когда новый блок `biology` не заполнен.
  final int? legacyMaxLifespanYears;
  final RangeValuesSeedDto legacyLengthRange;

  factory SpeciesSeedDto.fromJson(Map<String, dynamic> json) {
    final taxonomy = _obj(json['taxonomy']);
    return SpeciesSeedDto(
      id: json['id'] as String,
      scientificName: json['scientific_name'] as String,
      russianName: json['russian_name'] as String,
      englishName: json['english_name'] as String,
      namesI18n: _stringMap(json['names_i18n']),
      alternativeNames: _i18nList(json['alternative_names']),
      aliasesI18n: _stringListMap(json['aliases_i18n']),
      family: json['family'] as String? ?? taxonomy['family'] as String?,
      taxonomy: TaxonomySeedDto.fromJson(taxonomy),
      waterSalinity: json['water_salinity'] as String?,
      dietType: json['diet_type'] as String?,
      iucnStatus: json['iucn_status'] as String?,
      popularity: _int(json['popularity']) ?? 0,
      shortDescription: _i18nText(json['short_description']),
      fullDescription: _i18nText(json['full_description']),
      identificationFeatures: _i18nList(json['identification_features']),
      safetyNote: _i18nText(json['safety_note']),
      conservation: ConservationSeedDto.fromJson(
        _obj(json['conservation_status']),
      ),
      regulations: RegulationsSeedDto.fromJson(_obj(json['regulations'])),
      environment: EnvironmentSeedDto.fromJson(_obj(json['environment'])),
      range: RangeSeedDto.fromJson(_obj(json['range'])),
      habits: HabitsSeedDto.fromJson(_obj(json['habits'])),
      spawning: SpawningSeedDto.fromJson(_obj(json['spawning'])),
      biology: BiologySeedDto.fromJson(_obj(json['biology'])),
      tackle: TackleSeedDto.fromJson(_obj(json['tackle_and_baits'])),
      media: MediaSeedDto.fromJson(_obj(json['media'])),
      lengthWeight: json['length_weight'] == null
          ? null
          : LengthWeightSeedDto.fromJson(_obj(json['length_weight'])),
      confusableWith: [
        for (final raw
            in (json['confusable_with'] as List<dynamic>? ?? const []))
          ConfusableSeedDto.fromJson(raw),
      ],
      rfRegionCodes: _intList(json['rf_region_codes']),
      biteActivityByMonth: _intList(json['bite_activity_by_month']),
      fishingTips: _i18nText(json['fishing_tips']),
      proTips: _i18nList(json['pro_tips']),
      recordWeightKg: _double(json['record_weight_kg']),
      recordWeightSource: json['record_weight_source'] as String?,
      legacyMaxLifespanYears: _int(json['max_lifespan_years']),
      legacyLengthRange: RangeValuesSeedDto.fromJson(
        _obj(json['typical_length_range_cm']),
      ),
    );
  }
}

final class TaxonomySeedDto {
  const TaxonomySeedDto({
    this.order,
    this.family,
    this.familyLatin,
    this.genus,
  });

  final String? order;
  final String? family;
  final String? familyLatin;
  final String? genus;

  factory TaxonomySeedDto.fromJson(Map<String, dynamic> json) =>
      TaxonomySeedDto(
        order: json['order'] as String?,
        family: json['family'] as String?,
        familyLatin: json['family_latin'] as String?,
        genus: json['genus'] as String?,
      );
}

final class ConservationSeedDto {
  const ConservationSeedDto({
    this.isProtected = false,
    this.protectionLevel,
    this.note = const {},
  });

  final bool isProtected;
  final String? protectionLevel;
  final Map<String, String> note;

  factory ConservationSeedDto.fromJson(Map<String, dynamic> json) =>
      ConservationSeedDto(
        isProtected: json['is_protected'] as bool? ?? false,
        protectionLevel: json['protection_level'] as String?,
        note: _i18nText(json['note']),
      );
}

final class RegulationsSeedDto {
  const RegulationsSeedDto({
    this.minCatchLengthCm,
    this.dailyBagLimitKg,
    this.dailyBagLimitCount,
    this.spawningBanMonths = const [],
    this.spawningBanNote = const {},
    this.releaseAboveKg,
    this.url,
  });

  final int? minCatchLengthCm;
  final double? dailyBagLimitKg;
  final int? dailyBagLimitCount;
  final List<int> spawningBanMonths;
  final Map<String, String> spawningBanNote;
  final double? releaseAboveKg;
  final String? url;

  factory RegulationsSeedDto.fromJson(Map<String, dynamic> json) =>
      RegulationsSeedDto(
        minCatchLengthCm: _int(json['min_catch_length_cm']),
        dailyBagLimitKg: _double(json['daily_bag_limit_kg']),
        dailyBagLimitCount: _int(json['daily_bag_limit_count']),
        spawningBanMonths: _intList(json['spawning_ban_months']),
        spawningBanNote: _i18nText(json['spawning_ban_note']),
        releaseAboveKg: _double(json['release_above_kg']),
        url: json['url'] as String?,
      );
}


final class EnvironmentSeedDto {
  const EnvironmentSeedDto({
    this.waterTypes = const [],
    this.depth = const RangeValuesSeedDto(),
    this.bottomTypes = const [],
    this.description = const {},
    this.flow,
    this.waterTemp = const RangeValuesSeedDto(),
    this.oxygenDemand,
  });

  final List<String> waterTypes;
  final RangeValuesSeedDto depth;
  final List<String> bottomTypes;
  final Map<String, String> description;
  final String? flow;
  final RangeValuesSeedDto waterTemp;
  final String? oxygenDemand;

  factory EnvironmentSeedDto.fromJson(Map<String, dynamic> json) =>
      EnvironmentSeedDto(
        waterTypes: _stringList(json['water_types']),
        depth: RangeValuesSeedDto.fromJson(_obj(json['preferred_depth_m'])),
        bottomTypes: _stringList(json['bottom_type']),
        description: _i18nText(json['description']),
        flow: json['flow'] as String?,
        waterTemp: RangeValuesSeedDto.fromJson(_obj(json['water_temp_c'])),
        oxygenDemand: json['oxygen_demand'] as String?,
      );
}

final class RangeSeedDto {
  const RangeSeedDto({
    this.verified = false,
    this.isIntroduced = false,
    this.isInvasive = false,
    this.mapImage,
    this.description = const {},
    this.regions = const [],
  });

  final bool verified;
  final bool isIntroduced;
  final bool isInvasive;
  final String? mapImage;
  final Map<String, String> description;
  final List<Map<String, dynamic>> regions;

  factory RangeSeedDto.fromJson(Map<String, dynamic> json) => RangeSeedDto(
    verified: json['verified'] as bool? ?? false,
    isIntroduced: json['is_introduced'] as bool? ?? false,
    isInvasive: json['is_invasive'] as bool? ?? false,
    mapImage: json['map_image'] as String?,
    description: _i18nText(json['description']),
    regions: (json['regions'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>(),
  );
}

final class HabitsSeedDto {
  const HabitsSeedDto({
    this.feedingBehavior,
    this.activityPeriods = const [],
    this.socialBehavior,
    this.winterBehavior,
    this.migrationType,
    this.preyItems = const [],
    this.note = const {},
  });

  final String? feedingBehavior;
  final List<String> activityPeriods;
  final String? socialBehavior;
  final String? winterBehavior;
  final String? migrationType;
  final List<String> preyItems;
  final Map<String, String> note;

  factory HabitsSeedDto.fromJson(Map<String, dynamic> json) => HabitsSeedDto(
    feedingBehavior: json['feeding_behavior'] as String?,
    activityPeriods: _stringList(json['activity_periods']),
    socialBehavior: json['social_behavior'] as String?,
    winterBehavior: json['winter_behavior'] as String?,
    migrationType: json['migration_type'] as String?,
    preyItems: _stringList(json['prey_items']),
    note: _i18nText(json['note']),
  );
}

final class SpawningSeedDto {
  const SpawningSeedDto({
    this.months = const [],
    this.tempLabel,
    this.temp = const RangeValuesSeedDto(),
    this.substrate = const [],
    this.note = const {},
  });

  final List<int> months;
  final String? tempLabel;
  final RangeValuesSeedDto temp;
  final List<String> substrate;
  final Map<String, String> note;

  factory SpawningSeedDto.fromJson(Map<String, dynamic> json) =>
      SpawningSeedDto(
        months: _intList(json['months']),
        tempLabel: json['water_temp_c'] as String?,
        temp: RangeValuesSeedDto.fromJson(_obj(json['temp_c'])),
        substrate: _stringList(json['substrate']),
        note: _i18nText(json['note']),
      );
}

final class BiologySeedDto {
  const BiologySeedDto({
    this.avgWeight = const RangeValuesSeedDto(),
    this.lifespan = const RangeValuesSeedDto(),
    this.length = const RangeValuesSeedDto(),
    this.recordLengthCm,
    this.maturityAgeYears,
    this.trophyWeightKg,
  });

  final RangeValuesSeedDto avgWeight;
  final RangeValuesSeedDto lifespan;
  final RangeValuesSeedDto length;
  final int? recordLengthCm;
  final int? maturityAgeYears;
  final double? trophyWeightKg;

  factory BiologySeedDto.fromJson(Map<String, dynamic> json) => BiologySeedDto(
    avgWeight: RangeValuesSeedDto.fromJson(_obj(json['avg_weight_kg'])),
    lifespan: RangeValuesSeedDto.fromJson(_obj(json['lifespan_years'])),
    length: RangeValuesSeedDto.fromJson(_obj(json['length_cm'])),
    recordLengthCm: _int(json['record_length_cm']),
    maturityAgeYears: _int(json['maturity_age_years']),
    trophyWeightKg: _double(json['trophy_weight_kg']),
  );
}

final class TackleSeedDto {
  const TackleSeedDto({
    this.methods = const [],
    this.baits = const [],
    this.lures = const [],
    this.bestMonths = const [],
    this.timeOfDay = const [],
    this.depth = const RangeValuesSeedDto(),
    this.waterTemp = const RangeValuesSeedDto(),
    this.difficulty,
  });

  final List<String> methods;
  final List<String> baits;
  final List<String> lures;
  final List<int> bestMonths;
  final List<String> timeOfDay;
  final RangeValuesSeedDto depth;
  final RangeValuesSeedDto waterTemp;
  final String? difficulty;

  factory TackleSeedDto.fromJson(Map<String, dynamic> json) => TackleSeedDto(
    methods: _stringList(json['methods']),
    baits: _stringList(json['baits']),
    lures: _stringList(json['lures']),
    bestMonths: _intList(json['best_months']),
    timeOfDay: _stringList(json['time_of_day']),
    depth: RangeValuesSeedDto.fromJson(_obj(json['depth_m'])),
    waterTemp: RangeValuesSeedDto.fromJson(_obj(json['water_temp_c'])),
    difficulty: json['difficulty'] as String?,
  );
}

final class MediaSeedDto {
  const MediaSeedDto({
    this.referenceImage,
    this.gallery = const [],
    this.habitatGallery = const [],
    this.rangeMap,
  });

  final String? referenceImage;
  final List<String> gallery;
  final List<String> habitatGallery;
  final String? rangeMap;

  factory MediaSeedDto.fromJson(Map<String, dynamic> json) => MediaSeedDto(
    referenceImage: json['reference_image'] as String?,
    gallery: _stringList(json['gallery']),
    habitatGallery: _stringList(json['habitat_gallery']),
    rangeMap: json['range_map'] as String?,
  );
}

final class LengthWeightSeedDto {
  const LengthWeightSeedDto({
    this.coefficientA,
    this.exponentB,
    this.lengthType,
    this.source,
  });

  final double? coefficientA;
  final double? exponentB;
  final String? lengthType;
  final String? source;

  factory LengthWeightSeedDto.fromJson(Map<String, dynamic> json) =>
      LengthWeightSeedDto(
        coefficientA: _double(json['coefficient_a']),
        exponentB: _double(json['exponent_b']),
        lengthType: json['length_type'] as String?,
        source: json['source'] as String?,
      );
}

/// `confusable_with` исторически содержит либо слаг строкой, либо объект
/// с пояснением отличия.
final class ConfusableSeedDto {
  const ConfusableSeedDto({required this.id, this.difference = const {}});

  final String id;
  final Map<String, String> difference;

  factory ConfusableSeedDto.fromJson(Object? raw) => switch (raw) {
    String id => ConfusableSeedDto(id: id),
    Map<String, dynamic> map => ConfusableSeedDto(
      id: map['id'] as String,
      difference: _i18nText(map['difference']),
    ),
    _ => throw FormatException('Неизвестный формат confusable_with: $raw'),
  };
}

final class RangeValuesSeedDto {
  const RangeValuesSeedDto({this.min, this.max});

  final num? min;
  final num? max;

  factory RangeValuesSeedDto.fromJson(Map<String, dynamic> json) =>
      RangeValuesSeedDto(min: json['min'] as num?, max: json['max'] as num?);

  double? get minDouble => min?.toDouble();
  double? get maxDouble => max?.toDouble();
  int? get minInt => min?.toInt();
  int? get maxInt => max?.toInt();
}

// ── низкоуровневые хелперы разбора ──
Map<String, dynamic> _obj(Object? v) =>
    (v as Map<String, dynamic>?) ?? const <String, dynamic>{};

List<String> _stringList(Object? v) =>
    (v as List<dynamic>?)?.cast<String>() ?? const [];

List<int> _intList(Object? v) =>
    (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ?? const [];

Map<String, String> _stringMap(Object? v) =>
    (v as Map<String, dynamic>?)?.cast<String, String>() ?? const {};

Map<String, List<String>> _stringListMap(Object? v) =>
    (v as Map<String, dynamic>?)?.map(
      (k, value) => MapEntry(k, (value as List<dynamic>).cast<String>()),
    ) ??
    const {};

/// Читает {'ru': '...', 'en': '...'} или оборачивает обычную строку в {'ru': str}.
Map<String, String> _i18nText(Object? v) => switch (v) {
  Map<String, dynamic> map => {
    for (final e in map.entries)
      if (e.value is String && (e.value as String).isNotEmpty)
        e.key: e.value as String,
  },
  String str when str.isNotEmpty => {'ru': str},
  _ => const {},
};

/// Читает {'ru': ['...'], 'en': ['...']} или оборачивает List<String> в {'ru': list}.
Map<String, List<String>> _i18nList(Object? v) => switch (v) {
  Map<String, dynamic> map => {
    for (final e in map.entries)
      if (e.value is List)
        e.key: (e.value as List).whereType<String>().toList(),
  },
  List<dynamic> list => {'ru': list.whereType<String>().toList()},
  _ => const {},
};

int? _int(Object? v) => (v as num?)?.toInt();

double? _double(Object? v) => (v as num?)?.toDouble();
