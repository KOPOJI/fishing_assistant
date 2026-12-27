import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/converters/coded_enum_converter.dart';
import 'package:fishing_assistant/core/database/converters/drift_converters.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/fish_enums.dart';

import '../converters/fish_converters.dart';

const _emptyList = Constant('[]');
const _emptyMap = Constant('{}');

class FishesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get scientificName => text().unique()();

  // ── Систематика ──
  TextColumn get taxonomyOrder => text().nullable()();
  TextColumn get family => text().nullable()();
  TextColumn get familyLatin => text().nullable()();
  TextColumn get genus => text().nullable()();

  // ── Классификация (фильтры каталога) ──
  TextColumn get waterSalinity => text()
      .map(
        const CodedEnumConverter(
          WaterSalinity.values,
          WaterSalinity.freshwater,
        ),
      )
      .withDefault(const Constant('freshwater'))();
  TextColumn get dietType => text()
      .map(const CodedEnumConverter(DietType.values, DietType.peaceful))
      .withDefault(const Constant('peaceful'))();
  IntColumn get popularity => integer().withDefault(const Constant(0))();

  // ── Названия и описания ──
  TextColumn get labels => text().map(const StringMapConverter())();
  TextColumn get aliases =>
      text().map(const StringListMapConverter()).withDefault(_emptyMap)();
  TextColumn get shortDescription =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  TextColumn get fullDescription =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  TextColumn get identificationFeatures =>
      text().map(const StringListMapConverter()).withDefault(_emptyMap)();
  TextColumn get safetyNote =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();

  // ── Охранный статус и правила вылова ──
  TextColumn get iucnStatus => text()
      .map(const CodedEnumConverter(IucnStatus.values, IucnStatus.notEvaluated))
      .withDefault(const Constant('NE'))();
  BoolColumn get isProtected => boolean().withDefault(const Constant(false))();
  TextColumn get protectionLevel => text()
      .map(
        const CodedEnumConverter(ProtectionLevel.values, ProtectionLevel.none),
      )
      .withDefault(const Constant('none'))();
  TextColumn get protectionNote =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  IntColumn get minCatchLengthCm => integer().nullable()();
  RealColumn get dailyBagLimitKg => real().nullable()();
  IntColumn get dailyBagLimitCount => integer().nullable()();
  TextColumn get spawningBanMonths =>
      text().map(const IntListConverter()).withDefault(_emptyList)();
  TextColumn get spawningBanNote =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  RealColumn get releaseAboveKg => real().nullable()();
  TextColumn get regulationsUrl => text().nullable()();

  // ── Среда обитания ──
  TextColumn get waterTypes => text()
      .map(const CodedEnumListConverter(WaterType.values))
      .withDefault(_emptyList)();
  RealColumn get minDepthM => real().nullable()();
  RealColumn get maxDepthM => real().nullable()();
  TextColumn get bottomTypes =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get environmentDescription =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  TextColumn get flowPreference => text().nullable().map(
    const NullableCodedEnumConverter(FlowPreference.values),
  )();
  RealColumn get habitatTempMinC => real().nullable()();
  RealColumn get habitatTempMaxC => real().nullable()();
  TextColumn get oxygenDemand => text().nullable().map(
    const NullableCodedEnumConverter(OxygenDemand.values),
  )();

  // ── Ареал ──
  TextColumn get regions =>
      text().map(const RegionPresenceListConverter()).withDefault(_emptyList)();
  TextColumn get rfRegionCodes =>
      text().map(const IntListConverter()).withDefault(_emptyList)();
  TextColumn get rangeDescription =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  BoolColumn get rangeVerified =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isIntroduced => boolean().withDefault(const Constant(false))();
  BoolColumn get isInvasive => boolean().withDefault(const Constant(false))();
  TextColumn get rangeMapImageUrl => text().nullable()();

  // ── Привычки ──
  TextColumn get feedingBehavior => text().nullable().map(
    const NullableCodedEnumConverter(FeedingBehavior.values),
  )();
  TextColumn get activityPeriods => text()
      .map(const CodedEnumListConverter(ActivityPeriod.values))
      .withDefault(_emptyList)();
  TextColumn get socialBehavior => text().nullable().map(
    const NullableCodedEnumConverter(SocialBehavior.values),
  )();
  TextColumn get winterBehavior => text().nullable().map(
    const NullableCodedEnumConverter(WinterBehavior.values),
  )();
  TextColumn get migrationType => text().nullable().map(
    const NullableCodedEnumConverter(MigrationType.values),
  )();
  TextColumn get preyItems =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get habitsNote =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();

  // ── Нерест ──
  TextColumn get spawningMonths =>
      text().map(const IntListConverter()).withDefault(_emptyList)();
  TextColumn get spawningTempLabel => text().nullable()();
  RealColumn get spawningTempMinC => real().nullable()();
  RealColumn get spawningTempMaxC => real().nullable()();
  TextColumn get spawningSubstrate =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get spawningNote =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();

  // ── Биология ──
  IntColumn get minLengthCm => integer().nullable()();
  IntColumn get maxLengthCm => integer().nullable()();
  RealColumn get avgWeightMinKg => real().nullable()();
  RealColumn get avgWeightMaxKg => real().nullable()();
  IntColumn get minLifespanYears => integer().nullable()();
  IntColumn get maxLifespanYears => integer().nullable()();
  IntColumn get maturityAgeYears => integer().nullable()();
  RealColumn get recordWeightKg => real().nullable()();
  IntColumn get recordLengthCm => integer().nullable()();
  TextColumn get recordSource => text().nullable()();
  RealColumn get trophyWeightKg => real().nullable()();

  // ── Ловля ──
  TextColumn get fishingMethods =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get baits =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get lures =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get fishingTips =>
      text().map(const StringMapConverter()).withDefault(_emptyMap)();
  TextColumn get proTips =>
      text().map(const StringListMapConverter()).withDefault(_emptyMap)();
  TextColumn get bestMonths =>
      text().map(const IntListConverter()).withDefault(_emptyList)();
  TextColumn get bestTimeOfDay => text()
      .map(const CodedEnumListConverter(ActivityPeriod.values))
      .withDefault(_emptyList)();
  RealColumn get fishingDepthMinM => real().nullable()();
  RealColumn get fishingDepthMaxM => real().nullable()();
  RealColumn get biteTempMinC => real().nullable()();
  RealColumn get biteTempMaxC => real().nullable()();
  TextColumn get difficulty => text().nullable().map(
    const NullableCodedEnumConverter(FishingDifficulty.values),
  )();
  TextColumn get biteActivityByMonth =>
      text().map(const IntListConverter()).withDefault(_emptyList)();

  // ── Медиа и связи ──
  TextColumn get referenceImageUrl => text().nullable()();
  TextColumn get galleryUrls =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get habitatGalleryUrls =>
      text().map(const StringListConverter()).withDefault(_emptyList)();
  TextColumn get confusableWith => text()
      .map(const ConfusableSpeciesListConverter())
      .withDefault(_emptyList)();

  // ── Калькулятор веса ──
  RealColumn get weightCoeffA => real().nullable()();
  RealColumn get weightExpB => real().nullable()();
  TextColumn get lengthType => text()
      .map(
        const CodedEnumConverter(
          LengthMeasureType.values,
          LengthMeasureType.total,
        ),
      )
      .withDefault(const Constant('TL'))();

  @override
  String get tableName => 'fish_species';
}
