import 'package:drift/drift.dart';
import 'package:fishing_assistant/core/database/app_database.dart';
import 'package:fishing_assistant/core/database/converters/coded_enum_converter.dart';
import '../../domain/entities/coded_enum.dart';
import '../../domain/entities/fish_enums.dart';

import '../dto/species_seed_dto.dart';
import '../models/confusable_species_model.dart';
import '../models/region_presence_model.dart';

/// Сид → строка таблицы.
///
/// Отдельный от [FishMapper] маппер: у сидов своя схема, свои legacy-поля
/// и свои умолчания, и смешивать их с «БД ↔ домен» нельзя — иначе любая
/// правка JSON тянет за собой правку чтения из базы.
final class SpeciesSeedMapper {
  /// [index] нужен, чтобы развернуть слаги `confusable_with` в название
  /// и картинку: внутри одного профиля этих данных нет.
  SpeciesSeedMapper(Iterable<SpeciesSeedDto> profiles)
    : _index = {for (final p in profiles) p.id: p};

  final Map<String, SpeciesSeedDto> _index;

  FishesTableCompanion toCompanion(SpeciesSeedDto dto) {
    final regions = [
      for (final raw in dto.range.regions) RegionPresenceModel.fromJson(raw),
    ];

    // Старые профили перечисляют только коды субъектов, новые — объекты
    // с бейджами. Поддерживаются оба: пока JSON не дополнен целиком,
    // фильтр по региону обязан работать.
    final rfCodes = dto.rfRegionCodes.isNotEmpty
        ? dto.rfRegionCodes
        : [
            for (final r in regions)
              if (r.code != null) r.code!,
          ];

    final lengthRange = dto.biology.length.min != null
        ? dto.biology.length
        : dto.legacyLengthRange;

    return FishesTableCompanion.insert(
      code: dto.id,
      scientificName: dto.scientificName,
      labels: {'ru': dto.russianName, 'en': dto.englishName, ...dto.namesI18n},
      aliases: Value({
        if (dto.alternativeNames.isNotEmpty) 'ru': dto.alternativeNames,
        ...dto.aliasesI18n,
      }),
      taxonomyOrder: Value(dto.taxonomy.order),
      family: Value(dto.family),
      familyLatin: Value(dto.taxonomy.familyLatin),
      genus: Value(dto.taxonomy.genus),
      waterSalinity: Value(
        decodeCodedEnum(WaterSalinity.values, dto.waterSalinity) ??
            WaterSalinity.freshwater,
      ),
      dietType: Value(
        decodeCodedEnum(DietType.values, dto.dietType) ?? DietType.peaceful,
      ),
      popularity: Value(dto.popularity),
      shortDescription: Value(dto.shortDescription),
      fullDescription: Value(dto.fullDescription),
      identificationFeatures: Value(dto.identificationFeatures),
      safetyNote: Value(dto.safetyNote),
      iucnStatus: Value(
        decodeCodedEnum(IucnStatus.values, dto.iucnStatus) ??
            IucnStatus.notEvaluated,
      ),
      isProtected: Value(dto.conservation.isProtected),
      protectionLevel: Value(
        decodeCodedEnum(
              ProtectionLevel.values,
              dto.conservation.protectionLevel,
            ) ??
            ProtectionLevel.none,
      ),
      protectionNote: Value(dto.conservation.note),
      minCatchLengthCm: Value(dto.regulations.minCatchLengthCm),
      dailyBagLimitKg: Value(dto.regulations.dailyBagLimitKg),
      dailyBagLimitCount: Value(dto.regulations.dailyBagLimitCount),
      spawningBanMonths: Value(dto.regulations.spawningBanMonths),
      spawningBanNote: Value(dto.regulations.spawningBanNote),
      releaseAboveKg: Value(dto.regulations.releaseAboveKg),
      regulationsUrl: Value(dto.regulations.url),
      waterTypes: Value(
        _decodeList(WaterType.values, dto.environment.waterTypes),
      ),
      minDepthM: Value(dto.environment.depth.minDouble),
      maxDepthM: Value(dto.environment.depth.maxDouble),
      bottomTypes: Value(dto.environment.bottomTypes),
      environmentDescription: Value(dto.environment.description),
      flowPreference: Value(
        decodeCodedEnum(FlowPreference.values, dto.environment.flow),
      ),
      habitatTempMinC: Value(dto.environment.waterTemp.minDouble),
      habitatTempMaxC: Value(dto.environment.waterTemp.maxDouble),
      oxygenDemand: Value(
        decodeCodedEnum(OxygenDemand.values, dto.environment.oxygenDemand),
      ),
      regions: Value(regions),
      rfRegionCodes: Value(rfCodes),
      rangeDescription: Value(dto.range.description),
      rangeVerified: Value(dto.range.verified),
      isIntroduced: Value(dto.range.isIntroduced),
      isInvasive: Value(dto.range.isInvasive),
      rangeMapImageUrl: Value(dto.range.mapImage ?? dto.media.rangeMap),
      feedingBehavior: Value(
        decodeCodedEnum(FeedingBehavior.values, dto.habits.feedingBehavior),
      ),
      activityPeriods: Value(
        _decodeList(ActivityPeriod.values, dto.habits.activityPeriods),
      ),
      socialBehavior: Value(
        decodeCodedEnum(SocialBehavior.values, dto.habits.socialBehavior),
      ),
      winterBehavior: Value(
        decodeCodedEnum(WinterBehavior.values, dto.habits.winterBehavior),
      ),
      migrationType: Value(
        decodeCodedEnum(MigrationType.values, dto.habits.migrationType),
      ),
      preyItems: Value(dto.habits.preyItems),
      habitsNote: Value(dto.habits.note),
      spawningMonths: Value(dto.spawning.months),
      spawningTempLabel: Value(dto.spawning.tempLabel),
      spawningTempMinC: Value(dto.spawning.temp.minDouble),
      spawningTempMaxC: Value(dto.spawning.temp.maxDouble),
      spawningSubstrate: Value(dto.spawning.substrate),
      spawningNote: Value(dto.spawning.note),
      minLengthCm: Value(lengthRange.minInt),
      maxLengthCm: Value(lengthRange.maxInt),
      avgWeightMinKg: Value(dto.biology.avgWeight.minDouble),
      avgWeightMaxKg: Value(dto.biology.avgWeight.maxDouble),
      minLifespanYears: Value(dto.biology.lifespan.minInt),
      maxLifespanYears: Value(
        dto.biology.lifespan.maxInt ?? dto.legacyMaxLifespanYears,
      ),
      maturityAgeYears: Value(dto.biology.maturityAgeYears),
      recordWeightKg: Value(dto.recordWeightKg),
      recordLengthCm: Value(dto.biology.recordLengthCm),
      recordSource: Value(dto.recordWeightSource),
      trophyWeightKg: Value(dto.biology.trophyWeightKg),
      fishingMethods: Value(dto.tackle.methods),
      baits: Value(dto.tackle.baits),
      lures: Value(dto.tackle.lures),
      fishingTips: Value(dto.fishingTips),
      proTips: Value(dto.proTips),
      bestMonths: Value(dto.tackle.bestMonths),
      bestTimeOfDay: Value(
        _decodeList(ActivityPeriod.values, dto.tackle.timeOfDay),
      ),
      fishingDepthMinM: Value(dto.tackle.depth.minDouble),
      fishingDepthMaxM: Value(dto.tackle.depth.maxDouble),
      biteTempMinC: Value(dto.tackle.waterTemp.minDouble),
      biteTempMaxC: Value(dto.tackle.waterTemp.maxDouble),
      difficulty: Value(
        decodeCodedEnum(FishingDifficulty.values, dto.tackle.difficulty),
      ),
      biteActivityByMonth: Value(
        // Частично заполненный календарь хуже пустого: график по нему
        // нарисуется, но будет врать.
        dto.biteActivityByMonth.length == 12
            ? dto.biteActivityByMonth
            : const [],
      ),
      referenceImageUrl: Value(_referenceImage(dto)),
      galleryUrls: Value(dto.media.gallery),
      habitatGalleryUrls: Value(dto.media.habitatGallery),
      confusableWith: Value(_confusable(dto)),
      weightCoeffA: Value(dto.lengthWeight?.coefficientA),
      weightExpB: Value(dto.lengthWeight?.exponentB),
      lengthType: Value(
        decodeCodedEnum(
              LengthMeasureType.values,
              dto.lengthWeight?.lengthType,
            ) ??
            LengthMeasureType.total,
      ),
    );
  }

  List<ConfusableSpeciesModel> _confusable(SpeciesSeedDto dto) {
    final result = <ConfusableSpeciesModel>[];
    for (final item in dto.confusableWith) {
      final target = _index[item.id];
      // Ссылку на вид, которого нет в справочнике, сохранять нельзя:
      // карточка «Similar species» никуда не ведёт.
      if (target == null) continue;
      result.add(
        ConfusableSpeciesModel(
          code: target.id,
          ruName: target.russianName,
          difference: item.difference,
          image: _referenceImage(target),
        ),
      );
    }
    return result;
  }

  static String _referenceImage(SpeciesSeedDto dto) =>
      dto.media.referenceImage ?? 'assets/seeds/${dto.id}.webp';

  static List<T> _decodeList<T extends CodedEnum>(
    List<T> values,
    List<String> codes,
  ) => [for (final code in codes) ?decodeCodedEnum(values, code)];
}
