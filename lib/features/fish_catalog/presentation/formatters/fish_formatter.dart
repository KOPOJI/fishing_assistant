import 'package:fishing_assistant/l10n/app_localizations.dart';

import '../../domain/entities/fish_enums.dart';
import '../../domain/entities/fish_parts.dart'; // поправьте путь, если файл называется иначе
import '../../domain/entities/value_ranges.dart';

/// Форматирование диапазонов, месяцев, единиц измерения и enum-ов.
final class FishFormatter {
  const FishFormatter(this._l10n);

  final AppLocalizations _l10n;

  static const _dash = '\u2013'; // en dash

  // ---------------------------------------------------------------------------
  // Базовое форматирование чисел и диапазонов
  // ---------------------------------------------------------------------------

  String _fmtNum(num v, {int decimals = 0}) => decimals == 0
      ? v.round().toString()
      : v.toStringAsFixed(decimals).replaceFirst(RegExp(r'\.?0+$'), '');

  String? range(ValueRange<num> value, String unit, {int decimals = 0}) {
    if (value.isEmpty) return null;
    if (value.isComplete) {
      return '${_fmtNum(value.min!, decimals: decimals)}$_dash'
          '${_fmtNum(value.max!, decimals: decimals)} $unit';
    }
    return '${_fmtNum(value.single!, decimals: decimals)} $unit';
  }

  String lengthCm(num value, {int decimals = 0}) =>
      '${_fmtNum(value, decimals: decimals)} ${_l10n.unitCm}';

  String weightKg(num value, {int decimals = 2}) =>
      '${_fmtNum(value, decimals: decimals)} ${_l10n.unitKg}';

  String depthM(num value, {int decimals = 1}) =>
      '${_fmtNum(value, decimals: decimals)} ${_l10n.unitM}';

  String tempC(num value, {int decimals = 1}) =>
      '${_fmtNum(value, decimals: decimals)}${_l10n.unitCelsius}';

  // ---------------------------------------------------------------------------
  // Месяцы: [12, 1, 2, 4, 5] -> «дек–фев, апр–май»
  // ---------------------------------------------------------------------------

  String monthShort(int month) => _l10n.monthShort(month.toString());

  String? monthsRange(List<int> months) {
    final valid = months.where((m) => m >= 1 && m <= 12).toSet().toList()
      ..sort();
    if (valid.isEmpty) return null;
    if (valid.length == 12) return _l10n.allYearRound;

    // Разбиваем на непрерывные отрезки: [[1, 2], [4, 5], [12]]
    final segments = <List<int>>[];
    for (final m in valid) {
      if (segments.isEmpty || m != segments.last.last + 1) {
        segments.add([m]);
      } else {
        segments.last.add(m);
      }
    }

    // Склеиваем декабрь (12) и январь (1), если оба присутствуют
    if (segments.length > 1 &&
        segments.first.first == 1 &&
        segments.last.last == 12) {
      final decSegment = segments.removeLast();
      segments.first.insertAll(0, decSegment);
    }

    return segments
        .map((seg) {
          if (seg.length == 1) return monthShort(seg.first);
          return '${monthShort(seg.first)}$_dash${monthShort(seg.last)}';
        })
        .join(', ');
  }

  // ---------------------------------------------------------------------------
  // Методы для сущностей (fish_parts)
  // ---------------------------------------------------------------------------

  // FishBiology
  String? biologyLength(FishBiology bio) => range(bio.lengthCm, _l10n.unitCm);

  String? biologyAvgWeight(FishBiology bio) =>
      range(bio.avgWeightKg, _l10n.unitKg, decimals: 2);

  String? biologyLifespan(FishBiology bio) =>
      range(bio.lifespanYears, _l10n.unitYearsShort);

  String? biologyMaxLifespan(FishBiology bio) {
    final max = bio.lifespanYears.max ?? bio.lifespanYears.single;
    return max != null ? _l10n.maxLifespanYears(max) : null;
  }

  String? biologyMaturityAge(FishBiology bio) => bio.maturityAgeYears != null
      ? _l10n.maturityAgeYears(bio.maturityAgeYears!)
      : null;

  String? biologyRecordWeight(FishBiology bio) => bio.recordWeightKg != null
      ? weightKg(bio.recordWeightKg!, decimals: 2)
      : null;

  String? biologyRecordLength(FishBiology bio) =>
      bio.recordLengthCm != null ? lengthCm(bio.recordLengthCm!) : null;

  String? biologyTrophyWeight(FishBiology bio) => bio.trophyWeightKg != null
      ? _l10n.trophyFromKg(_fmtNum(bio.trophyWeightKg!, decimals: 1))
      : null;

  // FishHabitat
  String? habitatDepth(FishHabitat habitat) =>
      range(habitat.depthM, _l10n.unitM, decimals: 1);

  String? habitatWaterTemp(FishHabitat habitat) =>
      range(habitat.waterTempC, _l10n.unitCelsius, decimals: 1);

  String habitatWaterTypes(FishHabitat habitat) =>
      habitat.waterTypes.map(waterType).join(', ');

  // FishSpawning
  String? spawningMonths(FishSpawning spawning) => monthsRange(spawning.months);

  String? spawningTemp(FishSpawning spawning) =>
      range(spawning.tempC, _l10n.unitCelsius, decimals: 1) ??
      spawning.tempLabel;

  // FishAngling
  String? anglingDepth(FishAngling angling) =>
      range(angling.depthM, _l10n.unitM, decimals: 1);

  String? anglingBiteTemp(FishAngling angling) =>
      range(angling.biteTempC, _l10n.unitCelsius, decimals: 1);

  String? anglingBestMonths(FishAngling angling) =>
      monthsRange(angling.bestMonths);

  String anglingBestTime(FishAngling angling) =>
      angling.bestTimeOfDay.map(activityPeriod).join(', ');

  // FishHabits
  String habitsActivityPeriods(FishHabits habits) =>
      habits.activityPeriods.map(activityPeriod).join(', ');

  // FishConservation
  String? conservationMinLength(FishConservation c) =>
      c.minCatchLengthCm != null
      ? _l10n.minCatchLength(c.minCatchLengthCm!)
      : null;

  String? conservationDailyLimitKg(FishConservation c) =>
      c.dailyBagLimitKg != null
      ? _l10n.dailyBagLimitKg(_fmtNum(c.dailyBagLimitKg!, decimals: 1))
      : null;

  String? conservationDailyLimitCount(FishConservation c) =>
      c.dailyBagLimitCount != null
      ? _l10n.dailyBagLimitCount(c.dailyBagLimitCount!)
      : null;

  String? conservationReleaseAbove(FishConservation c) =>
      c.releaseAboveKg != null
      ? _l10n.releaseAboveKg(_fmtNum(c.releaseAboveKg!, decimals: 1))
      : null;

  String? conservationBanMonths(FishConservation c) =>
      monthsRange(c.spawningBanMonths);

  // ---------------------------------------------------------------------------
  // Все 15 Enums
  // ---------------------------------------------------------------------------

  String waterSalinity(WaterSalinity v) => switch (v) {
    WaterSalinity.freshwater => _l10n.waterSalinityFreshwater,
    WaterSalinity.marine => _l10n.waterSalinityMarine,
    WaterSalinity.brackish => _l10n.waterSalinityBrackish,
    WaterSalinity.anadromous => _l10n.waterSalinityAnadromous,
  };

  String dietType(DietType v) => switch (v) {
    DietType.peaceful => _l10n.dietTypePeaceful,
    DietType.predator => _l10n.dietTypePredator,
    DietType.omnivore => _l10n.dietTypeOmnivore,
  };

  String waterType(WaterType v) => switch (v) {
    WaterType.rivers => _l10n.waterTypesRivers,
    WaterType.lakes => _l10n.waterTypesLakes,
    WaterType.reservoirs => _l10n.waterTypesReservoirs,
    WaterType.ponds => _l10n.waterTypesPonds,
    WaterType.seas => _l10n.waterTypesSeas,
  };

  String protectionLevel(ProtectionLevel v) => switch (v) {
    ProtectionLevel.none => _l10n.protectionLevelNone,
    ProtectionLevel.regional => _l10n.protectionLevelRegional,
    ProtectionLevel.federal => _l10n.protectionLevelFederal,
  };

  String iucnStatus(IucnStatus v) => switch (v) {
    IucnStatus.leastConcern => _l10n.iucnStatusLeastConcern,
    IucnStatus.nearThreatened => _l10n.iucnStatusNearThreatened,
    IucnStatus.vulnerable => _l10n.iucnStatusVulnerable,
    IucnStatus.endangered => _l10n.iucnStatusEndangered,
    IucnStatus.criticallyEndangered => _l10n.iucnStatusCriticallyEndangered,
    IucnStatus.dataDeficient => _l10n.iucnStatusDataDeficient,
    IucnStatus.notEvaluated => _l10n.iucnStatusNotEvaluated,
  };

  String feedingBehavior(FeedingBehavior v) => switch (v) {
    FeedingBehavior.ambushPredator => _l10n.feedingBehaviorAmbushPredator,
    FeedingBehavior.pursuitPredator => _l10n.feedingBehaviorPursuitPredator,
    FeedingBehavior.bottomFeeder => _l10n.feedingBehaviorBottomFeeder,
    FeedingBehavior.pelagicPlanktivore =>
      _l10n.feedingBehaviorPelagicPlanktivore,
    FeedingBehavior.filterFeeder => _l10n.feedingBehaviorFilterFeeder,
    FeedingBehavior.grazer => _l10n.feedingBehaviorGrazer,
    FeedingBehavior.surfaceFeeder => _l10n.feedingBehaviorSurfaceFeeder,
    FeedingBehavior.scavenger => _l10n.feedingBehaviorScavenger,
  };

  String activityPeriod(ActivityPeriod v) => switch (v) {
    ActivityPeriod.dawn => _l10n.activityPeriodDawn,
    ActivityPeriod.day => _l10n.activityPeriodDay,
    ActivityPeriod.dusk => _l10n.activityPeriodDusk,
    ActivityPeriod.night => _l10n.activityPeriodNight,
  };

  String socialBehavior(SocialBehavior v) => switch (v) {
    SocialBehavior.solitary => _l10n.socialBehaviorSolitary,
    SocialBehavior.pairs => _l10n.socialBehaviorPairs,
    SocialBehavior.smallGroups => _l10n.socialBehaviorSmallGroups,
    SocialBehavior.schooling => _l10n.socialBehaviorSchooling,
    SocialBehavior.largeSchools => _l10n.socialBehaviorLargeSchools,
  };

  String winterBehavior(WinterBehavior v) => switch (v) {
    WinterBehavior.active => _l10n.winterBehaviorActive,
    WinterBehavior.semiActive => _l10n.winterBehaviorSemiActive,
    WinterBehavior.dormant => _l10n.winterBehaviorDormant,
  };

  String migrationType(MigrationType v) => switch (v) {
    MigrationType.resident => _l10n.migrationTypeResident,
    MigrationType.potamodromous => _l10n.migrationTypePotamodromous,
    MigrationType.semiAnadromous => _l10n.migrationTypeSemiAnadromous,
    MigrationType.anadromous => _l10n.migrationTypeAnadromous,
    MigrationType.catadromous => _l10n.migrationTypeCatadromous,
  };

  String flowPreference(FlowPreference v) => switch (v) {
    FlowPreference.still => _l10n.flowPreferenceStill,
    FlowPreference.slow => _l10n.flowPreferenceSlow,

    FlowPreference.moderate => _l10n.flowPreferenceModerate,
    FlowPreference.fast => _l10n.flowPreferenceFast,
    FlowPreference.any => _l10n.flowPreferenceAny,
  };
  String oxygenDemand(OxygenDemand v) => switch (v) {
    OxygenDemand.low => _l10n.oxygenDemandLow,
    OxygenDemand.medium => _l10n.oxygenDemandMedium,
    OxygenDemand.high => _l10n.oxygenDemandHigh,
  };
  String abundance(Abundance v) => switch (v) {
    Abundance.abundant => _l10n.abundanceAbundant,
    Abundance.common => _l10n.abundanceCommon,
    Abundance.local => _l10n.abundanceLocal,
    Abundance.rare => _l10n.abundanceRare,
  };
  String fishingDifficulty(FishingDifficulty v) => switch (v) {
    FishingDifficulty.easy => _l10n.difficultyEasy,
    FishingDifficulty.medium => _l10n.difficultyMedium,
    FishingDifficulty.hard => _l10n.difficultyHard,
    FishingDifficulty.expert => _l10n.difficultyExpert,
  };
  String lengthMeasureType(LengthMeasureType v) => switch (v) {
    LengthMeasureType.total => _l10n.lengthTypeTL,
    LengthMeasureType.standard => _l10n.lengthTypeSL,
    LengthMeasureType.fork => _l10n.lengthTypeFL,
  };
}
