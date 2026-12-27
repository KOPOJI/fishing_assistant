import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/app_database.dart';
import '../../domain/entities/fish.dart';
import '../../domain/entities/fish_enums.dart';
import '../../domain/entities/fish_parts.dart';
import '../../domain/entities/fish_summary.dart';
import '../../domain/entities/localized_text.dart';
import '../../domain/entities/value_ranges.dart';

import '../dto/fish_dictionaries.dart';
import '../models/confusable_species_model.dart';
import '../models/region_presence_model.dart';
import '../tables/fishes_table.dart';

/// Единственное место, где строки таблицы превращаются в сущности и обратно.
abstract final class FishMapper {
  static Fish toDomain(
    FishesTableData row, {
    FishDictionaries dicts = const FishDictionaries.empty(),
  }) => Fish(
    id: row.id,
    code: row.code,
    scientificName: row.scientificName,
    names: FishNames(labels: row.labels, aliases: row.aliases),
    taxonomy: FishTaxonomy(
      order: row.taxonomyOrder,
      family: row.family,
      familyLatin: row.familyLatin,
      genus: row.genus,
    ),
    waterSalinity: row.waterSalinity,
    dietType: row.dietType,
    description: FishDescription(
      short: _toLocalizedText(row.shortDescription),
      full: _toLocalizedText(row.fullDescription),
      identificationFeatures: LocalizedList(row.identificationFeatures),
      safetyNote: _toLocalizedText(row.safetyNote),
    ),
    conservation: FishConservation(
      iucnStatus: row.iucnStatus,
      protectionLevel: row.protectionLevel,
      isProtected: row.isProtected,
      protectionNote: _toLocalizedText(row.protectionNote),
      minCatchLengthCm: row.minCatchLengthCm,
      dailyBagLimitKg: row.dailyBagLimitKg,
      dailyBagLimitCount: row.dailyBagLimitCount,
      spawningBanMonths: row.spawningBanMonths,
      spawningBanNote: _toLocalizedText(row.spawningBanNote),
      releaseAboveKg: row.releaseAboveKg,
      regulationsUrl: row.regulationsUrl,
    ),
    habitat: FishHabitat(
      waterTypes: row.waterTypes,
      depthM: ValueRange(min: row.minDepthM, max: row.maxDepthM),
      bottomTypes: dicts.resolveList('bottom_type', row.bottomTypes),
      description: _toLocalizedText(row.environmentDescription),
      flow: row.flowPreference,
      waterTempC: ValueRange(
        min: row.habitatTempMinC,
        max: row.habitatTempMaxC,
      ),
      oxygenDemand: row.oxygenDemand,
    ),
    range: FishRange(
      regions: [for (final r in row.regions) r.toDomain()],
      rfRegionCodes: row.rfRegionCodes,
      description: _toLocalizedText(row.rangeDescription),
      isVerified: row.rangeVerified,
      isIntroduced: row.isIntroduced,
      isInvasive: row.isInvasive,
      mapImageUrl: row.rangeMapImageUrl,
    ),
    habits: FishHabits(
      feeding: row.feedingBehavior,
      activityPeriods: row.activityPeriods,
      social: row.socialBehavior,
      winter: row.winterBehavior,
      migration: row.migrationType,
      preyItems: dicts.resolveList('prey_items', row.preyItems),
      note: _toLocalizedText(row.habitsNote),
    ),
    spawning: FishSpawning(
      months: row.spawningMonths,
      tempC: ValueRange(min: row.spawningTempMinC, max: row.spawningTempMaxC),
      tempLabel: row.spawningTempLabel,
      substrate: dicts.resolveList('spawning_substrate', row.spawningSubstrate),
      note: _toLocalizedText(row.spawningNote),
    ),
    biology: FishBiology(
      lengthCm: ValueRange(min: row.minLengthCm, max: row.maxLengthCm),
      avgWeightKg: ValueRange(min: row.avgWeightMinKg, max: row.avgWeightMaxKg),
      lifespanYears: ValueRange(
        min: row.minLifespanYears,
        max: row.maxLifespanYears,
      ),
      maturityAgeYears: row.maturityAgeYears,
      recordWeightKg: row.recordWeightKg,
      recordLengthCm: row.recordLengthCm,
      recordSource: row.recordSource,
      trophyWeightKg: row.trophyWeightKg,
    ),
    angling: FishAngling(
      methods: dicts.resolveList('methods', row.fishingMethods),
      baits: dicts.resolveList('baits', row.baits),
      lures: dicts.resolveList('lures', row.lures),
      tips: _toLocalizedText(row.fishingTips),
      proTips: LocalizedList(row.proTips),
      bestMonths: row.bestMonths,
      bestTimeOfDay: row.bestTimeOfDay,
      depthM: ValueRange(min: row.fishingDepthMinM, max: row.fishingDepthMaxM),
      biteTempC: ValueRange(min: row.biteTempMinC, max: row.biteTempMaxC),
      difficulty: row.difficulty,
      biteActivityByMonth: row.biteActivityByMonth,
    ),
    media: FishMedia(
      referenceImageUrl: row.referenceImageUrl,
      gallery: row.galleryUrls,
      habitatGallery: row.habitatGalleryUrls,
    ),
    confusableWith: [for (final c in row.confusableWith) c.toDomain()],
    lengthWeight: _lengthWeight(
      row.weightCoeffA,
      row.weightExpB,
      row.lengthType,
    ),
    popularity: row.popularity,
  );

  static FishSummary toSummary(FishesTableData row) => FishSummary(
    id: row.id,
    code: row.code,
    scientificName: row.scientificName,
    names: FishNames(labels: row.labels, aliases: row.aliases),
    family: row.family,
    waterSalinity: row.waterSalinity,
    dietType: row.dietType,
    protectionLevel: row.protectionLevel,
    isProtected: row.isProtected,
    referenceImageUrl: row.referenceImageUrl,
    lengthCm: ValueRange(min: row.minLengthCm, max: row.maxLengthCm),
    lengthWeight: _lengthWeight(
      row.weightCoeffA,
      row.weightExpB,
      row.lengthType,
    ),
    popularity: row.popularity,
  );

  /// Чтение узкой выборки (`selectOnly`) — список колонок задаёт
  /// [summaryColumns], и оба метода обязаны меняться вместе.
  static List<Expression<Object>> summaryColumns(FishesTable t) => [
    t.id,
    t.code,
    t.scientificName,
    t.labels,
    t.aliases,
    t.family,
    t.waterSalinity,
    t.dietType,
    t.protectionLevel,
    t.isProtected,
    t.referenceImageUrl,
    t.minLengthCm,
    t.maxLengthCm,
    t.weightCoeffA,
    t.weightExpB,
    t.lengthType,
    t.popularity,
  ];

  static FishSummary summaryFromRow(TypedResult row, $FishesTableTable t) =>
      FishSummary(
        id: row.read(t.id)!,
        code: row.read(t.code)!,
        scientificName: row.read(t.scientificName)!,
        names: FishNames(
          labels: row.readWithConverter(t.labels) ?? const {},
          aliases: row.readWithConverter(t.aliases) ?? const {},
        ),
        family: row.read(t.family),
        waterSalinity:
            row.readWithConverter(t.waterSalinity) ?? WaterSalinity.freshwater,
        dietType: row.readWithConverter(t.dietType) ?? DietType.peaceful,
        protectionLevel:
            row.readWithConverter(t.protectionLevel) ?? ProtectionLevel.none,
        isProtected: row.read(t.isProtected) ?? false,
        referenceImageUrl: row.read(t.referenceImageUrl),
        lengthCm: ValueRange(
          min: row.read(t.minLengthCm),
          max: row.read(t.maxLengthCm),
        ),
        lengthWeight: _lengthWeight(
          row.read(t.weightCoeffA),
          row.read(t.weightExpB),
          row.readWithConverter(t.lengthType) ?? LengthMeasureType.total,
        ),
        popularity: row.read(t.popularity) ?? 0,
      );

  static FishesTableCompanion toCompanion(Fish fish) {
    final c = fish.conservation;
    final h = fish.habitat;
    final r = fish.range;
    final b = fish.habits;
    final s = fish.spawning;
    final bio = fish.biology;
    final a = fish.angling;
    final lw = fish.lengthWeight;

    return FishesTableCompanion(
      id: fish.id == null ? const Value.absent() : Value(fish.id!),
      code: Value(fish.code),
      scientificName: Value(fish.scientificName),
      taxonomyOrder: Value(fish.taxonomy.order),
      family: Value(fish.taxonomy.family),
      familyLatin: Value(fish.taxonomy.familyLatin),
      genus: Value(fish.taxonomy.genus),
      waterSalinity: Value(fish.waterSalinity),
      dietType: Value(fish.dietType),
      popularity: Value(fish.popularity),
      labels: Value(fish.names.labels),
      aliases: Value(fish.names.aliases),
      shortDescription: Value(fish.description.short?.values ?? const {}),
      fullDescription: Value(fish.description.full?.values ?? const {}),
      identificationFeatures: Value(
        fish.description.identificationFeatures.values,
      ),
      safetyNote: Value(fish.description.safetyNote?.values ?? const {}),
      iucnStatus: Value(c.iucnStatus),
      isProtected: Value(c.isProtected),
      protectionLevel: Value(c.protectionLevel),
      protectionNote: Value(c.protectionNote?.values ?? const {}),
      minCatchLengthCm: Value(c.minCatchLengthCm),
      dailyBagLimitKg: Value(c.dailyBagLimitKg),
      dailyBagLimitCount: Value(c.dailyBagLimitCount),
      spawningBanMonths: Value(c.spawningBanMonths),
      spawningBanNote: Value(c.spawningBanNote?.values ?? const {}),
      releaseAboveKg: Value(c.releaseAboveKg),
      regulationsUrl: Value(c.regulationsUrl),
      waterTypes: Value(h.waterTypes),
      minDepthM: Value(h.depthM.min),
      maxDepthM: Value(h.depthM.max),
      bottomTypes: Value([for (final item in h.bottomTypes) item.code]),
      environmentDescription: Value(h.description?.values ?? const {}),
      flowPreference: Value(h.flow),
      habitatTempMinC: Value(h.waterTempC.min),
      habitatTempMaxC: Value(h.waterTempC.max),
      oxygenDemand: Value(h.oxygenDemand),
      regions: Value([
        for (final region in r.regions) RegionPresenceModel.fromDomain(region),
      ]),
      rfRegionCodes: Value(r.rfRegionCodes),
      rangeDescription: Value(r.description?.values ?? const {}),
      rangeVerified: Value(r.isVerified),
      isIntroduced: Value(r.isIntroduced),
      isInvasive: Value(r.isInvasive),
      rangeMapImageUrl: Value(r.mapImageUrl),
      feedingBehavior: Value(b.feeding),
      activityPeriods: Value(b.activityPeriods),
      socialBehavior: Value(b.social),
      winterBehavior: Value(b.winter),
      migrationType: Value(b.migration),
      preyItems: Value([for (final item in b.preyItems) item.code]),
      habitsNote: Value(b.note?.values ?? const {}),
      spawningMonths: Value(s.months),
      spawningTempLabel: Value(s.tempLabel),
      spawningTempMinC: Value(s.tempC.min),
      spawningTempMaxC: Value(s.tempC.max),
      spawningSubstrate: Value([for (final item in s.substrate) item.code]),
      spawningNote: Value(s.note?.values ?? const {}),
      minLengthCm: Value(bio.lengthCm.min),
      maxLengthCm: Value(bio.lengthCm.max),
      avgWeightMinKg: Value(bio.avgWeightKg.min),
      avgWeightMaxKg: Value(bio.avgWeightKg.max),
      minLifespanYears: Value(bio.lifespanYears.min),
      maxLifespanYears: Value(bio.lifespanYears.max),
      maturityAgeYears: Value(bio.maturityAgeYears),
      recordWeightKg: Value(bio.recordWeightKg),
      recordLengthCm: Value(bio.recordLengthCm),
      recordSource: Value(bio.recordSource),
      trophyWeightKg: Value(bio.trophyWeightKg),
      fishingMethods: Value([for (final item in a.methods) item.code]),
      baits: Value([for (final item in a.baits) item.code]),
      lures: Value([for (final item in a.lures) item.code]),
      fishingTips: Value(a.tips?.values ?? const {}),
      proTips: Value(a.proTips.values),
      bestMonths: Value(a.bestMonths),
      bestTimeOfDay: Value(a.bestTimeOfDay),
      fishingDepthMinM: Value(a.depthM.min),
      fishingDepthMaxM: Value(a.depthM.max),
      biteTempMinC: Value(a.biteTempC.min),
      biteTempMaxC: Value(a.biteTempC.max),
      difficulty: Value(a.difficulty),
      biteActivityByMonth: Value(a.biteActivityByMonth),
      referenceImageUrl: Value(fish.media.referenceImageUrl),
      galleryUrls: Value(fish.media.gallery),
      habitatGalleryUrls: Value(fish.media.habitatGallery),
      confusableWith: Value([
        for (final item in fish.confusableWith)
          ConfusableSpeciesModel.fromDomain(item),
      ]),
      weightCoeffA: Value(lw?.coefficientA),
      weightExpB: Value(lw?.exponentB),
      lengthType: Value(lw?.lengthType ?? LengthMeasureType.total),
    );
  }

  static LocalizedText? _toLocalizedText(Map<String, String> map) =>
      map.isEmpty ? null : LocalizedText(map);

  /// Модель строится, только если есть ОБА коэффициента: один без
  /// второго даёт не приближение, а произвольное число.
  static LengthWeightModel? _lengthWeight(
    double? a,
    double? b,
    LengthMeasureType lengthType,
  ) {
    if (a == null || b == null) return null;
    return LengthWeightModel(
      coefficientA: a,
      exponentB: b,
      lengthType: lengthType,
    );
  }
}
