// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FishesTableTable extends FishesTable
    with TableInfo<$FishesTableTable, FishesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _taxonomyOrderMeta = const VerificationMeta(
    'taxonomyOrder',
  );
  @override
  late final GeneratedColumn<String> taxonomyOrder = GeneratedColumn<String>(
    'taxonomy_order',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _familyMeta = const VerificationMeta('family');
  @override
  late final GeneratedColumn<String> family = GeneratedColumn<String>(
    'family',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _familyLatinMeta = const VerificationMeta(
    'familyLatin',
  );
  @override
  late final GeneratedColumn<String> familyLatin = GeneratedColumn<String>(
    'family_latin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genusMeta = const VerificationMeta('genus');
  @override
  late final GeneratedColumn<String> genus = GeneratedColumn<String>(
    'genus',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WaterSalinity, String>
  waterSalinity = GeneratedColumn<String>(
    'water_salinity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('freshwater'),
  ).withConverter<WaterSalinity>($FishesTableTable.$converterwaterSalinity);
  @override
  late final GeneratedColumnWithTypeConverter<DietType, String> dietType =
      GeneratedColumn<String>(
        'diet_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('peaceful'),
      ).withConverter<DietType>($FishesTableTable.$converterdietType);
  static const VerificationMeta _popularityMeta = const VerificationMeta(
    'popularity',
  );
  @override
  late final GeneratedColumn<int> popularity = GeneratedColumn<int>(
    'popularity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  labels = GeneratedColumn<String>(
    'labels',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, String>>($FishesTableTable.$converterlabels);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  aliases =
      GeneratedColumn<String>(
        'aliases',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, List<String>>>(
        $FishesTableTable.$converteraliases,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  shortDescription =
      GeneratedColumn<String>(
        'short_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$convertershortDescription,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  fullDescription =
      GeneratedColumn<String>(
        'full_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterfullDescription,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  identificationFeatures =
      GeneratedColumn<String>(
        'identification_features',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, List<String>>>(
        $FishesTableTable.$converteridentificationFeatures,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  safetyNote = GeneratedColumn<String>(
    'safety_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyMap,
  ).withConverter<Map<String, String>>($FishesTableTable.$convertersafetyNote);
  @override
  late final GeneratedColumnWithTypeConverter<IucnStatus, String> iucnStatus =
      GeneratedColumn<String>(
        'iucn_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('NE'),
      ).withConverter<IucnStatus>($FishesTableTable.$converteriucnStatus);
  static const VerificationMeta _isProtectedMeta = const VerificationMeta(
    'isProtected',
  );
  @override
  late final GeneratedColumn<bool> isProtected = GeneratedColumn<bool>(
    'is_protected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_protected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ProtectionLevel, String>
  protectionLevel = GeneratedColumn<String>(
    'protection_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  ).withConverter<ProtectionLevel>($FishesTableTable.$converterprotectionLevel);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  protectionNote =
      GeneratedColumn<String>(
        'protection_note',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterprotectionNote,
      );
  static const VerificationMeta _minCatchLengthCmMeta = const VerificationMeta(
    'minCatchLengthCm',
  );
  @override
  late final GeneratedColumn<int> minCatchLengthCm = GeneratedColumn<int>(
    'min_catch_length_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyBagLimitKgMeta = const VerificationMeta(
    'dailyBagLimitKg',
  );
  @override
  late final GeneratedColumn<double> dailyBagLimitKg = GeneratedColumn<double>(
    'daily_bag_limit_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyBagLimitCountMeta =
      const VerificationMeta('dailyBagLimitCount');
  @override
  late final GeneratedColumn<int> dailyBagLimitCount = GeneratedColumn<int>(
    'daily_bag_limit_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String>
  spawningBanMonths = GeneratedColumn<String>(
    'spawning_ban_months',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<int>>($FishesTableTable.$converterspawningBanMonths);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  spawningBanNote =
      GeneratedColumn<String>(
        'spawning_ban_note',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterspawningBanNote,
      );
  static const VerificationMeta _releaseAboveKgMeta = const VerificationMeta(
    'releaseAboveKg',
  );
  @override
  late final GeneratedColumn<double> releaseAboveKg = GeneratedColumn<double>(
    'release_above_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _regulationsUrlMeta = const VerificationMeta(
    'regulationsUrl',
  );
  @override
  late final GeneratedColumn<String> regulationsUrl = GeneratedColumn<String>(
    'regulations_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<WaterType>, String>
  waterTypes = GeneratedColumn<String>(
    'water_types',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<WaterType>>($FishesTableTable.$converterwaterTypes);
  static const VerificationMeta _minDepthMMeta = const VerificationMeta(
    'minDepthM',
  );
  @override
  late final GeneratedColumn<double> minDepthM = GeneratedColumn<double>(
    'min_depth_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxDepthMMeta = const VerificationMeta(
    'maxDepthM',
  );
  @override
  late final GeneratedColumn<double> maxDepthM = GeneratedColumn<double>(
    'max_depth_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  bottomTypes = GeneratedColumn<String>(
    'bottom_types',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<String>>($FishesTableTable.$converterbottomTypes);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  environmentDescription =
      GeneratedColumn<String>(
        'environment_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterenvironmentDescription,
      );
  @override
  late final GeneratedColumnWithTypeConverter<FlowPreference?, String>
  flowPreference = GeneratedColumn<String>(
    'flow_preference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<FlowPreference?>($FishesTableTable.$converterflowPreference);
  static const VerificationMeta _habitatTempMinCMeta = const VerificationMeta(
    'habitatTempMinC',
  );
  @override
  late final GeneratedColumn<double> habitatTempMinC = GeneratedColumn<double>(
    'habitat_temp_min_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _habitatTempMaxCMeta = const VerificationMeta(
    'habitatTempMaxC',
  );
  @override
  late final GeneratedColumn<double> habitatTempMaxC = GeneratedColumn<double>(
    'habitat_temp_max_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OxygenDemand?, String>
  oxygenDemand = GeneratedColumn<String>(
    'oxygen_demand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<OxygenDemand?>($FishesTableTable.$converteroxygenDemand);
  @override
  late final GeneratedColumnWithTypeConverter<List<RegionPresenceModel>, String>
  regions =
      GeneratedColumn<String>(
        'regions',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<RegionPresenceModel>>(
        $FishesTableTable.$converterregions,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String> rfRegionCodes =
      GeneratedColumn<String>(
        'rf_region_codes',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<int>>($FishesTableTable.$converterrfRegionCodes);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  rangeDescription =
      GeneratedColumn<String>(
        'range_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterrangeDescription,
      );
  static const VerificationMeta _rangeVerifiedMeta = const VerificationMeta(
    'rangeVerified',
  );
  @override
  late final GeneratedColumn<bool> rangeVerified = GeneratedColumn<bool>(
    'range_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("range_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isIntroducedMeta = const VerificationMeta(
    'isIntroduced',
  );
  @override
  late final GeneratedColumn<bool> isIntroduced = GeneratedColumn<bool>(
    'is_introduced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_introduced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isInvasiveMeta = const VerificationMeta(
    'isInvasive',
  );
  @override
  late final GeneratedColumn<bool> isInvasive = GeneratedColumn<bool>(
    'is_invasive',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_invasive" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rangeMapImageUrlMeta = const VerificationMeta(
    'rangeMapImageUrl',
  );
  @override
  late final GeneratedColumn<String> rangeMapImageUrl = GeneratedColumn<String>(
    'range_map_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FeedingBehavior?, String>
  feedingBehavior =
      GeneratedColumn<String>(
        'feeding_behavior',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<FeedingBehavior?>(
        $FishesTableTable.$converterfeedingBehavior,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<ActivityPeriod>, String>
  activityPeriods =
      GeneratedColumn<String>(
        'activity_periods',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<ActivityPeriod>>(
        $FishesTableTable.$converteractivityPeriods,
      );
  @override
  late final GeneratedColumnWithTypeConverter<SocialBehavior?, String>
  socialBehavior = GeneratedColumn<String>(
    'social_behavior',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<SocialBehavior?>($FishesTableTable.$convertersocialBehavior);
  @override
  late final GeneratedColumnWithTypeConverter<WinterBehavior?, String>
  winterBehavior = GeneratedColumn<String>(
    'winter_behavior',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<WinterBehavior?>($FishesTableTable.$converterwinterBehavior);
  @override
  late final GeneratedColumnWithTypeConverter<MigrationType?, String>
  migrationType = GeneratedColumn<String>(
    'migration_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<MigrationType?>($FishesTableTable.$convertermigrationType);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> preyItems =
      GeneratedColumn<String>(
        'prey_items',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<String>>($FishesTableTable.$converterpreyItems);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  habitsNote = GeneratedColumn<String>(
    'habits_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyMap,
  ).withConverter<Map<String, String>>($FishesTableTable.$converterhabitsNote);
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String>
  spawningMonths = GeneratedColumn<String>(
    'spawning_months',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<int>>($FishesTableTable.$converterspawningMonths);
  static const VerificationMeta _spawningTempLabelMeta = const VerificationMeta(
    'spawningTempLabel',
  );
  @override
  late final GeneratedColumn<String> spawningTempLabel =
      GeneratedColumn<String>(
        'spawning_temp_label',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _spawningTempMinCMeta = const VerificationMeta(
    'spawningTempMinC',
  );
  @override
  late final GeneratedColumn<double> spawningTempMinC = GeneratedColumn<double>(
    'spawning_temp_min_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spawningTempMaxCMeta = const VerificationMeta(
    'spawningTempMaxC',
  );
  @override
  late final GeneratedColumn<double> spawningTempMaxC = GeneratedColumn<double>(
    'spawning_temp_max_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  spawningSubstrate = GeneratedColumn<String>(
    'spawning_substrate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<String>>($FishesTableTable.$converterspawningSubstrate);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  spawningNote =
      GeneratedColumn<String>(
        'spawning_note',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, String>>(
        $FishesTableTable.$converterspawningNote,
      );
  static const VerificationMeta _minLengthCmMeta = const VerificationMeta(
    'minLengthCm',
  );
  @override
  late final GeneratedColumn<int> minLengthCm = GeneratedColumn<int>(
    'min_length_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxLengthCmMeta = const VerificationMeta(
    'maxLengthCm',
  );
  @override
  late final GeneratedColumn<int> maxLengthCm = GeneratedColumn<int>(
    'max_length_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgWeightMinKgMeta = const VerificationMeta(
    'avgWeightMinKg',
  );
  @override
  late final GeneratedColumn<double> avgWeightMinKg = GeneratedColumn<double>(
    'avg_weight_min_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgWeightMaxKgMeta = const VerificationMeta(
    'avgWeightMaxKg',
  );
  @override
  late final GeneratedColumn<double> avgWeightMaxKg = GeneratedColumn<double>(
    'avg_weight_max_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minLifespanYearsMeta = const VerificationMeta(
    'minLifespanYears',
  );
  @override
  late final GeneratedColumn<int> minLifespanYears = GeneratedColumn<int>(
    'min_lifespan_years',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxLifespanYearsMeta = const VerificationMeta(
    'maxLifespanYears',
  );
  @override
  late final GeneratedColumn<int> maxLifespanYears = GeneratedColumn<int>(
    'max_lifespan_years',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maturityAgeYearsMeta = const VerificationMeta(
    'maturityAgeYears',
  );
  @override
  late final GeneratedColumn<int> maturityAgeYears = GeneratedColumn<int>(
    'maturity_age_years',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordWeightKgMeta = const VerificationMeta(
    'recordWeightKg',
  );
  @override
  late final GeneratedColumn<double> recordWeightKg = GeneratedColumn<double>(
    'record_weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordLengthCmMeta = const VerificationMeta(
    'recordLengthCm',
  );
  @override
  late final GeneratedColumn<int> recordLengthCm = GeneratedColumn<int>(
    'record_length_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordSourceMeta = const VerificationMeta(
    'recordSource',
  );
  @override
  late final GeneratedColumn<String> recordSource = GeneratedColumn<String>(
    'record_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trophyWeightKgMeta = const VerificationMeta(
    'trophyWeightKg',
  );
  @override
  late final GeneratedColumn<double> trophyWeightKg = GeneratedColumn<double>(
    'trophy_weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  fishingMethods = GeneratedColumn<String>(
    'fishing_methods',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<String>>($FishesTableTable.$converterfishingMethods);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> baits =
      GeneratedColumn<String>(
        'baits',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<String>>($FishesTableTable.$converterbaits);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> lures =
      GeneratedColumn<String>(
        'lures',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<String>>($FishesTableTable.$converterlures);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  fishingTips = GeneratedColumn<String>(
    'fishing_tips',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyMap,
  ).withConverter<Map<String, String>>($FishesTableTable.$converterfishingTips);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  proTips =
      GeneratedColumn<String>(
        'pro_tips',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyMap,
      ).withConverter<Map<String, List<String>>>(
        $FishesTableTable.$converterproTips,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String> bestMonths =
      GeneratedColumn<String>(
        'best_months',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<int>>($FishesTableTable.$converterbestMonths);
  @override
  late final GeneratedColumnWithTypeConverter<List<ActivityPeriod>, String>
  bestTimeOfDay =
      GeneratedColumn<String>(
        'best_time_of_day',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<ActivityPeriod>>(
        $FishesTableTable.$converterbestTimeOfDay,
      );
  static const VerificationMeta _fishingDepthMinMMeta = const VerificationMeta(
    'fishingDepthMinM',
  );
  @override
  late final GeneratedColumn<double> fishingDepthMinM = GeneratedColumn<double>(
    'fishing_depth_min_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fishingDepthMaxMMeta = const VerificationMeta(
    'fishingDepthMaxM',
  );
  @override
  late final GeneratedColumn<double> fishingDepthMaxM = GeneratedColumn<double>(
    'fishing_depth_max_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biteTempMinCMeta = const VerificationMeta(
    'biteTempMinC',
  );
  @override
  late final GeneratedColumn<double> biteTempMinC = GeneratedColumn<double>(
    'bite_temp_min_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biteTempMaxCMeta = const VerificationMeta(
    'biteTempMaxC',
  );
  @override
  late final GeneratedColumn<double> biteTempMaxC = GeneratedColumn<double>(
    'bite_temp_max_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FishingDifficulty?, String>
  difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<FishingDifficulty?>($FishesTableTable.$converterdifficulty);
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String>
  biteActivityByMonth = GeneratedColumn<String>(
    'bite_activity_by_month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<int>>($FishesTableTable.$converterbiteActivityByMonth);
  static const VerificationMeta _referenceImageUrlMeta = const VerificationMeta(
    'referenceImageUrl',
  );
  @override
  late final GeneratedColumn<String> referenceImageUrl =
      GeneratedColumn<String>(
        'reference_image_url',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  galleryUrls = GeneratedColumn<String>(
    'gallery_urls',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<String>>($FishesTableTable.$convertergalleryUrls);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  habitatGalleryUrls = GeneratedColumn<String>(
    'habitat_gallery_urls',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: _emptyList,
  ).withConverter<List<String>>($FishesTableTable.$converterhabitatGalleryUrls);
  @override
  late final GeneratedColumnWithTypeConverter<
    List<ConfusableSpeciesModel>,
    String
  >
  confusableWith =
      GeneratedColumn<String>(
        'confusable_with',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: _emptyList,
      ).withConverter<List<ConfusableSpeciesModel>>(
        $FishesTableTable.$converterconfusableWith,
      );
  static const VerificationMeta _weightCoeffAMeta = const VerificationMeta(
    'weightCoeffA',
  );
  @override
  late final GeneratedColumn<double> weightCoeffA = GeneratedColumn<double>(
    'weight_coeff_a',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightExpBMeta = const VerificationMeta(
    'weightExpB',
  );
  @override
  late final GeneratedColumn<double> weightExpB = GeneratedColumn<double>(
    'weight_exp_b',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LengthMeasureType, String>
  lengthType = GeneratedColumn<String>(
    'length_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('TL'),
  ).withConverter<LengthMeasureType>($FishesTableTable.$converterlengthType);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    scientificName,
    taxonomyOrder,
    family,
    familyLatin,
    genus,
    waterSalinity,
    dietType,
    popularity,
    labels,
    aliases,
    shortDescription,
    fullDescription,
    identificationFeatures,
    safetyNote,
    iucnStatus,
    isProtected,
    protectionLevel,
    protectionNote,
    minCatchLengthCm,
    dailyBagLimitKg,
    dailyBagLimitCount,
    spawningBanMonths,
    spawningBanNote,
    releaseAboveKg,
    regulationsUrl,
    waterTypes,
    minDepthM,
    maxDepthM,
    bottomTypes,
    environmentDescription,
    flowPreference,
    habitatTempMinC,
    habitatTempMaxC,
    oxygenDemand,
    regions,
    rfRegionCodes,
    rangeDescription,
    rangeVerified,
    isIntroduced,
    isInvasive,
    rangeMapImageUrl,
    feedingBehavior,
    activityPeriods,
    socialBehavior,
    winterBehavior,
    migrationType,
    preyItems,
    habitsNote,
    spawningMonths,
    spawningTempLabel,
    spawningTempMinC,
    spawningTempMaxC,
    spawningSubstrate,
    spawningNote,
    minLengthCm,
    maxLengthCm,
    avgWeightMinKg,
    avgWeightMaxKg,
    minLifespanYears,
    maxLifespanYears,
    maturityAgeYears,
    recordWeightKg,
    recordLengthCm,
    recordSource,
    trophyWeightKg,
    fishingMethods,
    baits,
    lures,
    fishingTips,
    proTips,
    bestMonths,
    bestTimeOfDay,
    fishingDepthMinM,
    fishingDepthMaxM,
    biteTempMinC,
    biteTempMaxC,
    difficulty,
    biteActivityByMonth,
    referenceImageUrl,
    galleryUrls,
    habitatGalleryUrls,
    confusableWith,
    weightCoeffA,
    weightExpB,
    lengthType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_species';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scientificNameMeta);
    }
    if (data.containsKey('taxonomy_order')) {
      context.handle(
        _taxonomyOrderMeta,
        taxonomyOrder.isAcceptableOrUnknown(
          data['taxonomy_order']!,
          _taxonomyOrderMeta,
        ),
      );
    }
    if (data.containsKey('family')) {
      context.handle(
        _familyMeta,
        family.isAcceptableOrUnknown(data['family']!, _familyMeta),
      );
    }
    if (data.containsKey('family_latin')) {
      context.handle(
        _familyLatinMeta,
        familyLatin.isAcceptableOrUnknown(
          data['family_latin']!,
          _familyLatinMeta,
        ),
      );
    }
    if (data.containsKey('genus')) {
      context.handle(
        _genusMeta,
        genus.isAcceptableOrUnknown(data['genus']!, _genusMeta),
      );
    }
    if (data.containsKey('popularity')) {
      context.handle(
        _popularityMeta,
        popularity.isAcceptableOrUnknown(data['popularity']!, _popularityMeta),
      );
    }
    if (data.containsKey('is_protected')) {
      context.handle(
        _isProtectedMeta,
        isProtected.isAcceptableOrUnknown(
          data['is_protected']!,
          _isProtectedMeta,
        ),
      );
    }
    if (data.containsKey('min_catch_length_cm')) {
      context.handle(
        _minCatchLengthCmMeta,
        minCatchLengthCm.isAcceptableOrUnknown(
          data['min_catch_length_cm']!,
          _minCatchLengthCmMeta,
        ),
      );
    }
    if (data.containsKey('daily_bag_limit_kg')) {
      context.handle(
        _dailyBagLimitKgMeta,
        dailyBagLimitKg.isAcceptableOrUnknown(
          data['daily_bag_limit_kg']!,
          _dailyBagLimitKgMeta,
        ),
      );
    }
    if (data.containsKey('daily_bag_limit_count')) {
      context.handle(
        _dailyBagLimitCountMeta,
        dailyBagLimitCount.isAcceptableOrUnknown(
          data['daily_bag_limit_count']!,
          _dailyBagLimitCountMeta,
        ),
      );
    }
    if (data.containsKey('release_above_kg')) {
      context.handle(
        _releaseAboveKgMeta,
        releaseAboveKg.isAcceptableOrUnknown(
          data['release_above_kg']!,
          _releaseAboveKgMeta,
        ),
      );
    }
    if (data.containsKey('regulations_url')) {
      context.handle(
        _regulationsUrlMeta,
        regulationsUrl.isAcceptableOrUnknown(
          data['regulations_url']!,
          _regulationsUrlMeta,
        ),
      );
    }
    if (data.containsKey('min_depth_m')) {
      context.handle(
        _minDepthMMeta,
        minDepthM.isAcceptableOrUnknown(data['min_depth_m']!, _minDepthMMeta),
      );
    }
    if (data.containsKey('max_depth_m')) {
      context.handle(
        _maxDepthMMeta,
        maxDepthM.isAcceptableOrUnknown(data['max_depth_m']!, _maxDepthMMeta),
      );
    }
    if (data.containsKey('habitat_temp_min_c')) {
      context.handle(
        _habitatTempMinCMeta,
        habitatTempMinC.isAcceptableOrUnknown(
          data['habitat_temp_min_c']!,
          _habitatTempMinCMeta,
        ),
      );
    }
    if (data.containsKey('habitat_temp_max_c')) {
      context.handle(
        _habitatTempMaxCMeta,
        habitatTempMaxC.isAcceptableOrUnknown(
          data['habitat_temp_max_c']!,
          _habitatTempMaxCMeta,
        ),
      );
    }
    if (data.containsKey('range_verified')) {
      context.handle(
        _rangeVerifiedMeta,
        rangeVerified.isAcceptableOrUnknown(
          data['range_verified']!,
          _rangeVerifiedMeta,
        ),
      );
    }
    if (data.containsKey('is_introduced')) {
      context.handle(
        _isIntroducedMeta,
        isIntroduced.isAcceptableOrUnknown(
          data['is_introduced']!,
          _isIntroducedMeta,
        ),
      );
    }
    if (data.containsKey('is_invasive')) {
      context.handle(
        _isInvasiveMeta,
        isInvasive.isAcceptableOrUnknown(data['is_invasive']!, _isInvasiveMeta),
      );
    }
    if (data.containsKey('range_map_image_url')) {
      context.handle(
        _rangeMapImageUrlMeta,
        rangeMapImageUrl.isAcceptableOrUnknown(
          data['range_map_image_url']!,
          _rangeMapImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('spawning_temp_label')) {
      context.handle(
        _spawningTempLabelMeta,
        spawningTempLabel.isAcceptableOrUnknown(
          data['spawning_temp_label']!,
          _spawningTempLabelMeta,
        ),
      );
    }
    if (data.containsKey('spawning_temp_min_c')) {
      context.handle(
        _spawningTempMinCMeta,
        spawningTempMinC.isAcceptableOrUnknown(
          data['spawning_temp_min_c']!,
          _spawningTempMinCMeta,
        ),
      );
    }
    if (data.containsKey('spawning_temp_max_c')) {
      context.handle(
        _spawningTempMaxCMeta,
        spawningTempMaxC.isAcceptableOrUnknown(
          data['spawning_temp_max_c']!,
          _spawningTempMaxCMeta,
        ),
      );
    }
    if (data.containsKey('min_length_cm')) {
      context.handle(
        _minLengthCmMeta,
        minLengthCm.isAcceptableOrUnknown(
          data['min_length_cm']!,
          _minLengthCmMeta,
        ),
      );
    }
    if (data.containsKey('max_length_cm')) {
      context.handle(
        _maxLengthCmMeta,
        maxLengthCm.isAcceptableOrUnknown(
          data['max_length_cm']!,
          _maxLengthCmMeta,
        ),
      );
    }
    if (data.containsKey('avg_weight_min_kg')) {
      context.handle(
        _avgWeightMinKgMeta,
        avgWeightMinKg.isAcceptableOrUnknown(
          data['avg_weight_min_kg']!,
          _avgWeightMinKgMeta,
        ),
      );
    }
    if (data.containsKey('avg_weight_max_kg')) {
      context.handle(
        _avgWeightMaxKgMeta,
        avgWeightMaxKg.isAcceptableOrUnknown(
          data['avg_weight_max_kg']!,
          _avgWeightMaxKgMeta,
        ),
      );
    }
    if (data.containsKey('min_lifespan_years')) {
      context.handle(
        _minLifespanYearsMeta,
        minLifespanYears.isAcceptableOrUnknown(
          data['min_lifespan_years']!,
          _minLifespanYearsMeta,
        ),
      );
    }
    if (data.containsKey('max_lifespan_years')) {
      context.handle(
        _maxLifespanYearsMeta,
        maxLifespanYears.isAcceptableOrUnknown(
          data['max_lifespan_years']!,
          _maxLifespanYearsMeta,
        ),
      );
    }
    if (data.containsKey('maturity_age_years')) {
      context.handle(
        _maturityAgeYearsMeta,
        maturityAgeYears.isAcceptableOrUnknown(
          data['maturity_age_years']!,
          _maturityAgeYearsMeta,
        ),
      );
    }
    if (data.containsKey('record_weight_kg')) {
      context.handle(
        _recordWeightKgMeta,
        recordWeightKg.isAcceptableOrUnknown(
          data['record_weight_kg']!,
          _recordWeightKgMeta,
        ),
      );
    }
    if (data.containsKey('record_length_cm')) {
      context.handle(
        _recordLengthCmMeta,
        recordLengthCm.isAcceptableOrUnknown(
          data['record_length_cm']!,
          _recordLengthCmMeta,
        ),
      );
    }
    if (data.containsKey('record_source')) {
      context.handle(
        _recordSourceMeta,
        recordSource.isAcceptableOrUnknown(
          data['record_source']!,
          _recordSourceMeta,
        ),
      );
    }
    if (data.containsKey('trophy_weight_kg')) {
      context.handle(
        _trophyWeightKgMeta,
        trophyWeightKg.isAcceptableOrUnknown(
          data['trophy_weight_kg']!,
          _trophyWeightKgMeta,
        ),
      );
    }
    if (data.containsKey('fishing_depth_min_m')) {
      context.handle(
        _fishingDepthMinMMeta,
        fishingDepthMinM.isAcceptableOrUnknown(
          data['fishing_depth_min_m']!,
          _fishingDepthMinMMeta,
        ),
      );
    }
    if (data.containsKey('fishing_depth_max_m')) {
      context.handle(
        _fishingDepthMaxMMeta,
        fishingDepthMaxM.isAcceptableOrUnknown(
          data['fishing_depth_max_m']!,
          _fishingDepthMaxMMeta,
        ),
      );
    }
    if (data.containsKey('bite_temp_min_c')) {
      context.handle(
        _biteTempMinCMeta,
        biteTempMinC.isAcceptableOrUnknown(
          data['bite_temp_min_c']!,
          _biteTempMinCMeta,
        ),
      );
    }
    if (data.containsKey('bite_temp_max_c')) {
      context.handle(
        _biteTempMaxCMeta,
        biteTempMaxC.isAcceptableOrUnknown(
          data['bite_temp_max_c']!,
          _biteTempMaxCMeta,
        ),
      );
    }
    if (data.containsKey('reference_image_url')) {
      context.handle(
        _referenceImageUrlMeta,
        referenceImageUrl.isAcceptableOrUnknown(
          data['reference_image_url']!,
          _referenceImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('weight_coeff_a')) {
      context.handle(
        _weightCoeffAMeta,
        weightCoeffA.isAcceptableOrUnknown(
          data['weight_coeff_a']!,
          _weightCoeffAMeta,
        ),
      );
    }
    if (data.containsKey('weight_exp_b')) {
      context.handle(
        _weightExpBMeta,
        weightExpB.isAcceptableOrUnknown(
          data['weight_exp_b']!,
          _weightExpBMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      )!,
      taxonomyOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taxonomy_order'],
      ),
      family: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family'],
      ),
      familyLatin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_latin'],
      ),
      genus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genus'],
      ),
      waterSalinity: $FishesTableTable.$converterwaterSalinity.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}water_salinity'],
        )!,
      ),
      dietType: $FishesTableTable.$converterdietType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}diet_type'],
        )!,
      ),
      popularity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}popularity'],
      )!,
      labels: $FishesTableTable.$converterlabels.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}labels'],
        )!,
      ),
      aliases: $FishesTableTable.$converteraliases.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}aliases'],
        )!,
      ),
      shortDescription: $FishesTableTable.$convertershortDescription.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}short_description'],
        )!,
      ),
      fullDescription: $FishesTableTable.$converterfullDescription.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}full_description'],
        )!,
      ),
      identificationFeatures: $FishesTableTable.$converteridentificationFeatures
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}identification_features'],
            )!,
          ),
      safetyNote: $FishesTableTable.$convertersafetyNote.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}safety_note'],
        )!,
      ),
      iucnStatus: $FishesTableTable.$converteriucnStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}iucn_status'],
        )!,
      ),
      isProtected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_protected'],
      )!,
      protectionLevel: $FishesTableTable.$converterprotectionLevel.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}protection_level'],
        )!,
      ),
      protectionNote: $FishesTableTable.$converterprotectionNote.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}protection_note'],
        )!,
      ),
      minCatchLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_catch_length_cm'],
      ),
      dailyBagLimitKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_bag_limit_kg'],
      ),
      dailyBagLimitCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_bag_limit_count'],
      ),
      spawningBanMonths: $FishesTableTable.$converterspawningBanMonths.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}spawning_ban_months'],
        )!,
      ),
      spawningBanNote: $FishesTableTable.$converterspawningBanNote.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}spawning_ban_note'],
        )!,
      ),
      releaseAboveKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}release_above_kg'],
      ),
      regulationsUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}regulations_url'],
      ),
      waterTypes: $FishesTableTable.$converterwaterTypes.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}water_types'],
        )!,
      ),
      minDepthM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_depth_m'],
      ),
      maxDepthM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_depth_m'],
      ),
      bottomTypes: $FishesTableTable.$converterbottomTypes.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}bottom_types'],
        )!,
      ),
      environmentDescription: $FishesTableTable.$converterenvironmentDescription
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}environment_description'],
            )!,
          ),
      flowPreference: $FishesTableTable.$converterflowPreference.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}flow_preference'],
        ),
      ),
      habitatTempMinC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}habitat_temp_min_c'],
      ),
      habitatTempMaxC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}habitat_temp_max_c'],
      ),
      oxygenDemand: $FishesTableTable.$converteroxygenDemand.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}oxygen_demand'],
        ),
      ),
      regions: $FishesTableTable.$converterregions.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}regions'],
        )!,
      ),
      rfRegionCodes: $FishesTableTable.$converterrfRegionCodes.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rf_region_codes'],
        )!,
      ),
      rangeDescription: $FishesTableTable.$converterrangeDescription.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}range_description'],
        )!,
      ),
      rangeVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}range_verified'],
      )!,
      isIntroduced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_introduced'],
      )!,
      isInvasive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_invasive'],
      )!,
      rangeMapImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}range_map_image_url'],
      ),
      feedingBehavior: $FishesTableTable.$converterfeedingBehavior.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}feeding_behavior'],
        ),
      ),
      activityPeriods: $FishesTableTable.$converteractivityPeriods.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}activity_periods'],
        )!,
      ),
      socialBehavior: $FishesTableTable.$convertersocialBehavior.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}social_behavior'],
        ),
      ),
      winterBehavior: $FishesTableTable.$converterwinterBehavior.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}winter_behavior'],
        ),
      ),
      migrationType: $FishesTableTable.$convertermigrationType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}migration_type'],
        ),
      ),
      preyItems: $FishesTableTable.$converterpreyItems.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}prey_items'],
        )!,
      ),
      habitsNote: $FishesTableTable.$converterhabitsNote.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}habits_note'],
        )!,
      ),
      spawningMonths: $FishesTableTable.$converterspawningMonths.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}spawning_months'],
        )!,
      ),
      spawningTempLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spawning_temp_label'],
      ),
      spawningTempMinC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}spawning_temp_min_c'],
      ),
      spawningTempMaxC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}spawning_temp_max_c'],
      ),
      spawningSubstrate: $FishesTableTable.$converterspawningSubstrate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}spawning_substrate'],
        )!,
      ),
      spawningNote: $FishesTableTable.$converterspawningNote.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}spawning_note'],
        )!,
      ),
      minLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_length_cm'],
      ),
      maxLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_length_cm'],
      ),
      avgWeightMinKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_weight_min_kg'],
      ),
      avgWeightMaxKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_weight_max_kg'],
      ),
      minLifespanYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_lifespan_years'],
      ),
      maxLifespanYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_lifespan_years'],
      ),
      maturityAgeYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maturity_age_years'],
      ),
      recordWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}record_weight_kg'],
      ),
      recordLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_length_cm'],
      ),
      recordSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_source'],
      ),
      trophyWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}trophy_weight_kg'],
      ),
      fishingMethods: $FishesTableTable.$converterfishingMethods.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fishing_methods'],
        )!,
      ),
      baits: $FishesTableTable.$converterbaits.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}baits'],
        )!,
      ),
      lures: $FishesTableTable.$converterlures.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}lures'],
        )!,
      ),
      fishingTips: $FishesTableTable.$converterfishingTips.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fishing_tips'],
        )!,
      ),
      proTips: $FishesTableTable.$converterproTips.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}pro_tips'],
        )!,
      ),
      bestMonths: $FishesTableTable.$converterbestMonths.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}best_months'],
        )!,
      ),
      bestTimeOfDay: $FishesTableTable.$converterbestTimeOfDay.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}best_time_of_day'],
        )!,
      ),
      fishingDepthMinM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fishing_depth_min_m'],
      ),
      fishingDepthMaxM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fishing_depth_max_m'],
      ),
      biteTempMinC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bite_temp_min_c'],
      ),
      biteTempMaxC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bite_temp_max_c'],
      ),
      difficulty: $FishesTableTable.$converterdifficulty.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}difficulty'],
        ),
      ),
      biteActivityByMonth: $FishesTableTable.$converterbiteActivityByMonth
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}bite_activity_by_month'],
            )!,
          ),
      referenceImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_image_url'],
      ),
      galleryUrls: $FishesTableTable.$convertergalleryUrls.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}gallery_urls'],
        )!,
      ),
      habitatGalleryUrls: $FishesTableTable.$converterhabitatGalleryUrls
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}habitat_gallery_urls'],
            )!,
          ),
      confusableWith: $FishesTableTable.$converterconfusableWith.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}confusable_with'],
        )!,
      ),
      weightCoeffA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_coeff_a'],
      ),
      weightExpB: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_exp_b'],
      ),
      lengthType: $FishesTableTable.$converterlengthType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}length_type'],
        )!,
      ),
    );
  }

  @override
  $FishesTableTable createAlias(String alias) {
    return $FishesTableTable(attachedDatabase, alias);
  }

  static TypeConverter<WaterSalinity, String> $converterwaterSalinity =
      const CodedEnumConverter(WaterSalinity.values, WaterSalinity.freshwater);
  static TypeConverter<DietType, String> $converterdietType =
      const CodedEnumConverter(DietType.values, DietType.peaceful);
  static TypeConverter<Map<String, String>, String> $converterlabels =
      const StringMapConverter();
  static TypeConverter<Map<String, List<String>>, String> $converteraliases =
      const StringListMapConverter();
  static TypeConverter<Map<String, String>, String> $convertershortDescription =
      const StringMapConverter();
  static TypeConverter<Map<String, String>, String> $converterfullDescription =
      const StringMapConverter();
  static TypeConverter<Map<String, List<String>>, String>
  $converteridentificationFeatures = const StringListMapConverter();
  static TypeConverter<Map<String, String>, String> $convertersafetyNote =
      const StringMapConverter();
  static TypeConverter<IucnStatus, String> $converteriucnStatus =
      const CodedEnumConverter(IucnStatus.values, IucnStatus.notEvaluated);
  static TypeConverter<ProtectionLevel, String> $converterprotectionLevel =
      const CodedEnumConverter(ProtectionLevel.values, ProtectionLevel.none);
  static TypeConverter<Map<String, String>, String> $converterprotectionNote =
      const StringMapConverter();
  static TypeConverter<List<int>, String> $converterspawningBanMonths =
      const IntListConverter();
  static TypeConverter<Map<String, String>, String> $converterspawningBanNote =
      const StringMapConverter();
  static TypeConverter<List<WaterType>, String> $converterwaterTypes =
      const CodedEnumListConverter(WaterType.values);
  static TypeConverter<List<String>, String> $converterbottomTypes =
      const StringListConverter();
  static TypeConverter<Map<String, String>, String>
  $converterenvironmentDescription = const StringMapConverter();
  static TypeConverter<FlowPreference?, String?> $converterflowPreference =
      const NullableCodedEnumConverter(FlowPreference.values);
  static TypeConverter<OxygenDemand?, String?> $converteroxygenDemand =
      const NullableCodedEnumConverter(OxygenDemand.values);
  static TypeConverter<List<RegionPresenceModel>, String> $converterregions =
      const RegionPresenceListConverter();
  static TypeConverter<List<int>, String> $converterrfRegionCodes =
      const IntListConverter();
  static TypeConverter<Map<String, String>, String> $converterrangeDescription =
      const StringMapConverter();
  static TypeConverter<FeedingBehavior?, String?> $converterfeedingBehavior =
      const NullableCodedEnumConverter(FeedingBehavior.values);
  static TypeConverter<List<ActivityPeriod>, String> $converteractivityPeriods =
      const CodedEnumListConverter(ActivityPeriod.values);
  static TypeConverter<SocialBehavior?, String?> $convertersocialBehavior =
      const NullableCodedEnumConverter(SocialBehavior.values);
  static TypeConverter<WinterBehavior?, String?> $converterwinterBehavior =
      const NullableCodedEnumConverter(WinterBehavior.values);
  static TypeConverter<MigrationType?, String?> $convertermigrationType =
      const NullableCodedEnumConverter(MigrationType.values);
  static TypeConverter<List<String>, String> $converterpreyItems =
      const StringListConverter();
  static TypeConverter<Map<String, String>, String> $converterhabitsNote =
      const StringMapConverter();
  static TypeConverter<List<int>, String> $converterspawningMonths =
      const IntListConverter();
  static TypeConverter<List<String>, String> $converterspawningSubstrate =
      const StringListConverter();
  static TypeConverter<Map<String, String>, String> $converterspawningNote =
      const StringMapConverter();
  static TypeConverter<List<String>, String> $converterfishingMethods =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterbaits =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterlures =
      const StringListConverter();
  static TypeConverter<Map<String, String>, String> $converterfishingTips =
      const StringMapConverter();
  static TypeConverter<Map<String, List<String>>, String> $converterproTips =
      const StringListMapConverter();
  static TypeConverter<List<int>, String> $converterbestMonths =
      const IntListConverter();
  static TypeConverter<List<ActivityPeriod>, String> $converterbestTimeOfDay =
      const CodedEnumListConverter(ActivityPeriod.values);
  static TypeConverter<FishingDifficulty?, String?> $converterdifficulty =
      const NullableCodedEnumConverter(FishingDifficulty.values);
  static TypeConverter<List<int>, String> $converterbiteActivityByMonth =
      const IntListConverter();
  static TypeConverter<List<String>, String> $convertergalleryUrls =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterhabitatGalleryUrls =
      const StringListConverter();
  static TypeConverter<List<ConfusableSpeciesModel>, String>
  $converterconfusableWith = const ConfusableSpeciesListConverter();
  static TypeConverter<LengthMeasureType, String> $converterlengthType =
      const CodedEnumConverter(
        LengthMeasureType.values,
        LengthMeasureType.total,
      );
}

class FishesTableData extends DataClass implements Insertable<FishesTableData> {
  final int id;
  final String code;
  final String scientificName;
  final String? taxonomyOrder;
  final String? family;
  final String? familyLatin;
  final String? genus;
  final WaterSalinity waterSalinity;
  final DietType dietType;
  final int popularity;
  final Map<String, String> labels;
  final Map<String, List<String>> aliases;
  final Map<String, String> shortDescription;
  final Map<String, String> fullDescription;
  final Map<String, List<String>> identificationFeatures;
  final Map<String, String> safetyNote;
  final IucnStatus iucnStatus;
  final bool isProtected;
  final ProtectionLevel protectionLevel;
  final Map<String, String> protectionNote;
  final int? minCatchLengthCm;
  final double? dailyBagLimitKg;
  final int? dailyBagLimitCount;
  final List<int> spawningBanMonths;
  final Map<String, String> spawningBanNote;
  final double? releaseAboveKg;
  final String? regulationsUrl;
  final List<WaterType> waterTypes;
  final double? minDepthM;
  final double? maxDepthM;
  final List<String> bottomTypes;
  final Map<String, String> environmentDescription;
  final FlowPreference? flowPreference;
  final double? habitatTempMinC;
  final double? habitatTempMaxC;
  final OxygenDemand? oxygenDemand;
  final List<RegionPresenceModel> regions;
  final List<int> rfRegionCodes;
  final Map<String, String> rangeDescription;
  final bool rangeVerified;
  final bool isIntroduced;
  final bool isInvasive;
  final String? rangeMapImageUrl;
  final FeedingBehavior? feedingBehavior;
  final List<ActivityPeriod> activityPeriods;
  final SocialBehavior? socialBehavior;
  final WinterBehavior? winterBehavior;
  final MigrationType? migrationType;
  final List<String> preyItems;
  final Map<String, String> habitsNote;
  final List<int> spawningMonths;
  final String? spawningTempLabel;
  final double? spawningTempMinC;
  final double? spawningTempMaxC;
  final List<String> spawningSubstrate;
  final Map<String, String> spawningNote;
  final int? minLengthCm;
  final int? maxLengthCm;
  final double? avgWeightMinKg;
  final double? avgWeightMaxKg;
  final int? minLifespanYears;
  final int? maxLifespanYears;
  final int? maturityAgeYears;
  final double? recordWeightKg;
  final int? recordLengthCm;
  final String? recordSource;
  final double? trophyWeightKg;
  final List<String> fishingMethods;
  final List<String> baits;
  final List<String> lures;
  final Map<String, String> fishingTips;
  final Map<String, List<String>> proTips;
  final List<int> bestMonths;
  final List<ActivityPeriod> bestTimeOfDay;
  final double? fishingDepthMinM;
  final double? fishingDepthMaxM;
  final double? biteTempMinC;
  final double? biteTempMaxC;
  final FishingDifficulty? difficulty;
  final List<int> biteActivityByMonth;
  final String? referenceImageUrl;
  final List<String> galleryUrls;
  final List<String> habitatGalleryUrls;
  final List<ConfusableSpeciesModel> confusableWith;
  final double? weightCoeffA;
  final double? weightExpB;
  final LengthMeasureType lengthType;
  const FishesTableData({
    required this.id,
    required this.code,
    required this.scientificName,
    this.taxonomyOrder,
    this.family,
    this.familyLatin,
    this.genus,
    required this.waterSalinity,
    required this.dietType,
    required this.popularity,
    required this.labels,
    required this.aliases,
    required this.shortDescription,
    required this.fullDescription,
    required this.identificationFeatures,
    required this.safetyNote,
    required this.iucnStatus,
    required this.isProtected,
    required this.protectionLevel,
    required this.protectionNote,
    this.minCatchLengthCm,
    this.dailyBagLimitKg,
    this.dailyBagLimitCount,
    required this.spawningBanMonths,
    required this.spawningBanNote,
    this.releaseAboveKg,
    this.regulationsUrl,
    required this.waterTypes,
    this.minDepthM,
    this.maxDepthM,
    required this.bottomTypes,
    required this.environmentDescription,
    this.flowPreference,
    this.habitatTempMinC,
    this.habitatTempMaxC,
    this.oxygenDemand,
    required this.regions,
    required this.rfRegionCodes,
    required this.rangeDescription,
    required this.rangeVerified,
    required this.isIntroduced,
    required this.isInvasive,
    this.rangeMapImageUrl,
    this.feedingBehavior,
    required this.activityPeriods,
    this.socialBehavior,
    this.winterBehavior,
    this.migrationType,
    required this.preyItems,
    required this.habitsNote,
    required this.spawningMonths,
    this.spawningTempLabel,
    this.spawningTempMinC,
    this.spawningTempMaxC,
    required this.spawningSubstrate,
    required this.spawningNote,
    this.minLengthCm,
    this.maxLengthCm,
    this.avgWeightMinKg,
    this.avgWeightMaxKg,
    this.minLifespanYears,
    this.maxLifespanYears,
    this.maturityAgeYears,
    this.recordWeightKg,
    this.recordLengthCm,
    this.recordSource,
    this.trophyWeightKg,
    required this.fishingMethods,
    required this.baits,
    required this.lures,
    required this.fishingTips,
    required this.proTips,
    required this.bestMonths,
    required this.bestTimeOfDay,
    this.fishingDepthMinM,
    this.fishingDepthMaxM,
    this.biteTempMinC,
    this.biteTempMaxC,
    this.difficulty,
    required this.biteActivityByMonth,
    this.referenceImageUrl,
    required this.galleryUrls,
    required this.habitatGalleryUrls,
    required this.confusableWith,
    this.weightCoeffA,
    this.weightExpB,
    required this.lengthType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['scientific_name'] = Variable<String>(scientificName);
    if (!nullToAbsent || taxonomyOrder != null) {
      map['taxonomy_order'] = Variable<String>(taxonomyOrder);
    }
    if (!nullToAbsent || family != null) {
      map['family'] = Variable<String>(family);
    }
    if (!nullToAbsent || familyLatin != null) {
      map['family_latin'] = Variable<String>(familyLatin);
    }
    if (!nullToAbsent || genus != null) {
      map['genus'] = Variable<String>(genus);
    }
    {
      map['water_salinity'] = Variable<String>(
        $FishesTableTable.$converterwaterSalinity.toSql(waterSalinity),
      );
    }
    {
      map['diet_type'] = Variable<String>(
        $FishesTableTable.$converterdietType.toSql(dietType),
      );
    }
    map['popularity'] = Variable<int>(popularity);
    {
      map['labels'] = Variable<String>(
        $FishesTableTable.$converterlabels.toSql(labels),
      );
    }
    {
      map['aliases'] = Variable<String>(
        $FishesTableTable.$converteraliases.toSql(aliases),
      );
    }
    {
      map['short_description'] = Variable<String>(
        $FishesTableTable.$convertershortDescription.toSql(shortDescription),
      );
    }
    {
      map['full_description'] = Variable<String>(
        $FishesTableTable.$converterfullDescription.toSql(fullDescription),
      );
    }
    {
      map['identification_features'] = Variable<String>(
        $FishesTableTable.$converteridentificationFeatures.toSql(
          identificationFeatures,
        ),
      );
    }
    {
      map['safety_note'] = Variable<String>(
        $FishesTableTable.$convertersafetyNote.toSql(safetyNote),
      );
    }
    {
      map['iucn_status'] = Variable<String>(
        $FishesTableTable.$converteriucnStatus.toSql(iucnStatus),
      );
    }
    map['is_protected'] = Variable<bool>(isProtected);
    {
      map['protection_level'] = Variable<String>(
        $FishesTableTable.$converterprotectionLevel.toSql(protectionLevel),
      );
    }
    {
      map['protection_note'] = Variable<String>(
        $FishesTableTable.$converterprotectionNote.toSql(protectionNote),
      );
    }
    if (!nullToAbsent || minCatchLengthCm != null) {
      map['min_catch_length_cm'] = Variable<int>(minCatchLengthCm);
    }
    if (!nullToAbsent || dailyBagLimitKg != null) {
      map['daily_bag_limit_kg'] = Variable<double>(dailyBagLimitKg);
    }
    if (!nullToAbsent || dailyBagLimitCount != null) {
      map['daily_bag_limit_count'] = Variable<int>(dailyBagLimitCount);
    }
    {
      map['spawning_ban_months'] = Variable<String>(
        $FishesTableTable.$converterspawningBanMonths.toSql(spawningBanMonths),
      );
    }
    {
      map['spawning_ban_note'] = Variable<String>(
        $FishesTableTable.$converterspawningBanNote.toSql(spawningBanNote),
      );
    }
    if (!nullToAbsent || releaseAboveKg != null) {
      map['release_above_kg'] = Variable<double>(releaseAboveKg);
    }
    if (!nullToAbsent || regulationsUrl != null) {
      map['regulations_url'] = Variable<String>(regulationsUrl);
    }
    {
      map['water_types'] = Variable<String>(
        $FishesTableTable.$converterwaterTypes.toSql(waterTypes),
      );
    }
    if (!nullToAbsent || minDepthM != null) {
      map['min_depth_m'] = Variable<double>(minDepthM);
    }
    if (!nullToAbsent || maxDepthM != null) {
      map['max_depth_m'] = Variable<double>(maxDepthM);
    }
    {
      map['bottom_types'] = Variable<String>(
        $FishesTableTable.$converterbottomTypes.toSql(bottomTypes),
      );
    }
    {
      map['environment_description'] = Variable<String>(
        $FishesTableTable.$converterenvironmentDescription.toSql(
          environmentDescription,
        ),
      );
    }
    if (!nullToAbsent || flowPreference != null) {
      map['flow_preference'] = Variable<String>(
        $FishesTableTable.$converterflowPreference.toSql(flowPreference),
      );
    }
    if (!nullToAbsent || habitatTempMinC != null) {
      map['habitat_temp_min_c'] = Variable<double>(habitatTempMinC);
    }
    if (!nullToAbsent || habitatTempMaxC != null) {
      map['habitat_temp_max_c'] = Variable<double>(habitatTempMaxC);
    }
    if (!nullToAbsent || oxygenDemand != null) {
      map['oxygen_demand'] = Variable<String>(
        $FishesTableTable.$converteroxygenDemand.toSql(oxygenDemand),
      );
    }
    {
      map['regions'] = Variable<String>(
        $FishesTableTable.$converterregions.toSql(regions),
      );
    }
    {
      map['rf_region_codes'] = Variable<String>(
        $FishesTableTable.$converterrfRegionCodes.toSql(rfRegionCodes),
      );
    }
    {
      map['range_description'] = Variable<String>(
        $FishesTableTable.$converterrangeDescription.toSql(rangeDescription),
      );
    }
    map['range_verified'] = Variable<bool>(rangeVerified);
    map['is_introduced'] = Variable<bool>(isIntroduced);
    map['is_invasive'] = Variable<bool>(isInvasive);
    if (!nullToAbsent || rangeMapImageUrl != null) {
      map['range_map_image_url'] = Variable<String>(rangeMapImageUrl);
    }
    if (!nullToAbsent || feedingBehavior != null) {
      map['feeding_behavior'] = Variable<String>(
        $FishesTableTable.$converterfeedingBehavior.toSql(feedingBehavior),
      );
    }
    {
      map['activity_periods'] = Variable<String>(
        $FishesTableTable.$converteractivityPeriods.toSql(activityPeriods),
      );
    }
    if (!nullToAbsent || socialBehavior != null) {
      map['social_behavior'] = Variable<String>(
        $FishesTableTable.$convertersocialBehavior.toSql(socialBehavior),
      );
    }
    if (!nullToAbsent || winterBehavior != null) {
      map['winter_behavior'] = Variable<String>(
        $FishesTableTable.$converterwinterBehavior.toSql(winterBehavior),
      );
    }
    if (!nullToAbsent || migrationType != null) {
      map['migration_type'] = Variable<String>(
        $FishesTableTable.$convertermigrationType.toSql(migrationType),
      );
    }
    {
      map['prey_items'] = Variable<String>(
        $FishesTableTable.$converterpreyItems.toSql(preyItems),
      );
    }
    {
      map['habits_note'] = Variable<String>(
        $FishesTableTable.$converterhabitsNote.toSql(habitsNote),
      );
    }
    {
      map['spawning_months'] = Variable<String>(
        $FishesTableTable.$converterspawningMonths.toSql(spawningMonths),
      );
    }
    if (!nullToAbsent || spawningTempLabel != null) {
      map['spawning_temp_label'] = Variable<String>(spawningTempLabel);
    }
    if (!nullToAbsent || spawningTempMinC != null) {
      map['spawning_temp_min_c'] = Variable<double>(spawningTempMinC);
    }
    if (!nullToAbsent || spawningTempMaxC != null) {
      map['spawning_temp_max_c'] = Variable<double>(spawningTempMaxC);
    }
    {
      map['spawning_substrate'] = Variable<String>(
        $FishesTableTable.$converterspawningSubstrate.toSql(spawningSubstrate),
      );
    }
    {
      map['spawning_note'] = Variable<String>(
        $FishesTableTable.$converterspawningNote.toSql(spawningNote),
      );
    }
    if (!nullToAbsent || minLengthCm != null) {
      map['min_length_cm'] = Variable<int>(minLengthCm);
    }
    if (!nullToAbsent || maxLengthCm != null) {
      map['max_length_cm'] = Variable<int>(maxLengthCm);
    }
    if (!nullToAbsent || avgWeightMinKg != null) {
      map['avg_weight_min_kg'] = Variable<double>(avgWeightMinKg);
    }
    if (!nullToAbsent || avgWeightMaxKg != null) {
      map['avg_weight_max_kg'] = Variable<double>(avgWeightMaxKg);
    }
    if (!nullToAbsent || minLifespanYears != null) {
      map['min_lifespan_years'] = Variable<int>(minLifespanYears);
    }
    if (!nullToAbsent || maxLifespanYears != null) {
      map['max_lifespan_years'] = Variable<int>(maxLifespanYears);
    }
    if (!nullToAbsent || maturityAgeYears != null) {
      map['maturity_age_years'] = Variable<int>(maturityAgeYears);
    }
    if (!nullToAbsent || recordWeightKg != null) {
      map['record_weight_kg'] = Variable<double>(recordWeightKg);
    }
    if (!nullToAbsent || recordLengthCm != null) {
      map['record_length_cm'] = Variable<int>(recordLengthCm);
    }
    if (!nullToAbsent || recordSource != null) {
      map['record_source'] = Variable<String>(recordSource);
    }
    if (!nullToAbsent || trophyWeightKg != null) {
      map['trophy_weight_kg'] = Variable<double>(trophyWeightKg);
    }
    {
      map['fishing_methods'] = Variable<String>(
        $FishesTableTable.$converterfishingMethods.toSql(fishingMethods),
      );
    }
    {
      map['baits'] = Variable<String>(
        $FishesTableTable.$converterbaits.toSql(baits),
      );
    }
    {
      map['lures'] = Variable<String>(
        $FishesTableTable.$converterlures.toSql(lures),
      );
    }
    {
      map['fishing_tips'] = Variable<String>(
        $FishesTableTable.$converterfishingTips.toSql(fishingTips),
      );
    }
    {
      map['pro_tips'] = Variable<String>(
        $FishesTableTable.$converterproTips.toSql(proTips),
      );
    }
    {
      map['best_months'] = Variable<String>(
        $FishesTableTable.$converterbestMonths.toSql(bestMonths),
      );
    }
    {
      map['best_time_of_day'] = Variable<String>(
        $FishesTableTable.$converterbestTimeOfDay.toSql(bestTimeOfDay),
      );
    }
    if (!nullToAbsent || fishingDepthMinM != null) {
      map['fishing_depth_min_m'] = Variable<double>(fishingDepthMinM);
    }
    if (!nullToAbsent || fishingDepthMaxM != null) {
      map['fishing_depth_max_m'] = Variable<double>(fishingDepthMaxM);
    }
    if (!nullToAbsent || biteTempMinC != null) {
      map['bite_temp_min_c'] = Variable<double>(biteTempMinC);
    }
    if (!nullToAbsent || biteTempMaxC != null) {
      map['bite_temp_max_c'] = Variable<double>(biteTempMaxC);
    }
    if (!nullToAbsent || difficulty != null) {
      map['difficulty'] = Variable<String>(
        $FishesTableTable.$converterdifficulty.toSql(difficulty),
      );
    }
    {
      map['bite_activity_by_month'] = Variable<String>(
        $FishesTableTable.$converterbiteActivityByMonth.toSql(
          biteActivityByMonth,
        ),
      );
    }
    if (!nullToAbsent || referenceImageUrl != null) {
      map['reference_image_url'] = Variable<String>(referenceImageUrl);
    }
    {
      map['gallery_urls'] = Variable<String>(
        $FishesTableTable.$convertergalleryUrls.toSql(galleryUrls),
      );
    }
    {
      map['habitat_gallery_urls'] = Variable<String>(
        $FishesTableTable.$converterhabitatGalleryUrls.toSql(
          habitatGalleryUrls,
        ),
      );
    }
    {
      map['confusable_with'] = Variable<String>(
        $FishesTableTable.$converterconfusableWith.toSql(confusableWith),
      );
    }
    if (!nullToAbsent || weightCoeffA != null) {
      map['weight_coeff_a'] = Variable<double>(weightCoeffA);
    }
    if (!nullToAbsent || weightExpB != null) {
      map['weight_exp_b'] = Variable<double>(weightExpB);
    }
    {
      map['length_type'] = Variable<String>(
        $FishesTableTable.$converterlengthType.toSql(lengthType),
      );
    }
    return map;
  }

  FishesTableCompanion toCompanion(bool nullToAbsent) {
    return FishesTableCompanion(
      id: Value(id),
      code: Value(code),
      scientificName: Value(scientificName),
      taxonomyOrder: taxonomyOrder == null && nullToAbsent
          ? const Value.absent()
          : Value(taxonomyOrder),
      family: family == null && nullToAbsent
          ? const Value.absent()
          : Value(family),
      familyLatin: familyLatin == null && nullToAbsent
          ? const Value.absent()
          : Value(familyLatin),
      genus: genus == null && nullToAbsent
          ? const Value.absent()
          : Value(genus),
      waterSalinity: Value(waterSalinity),
      dietType: Value(dietType),
      popularity: Value(popularity),
      labels: Value(labels),
      aliases: Value(aliases),
      shortDescription: Value(shortDescription),
      fullDescription: Value(fullDescription),
      identificationFeatures: Value(identificationFeatures),
      safetyNote: Value(safetyNote),
      iucnStatus: Value(iucnStatus),
      isProtected: Value(isProtected),
      protectionLevel: Value(protectionLevel),
      protectionNote: Value(protectionNote),
      minCatchLengthCm: minCatchLengthCm == null && nullToAbsent
          ? const Value.absent()
          : Value(minCatchLengthCm),
      dailyBagLimitKg: dailyBagLimitKg == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyBagLimitKg),
      dailyBagLimitCount: dailyBagLimitCount == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyBagLimitCount),
      spawningBanMonths: Value(spawningBanMonths),
      spawningBanNote: Value(spawningBanNote),
      releaseAboveKg: releaseAboveKg == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseAboveKg),
      regulationsUrl: regulationsUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(regulationsUrl),
      waterTypes: Value(waterTypes),
      minDepthM: minDepthM == null && nullToAbsent
          ? const Value.absent()
          : Value(minDepthM),
      maxDepthM: maxDepthM == null && nullToAbsent
          ? const Value.absent()
          : Value(maxDepthM),
      bottomTypes: Value(bottomTypes),
      environmentDescription: Value(environmentDescription),
      flowPreference: flowPreference == null && nullToAbsent
          ? const Value.absent()
          : Value(flowPreference),
      habitatTempMinC: habitatTempMinC == null && nullToAbsent
          ? const Value.absent()
          : Value(habitatTempMinC),
      habitatTempMaxC: habitatTempMaxC == null && nullToAbsent
          ? const Value.absent()
          : Value(habitatTempMaxC),
      oxygenDemand: oxygenDemand == null && nullToAbsent
          ? const Value.absent()
          : Value(oxygenDemand),
      regions: Value(regions),
      rfRegionCodes: Value(rfRegionCodes),
      rangeDescription: Value(rangeDescription),
      rangeVerified: Value(rangeVerified),
      isIntroduced: Value(isIntroduced),
      isInvasive: Value(isInvasive),
      rangeMapImageUrl: rangeMapImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(rangeMapImageUrl),
      feedingBehavior: feedingBehavior == null && nullToAbsent
          ? const Value.absent()
          : Value(feedingBehavior),
      activityPeriods: Value(activityPeriods),
      socialBehavior: socialBehavior == null && nullToAbsent
          ? const Value.absent()
          : Value(socialBehavior),
      winterBehavior: winterBehavior == null && nullToAbsent
          ? const Value.absent()
          : Value(winterBehavior),
      migrationType: migrationType == null && nullToAbsent
          ? const Value.absent()
          : Value(migrationType),
      preyItems: Value(preyItems),
      habitsNote: Value(habitsNote),
      spawningMonths: Value(spawningMonths),
      spawningTempLabel: spawningTempLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(spawningTempLabel),
      spawningTempMinC: spawningTempMinC == null && nullToAbsent
          ? const Value.absent()
          : Value(spawningTempMinC),
      spawningTempMaxC: spawningTempMaxC == null && nullToAbsent
          ? const Value.absent()
          : Value(spawningTempMaxC),
      spawningSubstrate: Value(spawningSubstrate),
      spawningNote: Value(spawningNote),
      minLengthCm: minLengthCm == null && nullToAbsent
          ? const Value.absent()
          : Value(minLengthCm),
      maxLengthCm: maxLengthCm == null && nullToAbsent
          ? const Value.absent()
          : Value(maxLengthCm),
      avgWeightMinKg: avgWeightMinKg == null && nullToAbsent
          ? const Value.absent()
          : Value(avgWeightMinKg),
      avgWeightMaxKg: avgWeightMaxKg == null && nullToAbsent
          ? const Value.absent()
          : Value(avgWeightMaxKg),
      minLifespanYears: minLifespanYears == null && nullToAbsent
          ? const Value.absent()
          : Value(minLifespanYears),
      maxLifespanYears: maxLifespanYears == null && nullToAbsent
          ? const Value.absent()
          : Value(maxLifespanYears),
      maturityAgeYears: maturityAgeYears == null && nullToAbsent
          ? const Value.absent()
          : Value(maturityAgeYears),
      recordWeightKg: recordWeightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(recordWeightKg),
      recordLengthCm: recordLengthCm == null && nullToAbsent
          ? const Value.absent()
          : Value(recordLengthCm),
      recordSource: recordSource == null && nullToAbsent
          ? const Value.absent()
          : Value(recordSource),
      trophyWeightKg: trophyWeightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(trophyWeightKg),
      fishingMethods: Value(fishingMethods),
      baits: Value(baits),
      lures: Value(lures),
      fishingTips: Value(fishingTips),
      proTips: Value(proTips),
      bestMonths: Value(bestMonths),
      bestTimeOfDay: Value(bestTimeOfDay),
      fishingDepthMinM: fishingDepthMinM == null && nullToAbsent
          ? const Value.absent()
          : Value(fishingDepthMinM),
      fishingDepthMaxM: fishingDepthMaxM == null && nullToAbsent
          ? const Value.absent()
          : Value(fishingDepthMaxM),
      biteTempMinC: biteTempMinC == null && nullToAbsent
          ? const Value.absent()
          : Value(biteTempMinC),
      biteTempMaxC: biteTempMaxC == null && nullToAbsent
          ? const Value.absent()
          : Value(biteTempMaxC),
      difficulty: difficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(difficulty),
      biteActivityByMonth: Value(biteActivityByMonth),
      referenceImageUrl: referenceImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceImageUrl),
      galleryUrls: Value(galleryUrls),
      habitatGalleryUrls: Value(habitatGalleryUrls),
      confusableWith: Value(confusableWith),
      weightCoeffA: weightCoeffA == null && nullToAbsent
          ? const Value.absent()
          : Value(weightCoeffA),
      weightExpB: weightExpB == null && nullToAbsent
          ? const Value.absent()
          : Value(weightExpB),
      lengthType: Value(lengthType),
    );
  }

  factory FishesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishesTableData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      scientificName: serializer.fromJson<String>(json['scientificName']),
      taxonomyOrder: serializer.fromJson<String?>(json['taxonomyOrder']),
      family: serializer.fromJson<String?>(json['family']),
      familyLatin: serializer.fromJson<String?>(json['familyLatin']),
      genus: serializer.fromJson<String?>(json['genus']),
      waterSalinity: serializer.fromJson<WaterSalinity>(json['waterSalinity']),
      dietType: serializer.fromJson<DietType>(json['dietType']),
      popularity: serializer.fromJson<int>(json['popularity']),
      labels: serializer.fromJson<Map<String, String>>(json['labels']),
      aliases: serializer.fromJson<Map<String, List<String>>>(json['aliases']),
      shortDescription: serializer.fromJson<Map<String, String>>(
        json['shortDescription'],
      ),
      fullDescription: serializer.fromJson<Map<String, String>>(
        json['fullDescription'],
      ),
      identificationFeatures: serializer.fromJson<Map<String, List<String>>>(
        json['identificationFeatures'],
      ),
      safetyNote: serializer.fromJson<Map<String, String>>(json['safetyNote']),
      iucnStatus: serializer.fromJson<IucnStatus>(json['iucnStatus']),
      isProtected: serializer.fromJson<bool>(json['isProtected']),
      protectionLevel: serializer.fromJson<ProtectionLevel>(
        json['protectionLevel'],
      ),
      protectionNote: serializer.fromJson<Map<String, String>>(
        json['protectionNote'],
      ),
      minCatchLengthCm: serializer.fromJson<int?>(json['minCatchLengthCm']),
      dailyBagLimitKg: serializer.fromJson<double?>(json['dailyBagLimitKg']),
      dailyBagLimitCount: serializer.fromJson<int?>(json['dailyBagLimitCount']),
      spawningBanMonths: serializer.fromJson<List<int>>(
        json['spawningBanMonths'],
      ),
      spawningBanNote: serializer.fromJson<Map<String, String>>(
        json['spawningBanNote'],
      ),
      releaseAboveKg: serializer.fromJson<double?>(json['releaseAboveKg']),
      regulationsUrl: serializer.fromJson<String?>(json['regulationsUrl']),
      waterTypes: serializer.fromJson<List<WaterType>>(json['waterTypes']),
      minDepthM: serializer.fromJson<double?>(json['minDepthM']),
      maxDepthM: serializer.fromJson<double?>(json['maxDepthM']),
      bottomTypes: serializer.fromJson<List<String>>(json['bottomTypes']),
      environmentDescription: serializer.fromJson<Map<String, String>>(
        json['environmentDescription'],
      ),
      flowPreference: serializer.fromJson<FlowPreference?>(
        json['flowPreference'],
      ),
      habitatTempMinC: serializer.fromJson<double?>(json['habitatTempMinC']),
      habitatTempMaxC: serializer.fromJson<double?>(json['habitatTempMaxC']),
      oxygenDemand: serializer.fromJson<OxygenDemand?>(json['oxygenDemand']),
      regions: serializer.fromJson<List<RegionPresenceModel>>(json['regions']),
      rfRegionCodes: serializer.fromJson<List<int>>(json['rfRegionCodes']),
      rangeDescription: serializer.fromJson<Map<String, String>>(
        json['rangeDescription'],
      ),
      rangeVerified: serializer.fromJson<bool>(json['rangeVerified']),
      isIntroduced: serializer.fromJson<bool>(json['isIntroduced']),
      isInvasive: serializer.fromJson<bool>(json['isInvasive']),
      rangeMapImageUrl: serializer.fromJson<String?>(json['rangeMapImageUrl']),
      feedingBehavior: serializer.fromJson<FeedingBehavior?>(
        json['feedingBehavior'],
      ),
      activityPeriods: serializer.fromJson<List<ActivityPeriod>>(
        json['activityPeriods'],
      ),
      socialBehavior: serializer.fromJson<SocialBehavior?>(
        json['socialBehavior'],
      ),
      winterBehavior: serializer.fromJson<WinterBehavior?>(
        json['winterBehavior'],
      ),
      migrationType: serializer.fromJson<MigrationType?>(json['migrationType']),
      preyItems: serializer.fromJson<List<String>>(json['preyItems']),
      habitsNote: serializer.fromJson<Map<String, String>>(json['habitsNote']),
      spawningMonths: serializer.fromJson<List<int>>(json['spawningMonths']),
      spawningTempLabel: serializer.fromJson<String?>(
        json['spawningTempLabel'],
      ),
      spawningTempMinC: serializer.fromJson<double?>(json['spawningTempMinC']),
      spawningTempMaxC: serializer.fromJson<double?>(json['spawningTempMaxC']),
      spawningSubstrate: serializer.fromJson<List<String>>(
        json['spawningSubstrate'],
      ),
      spawningNote: serializer.fromJson<Map<String, String>>(
        json['spawningNote'],
      ),
      minLengthCm: serializer.fromJson<int?>(json['minLengthCm']),
      maxLengthCm: serializer.fromJson<int?>(json['maxLengthCm']),
      avgWeightMinKg: serializer.fromJson<double?>(json['avgWeightMinKg']),
      avgWeightMaxKg: serializer.fromJson<double?>(json['avgWeightMaxKg']),
      minLifespanYears: serializer.fromJson<int?>(json['minLifespanYears']),
      maxLifespanYears: serializer.fromJson<int?>(json['maxLifespanYears']),
      maturityAgeYears: serializer.fromJson<int?>(json['maturityAgeYears']),
      recordWeightKg: serializer.fromJson<double?>(json['recordWeightKg']),
      recordLengthCm: serializer.fromJson<int?>(json['recordLengthCm']),
      recordSource: serializer.fromJson<String?>(json['recordSource']),
      trophyWeightKg: serializer.fromJson<double?>(json['trophyWeightKg']),
      fishingMethods: serializer.fromJson<List<String>>(json['fishingMethods']),
      baits: serializer.fromJson<List<String>>(json['baits']),
      lures: serializer.fromJson<List<String>>(json['lures']),
      fishingTips: serializer.fromJson<Map<String, String>>(
        json['fishingTips'],
      ),
      proTips: serializer.fromJson<Map<String, List<String>>>(json['proTips']),
      bestMonths: serializer.fromJson<List<int>>(json['bestMonths']),
      bestTimeOfDay: serializer.fromJson<List<ActivityPeriod>>(
        json['bestTimeOfDay'],
      ),
      fishingDepthMinM: serializer.fromJson<double?>(json['fishingDepthMinM']),
      fishingDepthMaxM: serializer.fromJson<double?>(json['fishingDepthMaxM']),
      biteTempMinC: serializer.fromJson<double?>(json['biteTempMinC']),
      biteTempMaxC: serializer.fromJson<double?>(json['biteTempMaxC']),
      difficulty: serializer.fromJson<FishingDifficulty?>(json['difficulty']),
      biteActivityByMonth: serializer.fromJson<List<int>>(
        json['biteActivityByMonth'],
      ),
      referenceImageUrl: serializer.fromJson<String?>(
        json['referenceImageUrl'],
      ),
      galleryUrls: serializer.fromJson<List<String>>(json['galleryUrls']),
      habitatGalleryUrls: serializer.fromJson<List<String>>(
        json['habitatGalleryUrls'],
      ),
      confusableWith: serializer.fromJson<List<ConfusableSpeciesModel>>(
        json['confusableWith'],
      ),
      weightCoeffA: serializer.fromJson<double?>(json['weightCoeffA']),
      weightExpB: serializer.fromJson<double?>(json['weightExpB']),
      lengthType: serializer.fromJson<LengthMeasureType>(json['lengthType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'scientificName': serializer.toJson<String>(scientificName),
      'taxonomyOrder': serializer.toJson<String?>(taxonomyOrder),
      'family': serializer.toJson<String?>(family),
      'familyLatin': serializer.toJson<String?>(familyLatin),
      'genus': serializer.toJson<String?>(genus),
      'waterSalinity': serializer.toJson<WaterSalinity>(waterSalinity),
      'dietType': serializer.toJson<DietType>(dietType),
      'popularity': serializer.toJson<int>(popularity),
      'labels': serializer.toJson<Map<String, String>>(labels),
      'aliases': serializer.toJson<Map<String, List<String>>>(aliases),
      'shortDescription': serializer.toJson<Map<String, String>>(
        shortDescription,
      ),
      'fullDescription': serializer.toJson<Map<String, String>>(
        fullDescription,
      ),
      'identificationFeatures': serializer.toJson<Map<String, List<String>>>(
        identificationFeatures,
      ),
      'safetyNote': serializer.toJson<Map<String, String>>(safetyNote),
      'iucnStatus': serializer.toJson<IucnStatus>(iucnStatus),
      'isProtected': serializer.toJson<bool>(isProtected),
      'protectionLevel': serializer.toJson<ProtectionLevel>(protectionLevel),
      'protectionNote': serializer.toJson<Map<String, String>>(protectionNote),
      'minCatchLengthCm': serializer.toJson<int?>(minCatchLengthCm),
      'dailyBagLimitKg': serializer.toJson<double?>(dailyBagLimitKg),
      'dailyBagLimitCount': serializer.toJson<int?>(dailyBagLimitCount),
      'spawningBanMonths': serializer.toJson<List<int>>(spawningBanMonths),
      'spawningBanNote': serializer.toJson<Map<String, String>>(
        spawningBanNote,
      ),
      'releaseAboveKg': serializer.toJson<double?>(releaseAboveKg),
      'regulationsUrl': serializer.toJson<String?>(regulationsUrl),
      'waterTypes': serializer.toJson<List<WaterType>>(waterTypes),
      'minDepthM': serializer.toJson<double?>(minDepthM),
      'maxDepthM': serializer.toJson<double?>(maxDepthM),
      'bottomTypes': serializer.toJson<List<String>>(bottomTypes),
      'environmentDescription': serializer.toJson<Map<String, String>>(
        environmentDescription,
      ),
      'flowPreference': serializer.toJson<FlowPreference?>(flowPreference),
      'habitatTempMinC': serializer.toJson<double?>(habitatTempMinC),
      'habitatTempMaxC': serializer.toJson<double?>(habitatTempMaxC),
      'oxygenDemand': serializer.toJson<OxygenDemand?>(oxygenDemand),
      'regions': serializer.toJson<List<RegionPresenceModel>>(regions),
      'rfRegionCodes': serializer.toJson<List<int>>(rfRegionCodes),
      'rangeDescription': serializer.toJson<Map<String, String>>(
        rangeDescription,
      ),
      'rangeVerified': serializer.toJson<bool>(rangeVerified),
      'isIntroduced': serializer.toJson<bool>(isIntroduced),
      'isInvasive': serializer.toJson<bool>(isInvasive),
      'rangeMapImageUrl': serializer.toJson<String?>(rangeMapImageUrl),
      'feedingBehavior': serializer.toJson<FeedingBehavior?>(feedingBehavior),
      'activityPeriods': serializer.toJson<List<ActivityPeriod>>(
        activityPeriods,
      ),
      'socialBehavior': serializer.toJson<SocialBehavior?>(socialBehavior),
      'winterBehavior': serializer.toJson<WinterBehavior?>(winterBehavior),
      'migrationType': serializer.toJson<MigrationType?>(migrationType),
      'preyItems': serializer.toJson<List<String>>(preyItems),
      'habitsNote': serializer.toJson<Map<String, String>>(habitsNote),
      'spawningMonths': serializer.toJson<List<int>>(spawningMonths),
      'spawningTempLabel': serializer.toJson<String?>(spawningTempLabel),
      'spawningTempMinC': serializer.toJson<double?>(spawningTempMinC),
      'spawningTempMaxC': serializer.toJson<double?>(spawningTempMaxC),
      'spawningSubstrate': serializer.toJson<List<String>>(spawningSubstrate),
      'spawningNote': serializer.toJson<Map<String, String>>(spawningNote),
      'minLengthCm': serializer.toJson<int?>(minLengthCm),
      'maxLengthCm': serializer.toJson<int?>(maxLengthCm),
      'avgWeightMinKg': serializer.toJson<double?>(avgWeightMinKg),
      'avgWeightMaxKg': serializer.toJson<double?>(avgWeightMaxKg),
      'minLifespanYears': serializer.toJson<int?>(minLifespanYears),
      'maxLifespanYears': serializer.toJson<int?>(maxLifespanYears),
      'maturityAgeYears': serializer.toJson<int?>(maturityAgeYears),
      'recordWeightKg': serializer.toJson<double?>(recordWeightKg),
      'recordLengthCm': serializer.toJson<int?>(recordLengthCm),
      'recordSource': serializer.toJson<String?>(recordSource),
      'trophyWeightKg': serializer.toJson<double?>(trophyWeightKg),
      'fishingMethods': serializer.toJson<List<String>>(fishingMethods),
      'baits': serializer.toJson<List<String>>(baits),
      'lures': serializer.toJson<List<String>>(lures),
      'fishingTips': serializer.toJson<Map<String, String>>(fishingTips),
      'proTips': serializer.toJson<Map<String, List<String>>>(proTips),
      'bestMonths': serializer.toJson<List<int>>(bestMonths),
      'bestTimeOfDay': serializer.toJson<List<ActivityPeriod>>(bestTimeOfDay),
      'fishingDepthMinM': serializer.toJson<double?>(fishingDepthMinM),
      'fishingDepthMaxM': serializer.toJson<double?>(fishingDepthMaxM),
      'biteTempMinC': serializer.toJson<double?>(biteTempMinC),
      'biteTempMaxC': serializer.toJson<double?>(biteTempMaxC),
      'difficulty': serializer.toJson<FishingDifficulty?>(difficulty),
      'biteActivityByMonth': serializer.toJson<List<int>>(biteActivityByMonth),
      'referenceImageUrl': serializer.toJson<String?>(referenceImageUrl),
      'galleryUrls': serializer.toJson<List<String>>(galleryUrls),
      'habitatGalleryUrls': serializer.toJson<List<String>>(habitatGalleryUrls),
      'confusableWith': serializer.toJson<List<ConfusableSpeciesModel>>(
        confusableWith,
      ),
      'weightCoeffA': serializer.toJson<double?>(weightCoeffA),
      'weightExpB': serializer.toJson<double?>(weightExpB),
      'lengthType': serializer.toJson<LengthMeasureType>(lengthType),
    };
  }

  FishesTableData copyWith({
    int? id,
    String? code,
    String? scientificName,
    Value<String?> taxonomyOrder = const Value.absent(),
    Value<String?> family = const Value.absent(),
    Value<String?> familyLatin = const Value.absent(),
    Value<String?> genus = const Value.absent(),
    WaterSalinity? waterSalinity,
    DietType? dietType,
    int? popularity,
    Map<String, String>? labels,
    Map<String, List<String>>? aliases,
    Map<String, String>? shortDescription,
    Map<String, String>? fullDescription,
    Map<String, List<String>>? identificationFeatures,
    Map<String, String>? safetyNote,
    IucnStatus? iucnStatus,
    bool? isProtected,
    ProtectionLevel? protectionLevel,
    Map<String, String>? protectionNote,
    Value<int?> minCatchLengthCm = const Value.absent(),
    Value<double?> dailyBagLimitKg = const Value.absent(),
    Value<int?> dailyBagLimitCount = const Value.absent(),
    List<int>? spawningBanMonths,
    Map<String, String>? spawningBanNote,
    Value<double?> releaseAboveKg = const Value.absent(),
    Value<String?> regulationsUrl = const Value.absent(),
    List<WaterType>? waterTypes,
    Value<double?> minDepthM = const Value.absent(),
    Value<double?> maxDepthM = const Value.absent(),
    List<String>? bottomTypes,
    Map<String, String>? environmentDescription,
    Value<FlowPreference?> flowPreference = const Value.absent(),
    Value<double?> habitatTempMinC = const Value.absent(),
    Value<double?> habitatTempMaxC = const Value.absent(),
    Value<OxygenDemand?> oxygenDemand = const Value.absent(),
    List<RegionPresenceModel>? regions,
    List<int>? rfRegionCodes,
    Map<String, String>? rangeDescription,
    bool? rangeVerified,
    bool? isIntroduced,
    bool? isInvasive,
    Value<String?> rangeMapImageUrl = const Value.absent(),
    Value<FeedingBehavior?> feedingBehavior = const Value.absent(),
    List<ActivityPeriod>? activityPeriods,
    Value<SocialBehavior?> socialBehavior = const Value.absent(),
    Value<WinterBehavior?> winterBehavior = const Value.absent(),
    Value<MigrationType?> migrationType = const Value.absent(),
    List<String>? preyItems,
    Map<String, String>? habitsNote,
    List<int>? spawningMonths,
    Value<String?> spawningTempLabel = const Value.absent(),
    Value<double?> spawningTempMinC = const Value.absent(),
    Value<double?> spawningTempMaxC = const Value.absent(),
    List<String>? spawningSubstrate,
    Map<String, String>? spawningNote,
    Value<int?> minLengthCm = const Value.absent(),
    Value<int?> maxLengthCm = const Value.absent(),
    Value<double?> avgWeightMinKg = const Value.absent(),
    Value<double?> avgWeightMaxKg = const Value.absent(),
    Value<int?> minLifespanYears = const Value.absent(),
    Value<int?> maxLifespanYears = const Value.absent(),
    Value<int?> maturityAgeYears = const Value.absent(),
    Value<double?> recordWeightKg = const Value.absent(),
    Value<int?> recordLengthCm = const Value.absent(),
    Value<String?> recordSource = const Value.absent(),
    Value<double?> trophyWeightKg = const Value.absent(),
    List<String>? fishingMethods,
    List<String>? baits,
    List<String>? lures,
    Map<String, String>? fishingTips,
    Map<String, List<String>>? proTips,
    List<int>? bestMonths,
    List<ActivityPeriod>? bestTimeOfDay,
    Value<double?> fishingDepthMinM = const Value.absent(),
    Value<double?> fishingDepthMaxM = const Value.absent(),
    Value<double?> biteTempMinC = const Value.absent(),
    Value<double?> biteTempMaxC = const Value.absent(),
    Value<FishingDifficulty?> difficulty = const Value.absent(),
    List<int>? biteActivityByMonth,
    Value<String?> referenceImageUrl = const Value.absent(),
    List<String>? galleryUrls,
    List<String>? habitatGalleryUrls,
    List<ConfusableSpeciesModel>? confusableWith,
    Value<double?> weightCoeffA = const Value.absent(),
    Value<double?> weightExpB = const Value.absent(),
    LengthMeasureType? lengthType,
  }) => FishesTableData(
    id: id ?? this.id,
    code: code ?? this.code,
    scientificName: scientificName ?? this.scientificName,
    taxonomyOrder: taxonomyOrder.present
        ? taxonomyOrder.value
        : this.taxonomyOrder,
    family: family.present ? family.value : this.family,
    familyLatin: familyLatin.present ? familyLatin.value : this.familyLatin,
    genus: genus.present ? genus.value : this.genus,
    waterSalinity: waterSalinity ?? this.waterSalinity,
    dietType: dietType ?? this.dietType,
    popularity: popularity ?? this.popularity,
    labels: labels ?? this.labels,
    aliases: aliases ?? this.aliases,
    shortDescription: shortDescription ?? this.shortDescription,
    fullDescription: fullDescription ?? this.fullDescription,
    identificationFeatures:
        identificationFeatures ?? this.identificationFeatures,
    safetyNote: safetyNote ?? this.safetyNote,
    iucnStatus: iucnStatus ?? this.iucnStatus,
    isProtected: isProtected ?? this.isProtected,
    protectionLevel: protectionLevel ?? this.protectionLevel,
    protectionNote: protectionNote ?? this.protectionNote,
    minCatchLengthCm: minCatchLengthCm.present
        ? minCatchLengthCm.value
        : this.minCatchLengthCm,
    dailyBagLimitKg: dailyBagLimitKg.present
        ? dailyBagLimitKg.value
        : this.dailyBagLimitKg,
    dailyBagLimitCount: dailyBagLimitCount.present
        ? dailyBagLimitCount.value
        : this.dailyBagLimitCount,
    spawningBanMonths: spawningBanMonths ?? this.spawningBanMonths,
    spawningBanNote: spawningBanNote ?? this.spawningBanNote,
    releaseAboveKg: releaseAboveKg.present
        ? releaseAboveKg.value
        : this.releaseAboveKg,
    regulationsUrl: regulationsUrl.present
        ? regulationsUrl.value
        : this.regulationsUrl,
    waterTypes: waterTypes ?? this.waterTypes,
    minDepthM: minDepthM.present ? minDepthM.value : this.minDepthM,
    maxDepthM: maxDepthM.present ? maxDepthM.value : this.maxDepthM,
    bottomTypes: bottomTypes ?? this.bottomTypes,
    environmentDescription:
        environmentDescription ?? this.environmentDescription,
    flowPreference: flowPreference.present
        ? flowPreference.value
        : this.flowPreference,
    habitatTempMinC: habitatTempMinC.present
        ? habitatTempMinC.value
        : this.habitatTempMinC,
    habitatTempMaxC: habitatTempMaxC.present
        ? habitatTempMaxC.value
        : this.habitatTempMaxC,
    oxygenDemand: oxygenDemand.present ? oxygenDemand.value : this.oxygenDemand,
    regions: regions ?? this.regions,
    rfRegionCodes: rfRegionCodes ?? this.rfRegionCodes,
    rangeDescription: rangeDescription ?? this.rangeDescription,
    rangeVerified: rangeVerified ?? this.rangeVerified,
    isIntroduced: isIntroduced ?? this.isIntroduced,
    isInvasive: isInvasive ?? this.isInvasive,
    rangeMapImageUrl: rangeMapImageUrl.present
        ? rangeMapImageUrl.value
        : this.rangeMapImageUrl,
    feedingBehavior: feedingBehavior.present
        ? feedingBehavior.value
        : this.feedingBehavior,
    activityPeriods: activityPeriods ?? this.activityPeriods,
    socialBehavior: socialBehavior.present
        ? socialBehavior.value
        : this.socialBehavior,
    winterBehavior: winterBehavior.present
        ? winterBehavior.value
        : this.winterBehavior,
    migrationType: migrationType.present
        ? migrationType.value
        : this.migrationType,
    preyItems: preyItems ?? this.preyItems,
    habitsNote: habitsNote ?? this.habitsNote,
    spawningMonths: spawningMonths ?? this.spawningMonths,
    spawningTempLabel: spawningTempLabel.present
        ? spawningTempLabel.value
        : this.spawningTempLabel,
    spawningTempMinC: spawningTempMinC.present
        ? spawningTempMinC.value
        : this.spawningTempMinC,
    spawningTempMaxC: spawningTempMaxC.present
        ? spawningTempMaxC.value
        : this.spawningTempMaxC,
    spawningSubstrate: spawningSubstrate ?? this.spawningSubstrate,
    spawningNote: spawningNote ?? this.spawningNote,
    minLengthCm: minLengthCm.present ? minLengthCm.value : this.minLengthCm,
    maxLengthCm: maxLengthCm.present ? maxLengthCm.value : this.maxLengthCm,
    avgWeightMinKg: avgWeightMinKg.present
        ? avgWeightMinKg.value
        : this.avgWeightMinKg,
    avgWeightMaxKg: avgWeightMaxKg.present
        ? avgWeightMaxKg.value
        : this.avgWeightMaxKg,
    minLifespanYears: minLifespanYears.present
        ? minLifespanYears.value
        : this.minLifespanYears,
    maxLifespanYears: maxLifespanYears.present
        ? maxLifespanYears.value
        : this.maxLifespanYears,
    maturityAgeYears: maturityAgeYears.present
        ? maturityAgeYears.value
        : this.maturityAgeYears,
    recordWeightKg: recordWeightKg.present
        ? recordWeightKg.value
        : this.recordWeightKg,
    recordLengthCm: recordLengthCm.present
        ? recordLengthCm.value
        : this.recordLengthCm,
    recordSource: recordSource.present ? recordSource.value : this.recordSource,
    trophyWeightKg: trophyWeightKg.present
        ? trophyWeightKg.value
        : this.trophyWeightKg,
    fishingMethods: fishingMethods ?? this.fishingMethods,
    baits: baits ?? this.baits,
    lures: lures ?? this.lures,
    fishingTips: fishingTips ?? this.fishingTips,
    proTips: proTips ?? this.proTips,
    bestMonths: bestMonths ?? this.bestMonths,
    bestTimeOfDay: bestTimeOfDay ?? this.bestTimeOfDay,
    fishingDepthMinM: fishingDepthMinM.present
        ? fishingDepthMinM.value
        : this.fishingDepthMinM,
    fishingDepthMaxM: fishingDepthMaxM.present
        ? fishingDepthMaxM.value
        : this.fishingDepthMaxM,
    biteTempMinC: biteTempMinC.present ? biteTempMinC.value : this.biteTempMinC,
    biteTempMaxC: biteTempMaxC.present ? biteTempMaxC.value : this.biteTempMaxC,
    difficulty: difficulty.present ? difficulty.value : this.difficulty,
    biteActivityByMonth: biteActivityByMonth ?? this.biteActivityByMonth,
    referenceImageUrl: referenceImageUrl.present
        ? referenceImageUrl.value
        : this.referenceImageUrl,
    galleryUrls: galleryUrls ?? this.galleryUrls,
    habitatGalleryUrls: habitatGalleryUrls ?? this.habitatGalleryUrls,
    confusableWith: confusableWith ?? this.confusableWith,
    weightCoeffA: weightCoeffA.present ? weightCoeffA.value : this.weightCoeffA,
    weightExpB: weightExpB.present ? weightExpB.value : this.weightExpB,
    lengthType: lengthType ?? this.lengthType,
  );
  FishesTableData copyWithCompanion(FishesTableCompanion data) {
    return FishesTableData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      taxonomyOrder: data.taxonomyOrder.present
          ? data.taxonomyOrder.value
          : this.taxonomyOrder,
      family: data.family.present ? data.family.value : this.family,
      familyLatin: data.familyLatin.present
          ? data.familyLatin.value
          : this.familyLatin,
      genus: data.genus.present ? data.genus.value : this.genus,
      waterSalinity: data.waterSalinity.present
          ? data.waterSalinity.value
          : this.waterSalinity,
      dietType: data.dietType.present ? data.dietType.value : this.dietType,
      popularity: data.popularity.present
          ? data.popularity.value
          : this.popularity,
      labels: data.labels.present ? data.labels.value : this.labels,
      aliases: data.aliases.present ? data.aliases.value : this.aliases,
      shortDescription: data.shortDescription.present
          ? data.shortDescription.value
          : this.shortDescription,
      fullDescription: data.fullDescription.present
          ? data.fullDescription.value
          : this.fullDescription,
      identificationFeatures: data.identificationFeatures.present
          ? data.identificationFeatures.value
          : this.identificationFeatures,
      safetyNote: data.safetyNote.present
          ? data.safetyNote.value
          : this.safetyNote,
      iucnStatus: data.iucnStatus.present
          ? data.iucnStatus.value
          : this.iucnStatus,
      isProtected: data.isProtected.present
          ? data.isProtected.value
          : this.isProtected,
      protectionLevel: data.protectionLevel.present
          ? data.protectionLevel.value
          : this.protectionLevel,
      protectionNote: data.protectionNote.present
          ? data.protectionNote.value
          : this.protectionNote,
      minCatchLengthCm: data.minCatchLengthCm.present
          ? data.minCatchLengthCm.value
          : this.minCatchLengthCm,
      dailyBagLimitKg: data.dailyBagLimitKg.present
          ? data.dailyBagLimitKg.value
          : this.dailyBagLimitKg,
      dailyBagLimitCount: data.dailyBagLimitCount.present
          ? data.dailyBagLimitCount.value
          : this.dailyBagLimitCount,
      spawningBanMonths: data.spawningBanMonths.present
          ? data.spawningBanMonths.value
          : this.spawningBanMonths,
      spawningBanNote: data.spawningBanNote.present
          ? data.spawningBanNote.value
          : this.spawningBanNote,
      releaseAboveKg: data.releaseAboveKg.present
          ? data.releaseAboveKg.value
          : this.releaseAboveKg,
      regulationsUrl: data.regulationsUrl.present
          ? data.regulationsUrl.value
          : this.regulationsUrl,
      waterTypes: data.waterTypes.present
          ? data.waterTypes.value
          : this.waterTypes,
      minDepthM: data.minDepthM.present ? data.minDepthM.value : this.minDepthM,
      maxDepthM: data.maxDepthM.present ? data.maxDepthM.value : this.maxDepthM,
      bottomTypes: data.bottomTypes.present
          ? data.bottomTypes.value
          : this.bottomTypes,
      environmentDescription: data.environmentDescription.present
          ? data.environmentDescription.value
          : this.environmentDescription,
      flowPreference: data.flowPreference.present
          ? data.flowPreference.value
          : this.flowPreference,
      habitatTempMinC: data.habitatTempMinC.present
          ? data.habitatTempMinC.value
          : this.habitatTempMinC,
      habitatTempMaxC: data.habitatTempMaxC.present
          ? data.habitatTempMaxC.value
          : this.habitatTempMaxC,
      oxygenDemand: data.oxygenDemand.present
          ? data.oxygenDemand.value
          : this.oxygenDemand,
      regions: data.regions.present ? data.regions.value : this.regions,
      rfRegionCodes: data.rfRegionCodes.present
          ? data.rfRegionCodes.value
          : this.rfRegionCodes,
      rangeDescription: data.rangeDescription.present
          ? data.rangeDescription.value
          : this.rangeDescription,
      rangeVerified: data.rangeVerified.present
          ? data.rangeVerified.value
          : this.rangeVerified,
      isIntroduced: data.isIntroduced.present
          ? data.isIntroduced.value
          : this.isIntroduced,
      isInvasive: data.isInvasive.present
          ? data.isInvasive.value
          : this.isInvasive,
      rangeMapImageUrl: data.rangeMapImageUrl.present
          ? data.rangeMapImageUrl.value
          : this.rangeMapImageUrl,
      feedingBehavior: data.feedingBehavior.present
          ? data.feedingBehavior.value
          : this.feedingBehavior,
      activityPeriods: data.activityPeriods.present
          ? data.activityPeriods.value
          : this.activityPeriods,
      socialBehavior: data.socialBehavior.present
          ? data.socialBehavior.value
          : this.socialBehavior,
      winterBehavior: data.winterBehavior.present
          ? data.winterBehavior.value
          : this.winterBehavior,
      migrationType: data.migrationType.present
          ? data.migrationType.value
          : this.migrationType,
      preyItems: data.preyItems.present ? data.preyItems.value : this.preyItems,
      habitsNote: data.habitsNote.present
          ? data.habitsNote.value
          : this.habitsNote,
      spawningMonths: data.spawningMonths.present
          ? data.spawningMonths.value
          : this.spawningMonths,
      spawningTempLabel: data.spawningTempLabel.present
          ? data.spawningTempLabel.value
          : this.spawningTempLabel,
      spawningTempMinC: data.spawningTempMinC.present
          ? data.spawningTempMinC.value
          : this.spawningTempMinC,
      spawningTempMaxC: data.spawningTempMaxC.present
          ? data.spawningTempMaxC.value
          : this.spawningTempMaxC,
      spawningSubstrate: data.spawningSubstrate.present
          ? data.spawningSubstrate.value
          : this.spawningSubstrate,
      spawningNote: data.spawningNote.present
          ? data.spawningNote.value
          : this.spawningNote,
      minLengthCm: data.minLengthCm.present
          ? data.minLengthCm.value
          : this.minLengthCm,
      maxLengthCm: data.maxLengthCm.present
          ? data.maxLengthCm.value
          : this.maxLengthCm,
      avgWeightMinKg: data.avgWeightMinKg.present
          ? data.avgWeightMinKg.value
          : this.avgWeightMinKg,
      avgWeightMaxKg: data.avgWeightMaxKg.present
          ? data.avgWeightMaxKg.value
          : this.avgWeightMaxKg,
      minLifespanYears: data.minLifespanYears.present
          ? data.minLifespanYears.value
          : this.minLifespanYears,
      maxLifespanYears: data.maxLifespanYears.present
          ? data.maxLifespanYears.value
          : this.maxLifespanYears,
      maturityAgeYears: data.maturityAgeYears.present
          ? data.maturityAgeYears.value
          : this.maturityAgeYears,
      recordWeightKg: data.recordWeightKg.present
          ? data.recordWeightKg.value
          : this.recordWeightKg,
      recordLengthCm: data.recordLengthCm.present
          ? data.recordLengthCm.value
          : this.recordLengthCm,
      recordSource: data.recordSource.present
          ? data.recordSource.value
          : this.recordSource,
      trophyWeightKg: data.trophyWeightKg.present
          ? data.trophyWeightKg.value
          : this.trophyWeightKg,
      fishingMethods: data.fishingMethods.present
          ? data.fishingMethods.value
          : this.fishingMethods,
      baits: data.baits.present ? data.baits.value : this.baits,
      lures: data.lures.present ? data.lures.value : this.lures,
      fishingTips: data.fishingTips.present
          ? data.fishingTips.value
          : this.fishingTips,
      proTips: data.proTips.present ? data.proTips.value : this.proTips,
      bestMonths: data.bestMonths.present
          ? data.bestMonths.value
          : this.bestMonths,
      bestTimeOfDay: data.bestTimeOfDay.present
          ? data.bestTimeOfDay.value
          : this.bestTimeOfDay,
      fishingDepthMinM: data.fishingDepthMinM.present
          ? data.fishingDepthMinM.value
          : this.fishingDepthMinM,
      fishingDepthMaxM: data.fishingDepthMaxM.present
          ? data.fishingDepthMaxM.value
          : this.fishingDepthMaxM,
      biteTempMinC: data.biteTempMinC.present
          ? data.biteTempMinC.value
          : this.biteTempMinC,
      biteTempMaxC: data.biteTempMaxC.present
          ? data.biteTempMaxC.value
          : this.biteTempMaxC,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      biteActivityByMonth: data.biteActivityByMonth.present
          ? data.biteActivityByMonth.value
          : this.biteActivityByMonth,
      referenceImageUrl: data.referenceImageUrl.present
          ? data.referenceImageUrl.value
          : this.referenceImageUrl,
      galleryUrls: data.galleryUrls.present
          ? data.galleryUrls.value
          : this.galleryUrls,
      habitatGalleryUrls: data.habitatGalleryUrls.present
          ? data.habitatGalleryUrls.value
          : this.habitatGalleryUrls,
      confusableWith: data.confusableWith.present
          ? data.confusableWith.value
          : this.confusableWith,
      weightCoeffA: data.weightCoeffA.present
          ? data.weightCoeffA.value
          : this.weightCoeffA,
      weightExpB: data.weightExpB.present
          ? data.weightExpB.value
          : this.weightExpB,
      lengthType: data.lengthType.present
          ? data.lengthType.value
          : this.lengthType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishesTableData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('scientificName: $scientificName, ')
          ..write('taxonomyOrder: $taxonomyOrder, ')
          ..write('family: $family, ')
          ..write('familyLatin: $familyLatin, ')
          ..write('genus: $genus, ')
          ..write('waterSalinity: $waterSalinity, ')
          ..write('dietType: $dietType, ')
          ..write('popularity: $popularity, ')
          ..write('labels: $labels, ')
          ..write('aliases: $aliases, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('identificationFeatures: $identificationFeatures, ')
          ..write('safetyNote: $safetyNote, ')
          ..write('iucnStatus: $iucnStatus, ')
          ..write('isProtected: $isProtected, ')
          ..write('protectionLevel: $protectionLevel, ')
          ..write('protectionNote: $protectionNote, ')
          ..write('minCatchLengthCm: $minCatchLengthCm, ')
          ..write('dailyBagLimitKg: $dailyBagLimitKg, ')
          ..write('dailyBagLimitCount: $dailyBagLimitCount, ')
          ..write('spawningBanMonths: $spawningBanMonths, ')
          ..write('spawningBanNote: $spawningBanNote, ')
          ..write('releaseAboveKg: $releaseAboveKg, ')
          ..write('regulationsUrl: $regulationsUrl, ')
          ..write('waterTypes: $waterTypes, ')
          ..write('minDepthM: $minDepthM, ')
          ..write('maxDepthM: $maxDepthM, ')
          ..write('bottomTypes: $bottomTypes, ')
          ..write('environmentDescription: $environmentDescription, ')
          ..write('flowPreference: $flowPreference, ')
          ..write('habitatTempMinC: $habitatTempMinC, ')
          ..write('habitatTempMaxC: $habitatTempMaxC, ')
          ..write('oxygenDemand: $oxygenDemand, ')
          ..write('regions: $regions, ')
          ..write('rfRegionCodes: $rfRegionCodes, ')
          ..write('rangeDescription: $rangeDescription, ')
          ..write('rangeVerified: $rangeVerified, ')
          ..write('isIntroduced: $isIntroduced, ')
          ..write('isInvasive: $isInvasive, ')
          ..write('rangeMapImageUrl: $rangeMapImageUrl, ')
          ..write('feedingBehavior: $feedingBehavior, ')
          ..write('activityPeriods: $activityPeriods, ')
          ..write('socialBehavior: $socialBehavior, ')
          ..write('winterBehavior: $winterBehavior, ')
          ..write('migrationType: $migrationType, ')
          ..write('preyItems: $preyItems, ')
          ..write('habitsNote: $habitsNote, ')
          ..write('spawningMonths: $spawningMonths, ')
          ..write('spawningTempLabel: $spawningTempLabel, ')
          ..write('spawningTempMinC: $spawningTempMinC, ')
          ..write('spawningTempMaxC: $spawningTempMaxC, ')
          ..write('spawningSubstrate: $spawningSubstrate, ')
          ..write('spawningNote: $spawningNote, ')
          ..write('minLengthCm: $minLengthCm, ')
          ..write('maxLengthCm: $maxLengthCm, ')
          ..write('avgWeightMinKg: $avgWeightMinKg, ')
          ..write('avgWeightMaxKg: $avgWeightMaxKg, ')
          ..write('minLifespanYears: $minLifespanYears, ')
          ..write('maxLifespanYears: $maxLifespanYears, ')
          ..write('maturityAgeYears: $maturityAgeYears, ')
          ..write('recordWeightKg: $recordWeightKg, ')
          ..write('recordLengthCm: $recordLengthCm, ')
          ..write('recordSource: $recordSource, ')
          ..write('trophyWeightKg: $trophyWeightKg, ')
          ..write('fishingMethods: $fishingMethods, ')
          ..write('baits: $baits, ')
          ..write('lures: $lures, ')
          ..write('fishingTips: $fishingTips, ')
          ..write('proTips: $proTips, ')
          ..write('bestMonths: $bestMonths, ')
          ..write('bestTimeOfDay: $bestTimeOfDay, ')
          ..write('fishingDepthMinM: $fishingDepthMinM, ')
          ..write('fishingDepthMaxM: $fishingDepthMaxM, ')
          ..write('biteTempMinC: $biteTempMinC, ')
          ..write('biteTempMaxC: $biteTempMaxC, ')
          ..write('difficulty: $difficulty, ')
          ..write('biteActivityByMonth: $biteActivityByMonth, ')
          ..write('referenceImageUrl: $referenceImageUrl, ')
          ..write('galleryUrls: $galleryUrls, ')
          ..write('habitatGalleryUrls: $habitatGalleryUrls, ')
          ..write('confusableWith: $confusableWith, ')
          ..write('weightCoeffA: $weightCoeffA, ')
          ..write('weightExpB: $weightExpB, ')
          ..write('lengthType: $lengthType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    code,
    scientificName,
    taxonomyOrder,
    family,
    familyLatin,
    genus,
    waterSalinity,
    dietType,
    popularity,
    labels,
    aliases,
    shortDescription,
    fullDescription,
    identificationFeatures,
    safetyNote,
    iucnStatus,
    isProtected,
    protectionLevel,
    protectionNote,
    minCatchLengthCm,
    dailyBagLimitKg,
    dailyBagLimitCount,
    spawningBanMonths,
    spawningBanNote,
    releaseAboveKg,
    regulationsUrl,
    waterTypes,
    minDepthM,
    maxDepthM,
    bottomTypes,
    environmentDescription,
    flowPreference,
    habitatTempMinC,
    habitatTempMaxC,
    oxygenDemand,
    regions,
    rfRegionCodes,
    rangeDescription,
    rangeVerified,
    isIntroduced,
    isInvasive,
    rangeMapImageUrl,
    feedingBehavior,
    activityPeriods,
    socialBehavior,
    winterBehavior,
    migrationType,
    preyItems,
    habitsNote,
    spawningMonths,
    spawningTempLabel,
    spawningTempMinC,
    spawningTempMaxC,
    spawningSubstrate,
    spawningNote,
    minLengthCm,
    maxLengthCm,
    avgWeightMinKg,
    avgWeightMaxKg,
    minLifespanYears,
    maxLifespanYears,
    maturityAgeYears,
    recordWeightKg,
    recordLengthCm,
    recordSource,
    trophyWeightKg,
    fishingMethods,
    baits,
    lures,
    fishingTips,
    proTips,
    bestMonths,
    bestTimeOfDay,
    fishingDepthMinM,
    fishingDepthMaxM,
    biteTempMinC,
    biteTempMaxC,
    difficulty,
    biteActivityByMonth,
    referenceImageUrl,
    galleryUrls,
    habitatGalleryUrls,
    confusableWith,
    weightCoeffA,
    weightExpB,
    lengthType,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishesTableData &&
          other.id == this.id &&
          other.code == this.code &&
          other.scientificName == this.scientificName &&
          other.taxonomyOrder == this.taxonomyOrder &&
          other.family == this.family &&
          other.familyLatin == this.familyLatin &&
          other.genus == this.genus &&
          other.waterSalinity == this.waterSalinity &&
          other.dietType == this.dietType &&
          other.popularity == this.popularity &&
          other.labels == this.labels &&
          other.aliases == this.aliases &&
          other.shortDescription == this.shortDescription &&
          other.fullDescription == this.fullDescription &&
          other.identificationFeatures == this.identificationFeatures &&
          other.safetyNote == this.safetyNote &&
          other.iucnStatus == this.iucnStatus &&
          other.isProtected == this.isProtected &&
          other.protectionLevel == this.protectionLevel &&
          other.protectionNote == this.protectionNote &&
          other.minCatchLengthCm == this.minCatchLengthCm &&
          other.dailyBagLimitKg == this.dailyBagLimitKg &&
          other.dailyBagLimitCount == this.dailyBagLimitCount &&
          other.spawningBanMonths == this.spawningBanMonths &&
          other.spawningBanNote == this.spawningBanNote &&
          other.releaseAboveKg == this.releaseAboveKg &&
          other.regulationsUrl == this.regulationsUrl &&
          other.waterTypes == this.waterTypes &&
          other.minDepthM == this.minDepthM &&
          other.maxDepthM == this.maxDepthM &&
          other.bottomTypes == this.bottomTypes &&
          other.environmentDescription == this.environmentDescription &&
          other.flowPreference == this.flowPreference &&
          other.habitatTempMinC == this.habitatTempMinC &&
          other.habitatTempMaxC == this.habitatTempMaxC &&
          other.oxygenDemand == this.oxygenDemand &&
          other.regions == this.regions &&
          other.rfRegionCodes == this.rfRegionCodes &&
          other.rangeDescription == this.rangeDescription &&
          other.rangeVerified == this.rangeVerified &&
          other.isIntroduced == this.isIntroduced &&
          other.isInvasive == this.isInvasive &&
          other.rangeMapImageUrl == this.rangeMapImageUrl &&
          other.feedingBehavior == this.feedingBehavior &&
          other.activityPeriods == this.activityPeriods &&
          other.socialBehavior == this.socialBehavior &&
          other.winterBehavior == this.winterBehavior &&
          other.migrationType == this.migrationType &&
          other.preyItems == this.preyItems &&
          other.habitsNote == this.habitsNote &&
          other.spawningMonths == this.spawningMonths &&
          other.spawningTempLabel == this.spawningTempLabel &&
          other.spawningTempMinC == this.spawningTempMinC &&
          other.spawningTempMaxC == this.spawningTempMaxC &&
          other.spawningSubstrate == this.spawningSubstrate &&
          other.spawningNote == this.spawningNote &&
          other.minLengthCm == this.minLengthCm &&
          other.maxLengthCm == this.maxLengthCm &&
          other.avgWeightMinKg == this.avgWeightMinKg &&
          other.avgWeightMaxKg == this.avgWeightMaxKg &&
          other.minLifespanYears == this.minLifespanYears &&
          other.maxLifespanYears == this.maxLifespanYears &&
          other.maturityAgeYears == this.maturityAgeYears &&
          other.recordWeightKg == this.recordWeightKg &&
          other.recordLengthCm == this.recordLengthCm &&
          other.recordSource == this.recordSource &&
          other.trophyWeightKg == this.trophyWeightKg &&
          other.fishingMethods == this.fishingMethods &&
          other.baits == this.baits &&
          other.lures == this.lures &&
          other.fishingTips == this.fishingTips &&
          other.proTips == this.proTips &&
          other.bestMonths == this.bestMonths &&
          other.bestTimeOfDay == this.bestTimeOfDay &&
          other.fishingDepthMinM == this.fishingDepthMinM &&
          other.fishingDepthMaxM == this.fishingDepthMaxM &&
          other.biteTempMinC == this.biteTempMinC &&
          other.biteTempMaxC == this.biteTempMaxC &&
          other.difficulty == this.difficulty &&
          other.biteActivityByMonth == this.biteActivityByMonth &&
          other.referenceImageUrl == this.referenceImageUrl &&
          other.galleryUrls == this.galleryUrls &&
          other.habitatGalleryUrls == this.habitatGalleryUrls &&
          other.confusableWith == this.confusableWith &&
          other.weightCoeffA == this.weightCoeffA &&
          other.weightExpB == this.weightExpB &&
          other.lengthType == this.lengthType);
}

class FishesTableCompanion extends UpdateCompanion<FishesTableData> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> scientificName;
  final Value<String?> taxonomyOrder;
  final Value<String?> family;
  final Value<String?> familyLatin;
  final Value<String?> genus;
  final Value<WaterSalinity> waterSalinity;
  final Value<DietType> dietType;
  final Value<int> popularity;
  final Value<Map<String, String>> labels;
  final Value<Map<String, List<String>>> aliases;
  final Value<Map<String, String>> shortDescription;
  final Value<Map<String, String>> fullDescription;
  final Value<Map<String, List<String>>> identificationFeatures;
  final Value<Map<String, String>> safetyNote;
  final Value<IucnStatus> iucnStatus;
  final Value<bool> isProtected;
  final Value<ProtectionLevel> protectionLevel;
  final Value<Map<String, String>> protectionNote;
  final Value<int?> minCatchLengthCm;
  final Value<double?> dailyBagLimitKg;
  final Value<int?> dailyBagLimitCount;
  final Value<List<int>> spawningBanMonths;
  final Value<Map<String, String>> spawningBanNote;
  final Value<double?> releaseAboveKg;
  final Value<String?> regulationsUrl;
  final Value<List<WaterType>> waterTypes;
  final Value<double?> minDepthM;
  final Value<double?> maxDepthM;
  final Value<List<String>> bottomTypes;
  final Value<Map<String, String>> environmentDescription;
  final Value<FlowPreference?> flowPreference;
  final Value<double?> habitatTempMinC;
  final Value<double?> habitatTempMaxC;
  final Value<OxygenDemand?> oxygenDemand;
  final Value<List<RegionPresenceModel>> regions;
  final Value<List<int>> rfRegionCodes;
  final Value<Map<String, String>> rangeDescription;
  final Value<bool> rangeVerified;
  final Value<bool> isIntroduced;
  final Value<bool> isInvasive;
  final Value<String?> rangeMapImageUrl;
  final Value<FeedingBehavior?> feedingBehavior;
  final Value<List<ActivityPeriod>> activityPeriods;
  final Value<SocialBehavior?> socialBehavior;
  final Value<WinterBehavior?> winterBehavior;
  final Value<MigrationType?> migrationType;
  final Value<List<String>> preyItems;
  final Value<Map<String, String>> habitsNote;
  final Value<List<int>> spawningMonths;
  final Value<String?> spawningTempLabel;
  final Value<double?> spawningTempMinC;
  final Value<double?> spawningTempMaxC;
  final Value<List<String>> spawningSubstrate;
  final Value<Map<String, String>> spawningNote;
  final Value<int?> minLengthCm;
  final Value<int?> maxLengthCm;
  final Value<double?> avgWeightMinKg;
  final Value<double?> avgWeightMaxKg;
  final Value<int?> minLifespanYears;
  final Value<int?> maxLifespanYears;
  final Value<int?> maturityAgeYears;
  final Value<double?> recordWeightKg;
  final Value<int?> recordLengthCm;
  final Value<String?> recordSource;
  final Value<double?> trophyWeightKg;
  final Value<List<String>> fishingMethods;
  final Value<List<String>> baits;
  final Value<List<String>> lures;
  final Value<Map<String, String>> fishingTips;
  final Value<Map<String, List<String>>> proTips;
  final Value<List<int>> bestMonths;
  final Value<List<ActivityPeriod>> bestTimeOfDay;
  final Value<double?> fishingDepthMinM;
  final Value<double?> fishingDepthMaxM;
  final Value<double?> biteTempMinC;
  final Value<double?> biteTempMaxC;
  final Value<FishingDifficulty?> difficulty;
  final Value<List<int>> biteActivityByMonth;
  final Value<String?> referenceImageUrl;
  final Value<List<String>> galleryUrls;
  final Value<List<String>> habitatGalleryUrls;
  final Value<List<ConfusableSpeciesModel>> confusableWith;
  final Value<double?> weightCoeffA;
  final Value<double?> weightExpB;
  final Value<LengthMeasureType> lengthType;
  const FishesTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.taxonomyOrder = const Value.absent(),
    this.family = const Value.absent(),
    this.familyLatin = const Value.absent(),
    this.genus = const Value.absent(),
    this.waterSalinity = const Value.absent(),
    this.dietType = const Value.absent(),
    this.popularity = const Value.absent(),
    this.labels = const Value.absent(),
    this.aliases = const Value.absent(),
    this.shortDescription = const Value.absent(),
    this.fullDescription = const Value.absent(),
    this.identificationFeatures = const Value.absent(),
    this.safetyNote = const Value.absent(),
    this.iucnStatus = const Value.absent(),
    this.isProtected = const Value.absent(),
    this.protectionLevel = const Value.absent(),
    this.protectionNote = const Value.absent(),
    this.minCatchLengthCm = const Value.absent(),
    this.dailyBagLimitKg = const Value.absent(),
    this.dailyBagLimitCount = const Value.absent(),
    this.spawningBanMonths = const Value.absent(),
    this.spawningBanNote = const Value.absent(),
    this.releaseAboveKg = const Value.absent(),
    this.regulationsUrl = const Value.absent(),
    this.waterTypes = const Value.absent(),
    this.minDepthM = const Value.absent(),
    this.maxDepthM = const Value.absent(),
    this.bottomTypes = const Value.absent(),
    this.environmentDescription = const Value.absent(),
    this.flowPreference = const Value.absent(),
    this.habitatTempMinC = const Value.absent(),
    this.habitatTempMaxC = const Value.absent(),
    this.oxygenDemand = const Value.absent(),
    this.regions = const Value.absent(),
    this.rfRegionCodes = const Value.absent(),
    this.rangeDescription = const Value.absent(),
    this.rangeVerified = const Value.absent(),
    this.isIntroduced = const Value.absent(),
    this.isInvasive = const Value.absent(),
    this.rangeMapImageUrl = const Value.absent(),
    this.feedingBehavior = const Value.absent(),
    this.activityPeriods = const Value.absent(),
    this.socialBehavior = const Value.absent(),
    this.winterBehavior = const Value.absent(),
    this.migrationType = const Value.absent(),
    this.preyItems = const Value.absent(),
    this.habitsNote = const Value.absent(),
    this.spawningMonths = const Value.absent(),
    this.spawningTempLabel = const Value.absent(),
    this.spawningTempMinC = const Value.absent(),
    this.spawningTempMaxC = const Value.absent(),
    this.spawningSubstrate = const Value.absent(),
    this.spawningNote = const Value.absent(),
    this.minLengthCm = const Value.absent(),
    this.maxLengthCm = const Value.absent(),
    this.avgWeightMinKg = const Value.absent(),
    this.avgWeightMaxKg = const Value.absent(),
    this.minLifespanYears = const Value.absent(),
    this.maxLifespanYears = const Value.absent(),
    this.maturityAgeYears = const Value.absent(),
    this.recordWeightKg = const Value.absent(),
    this.recordLengthCm = const Value.absent(),
    this.recordSource = const Value.absent(),
    this.trophyWeightKg = const Value.absent(),
    this.fishingMethods = const Value.absent(),
    this.baits = const Value.absent(),
    this.lures = const Value.absent(),
    this.fishingTips = const Value.absent(),
    this.proTips = const Value.absent(),
    this.bestMonths = const Value.absent(),
    this.bestTimeOfDay = const Value.absent(),
    this.fishingDepthMinM = const Value.absent(),
    this.fishingDepthMaxM = const Value.absent(),
    this.biteTempMinC = const Value.absent(),
    this.biteTempMaxC = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.biteActivityByMonth = const Value.absent(),
    this.referenceImageUrl = const Value.absent(),
    this.galleryUrls = const Value.absent(),
    this.habitatGalleryUrls = const Value.absent(),
    this.confusableWith = const Value.absent(),
    this.weightCoeffA = const Value.absent(),
    this.weightExpB = const Value.absent(),
    this.lengthType = const Value.absent(),
  });
  FishesTableCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String scientificName,
    this.taxonomyOrder = const Value.absent(),
    this.family = const Value.absent(),
    this.familyLatin = const Value.absent(),
    this.genus = const Value.absent(),
    this.waterSalinity = const Value.absent(),
    this.dietType = const Value.absent(),
    this.popularity = const Value.absent(),
    required Map<String, String> labels,
    this.aliases = const Value.absent(),
    this.shortDescription = const Value.absent(),
    this.fullDescription = const Value.absent(),
    this.identificationFeatures = const Value.absent(),
    this.safetyNote = const Value.absent(),
    this.iucnStatus = const Value.absent(),
    this.isProtected = const Value.absent(),
    this.protectionLevel = const Value.absent(),
    this.protectionNote = const Value.absent(),
    this.minCatchLengthCm = const Value.absent(),
    this.dailyBagLimitKg = const Value.absent(),
    this.dailyBagLimitCount = const Value.absent(),
    this.spawningBanMonths = const Value.absent(),
    this.spawningBanNote = const Value.absent(),
    this.releaseAboveKg = const Value.absent(),
    this.regulationsUrl = const Value.absent(),
    this.waterTypes = const Value.absent(),
    this.minDepthM = const Value.absent(),
    this.maxDepthM = const Value.absent(),
    this.bottomTypes = const Value.absent(),
    this.environmentDescription = const Value.absent(),
    this.flowPreference = const Value.absent(),
    this.habitatTempMinC = const Value.absent(),
    this.habitatTempMaxC = const Value.absent(),
    this.oxygenDemand = const Value.absent(),
    this.regions = const Value.absent(),
    this.rfRegionCodes = const Value.absent(),
    this.rangeDescription = const Value.absent(),
    this.rangeVerified = const Value.absent(),
    this.isIntroduced = const Value.absent(),
    this.isInvasive = const Value.absent(),
    this.rangeMapImageUrl = const Value.absent(),
    this.feedingBehavior = const Value.absent(),
    this.activityPeriods = const Value.absent(),
    this.socialBehavior = const Value.absent(),
    this.winterBehavior = const Value.absent(),
    this.migrationType = const Value.absent(),
    this.preyItems = const Value.absent(),
    this.habitsNote = const Value.absent(),
    this.spawningMonths = const Value.absent(),
    this.spawningTempLabel = const Value.absent(),
    this.spawningTempMinC = const Value.absent(),
    this.spawningTempMaxC = const Value.absent(),
    this.spawningSubstrate = const Value.absent(),
    this.spawningNote = const Value.absent(),
    this.minLengthCm = const Value.absent(),
    this.maxLengthCm = const Value.absent(),
    this.avgWeightMinKg = const Value.absent(),
    this.avgWeightMaxKg = const Value.absent(),
    this.minLifespanYears = const Value.absent(),
    this.maxLifespanYears = const Value.absent(),
    this.maturityAgeYears = const Value.absent(),
    this.recordWeightKg = const Value.absent(),
    this.recordLengthCm = const Value.absent(),
    this.recordSource = const Value.absent(),
    this.trophyWeightKg = const Value.absent(),
    this.fishingMethods = const Value.absent(),
    this.baits = const Value.absent(),
    this.lures = const Value.absent(),
    this.fishingTips = const Value.absent(),
    this.proTips = const Value.absent(),
    this.bestMonths = const Value.absent(),
    this.bestTimeOfDay = const Value.absent(),
    this.fishingDepthMinM = const Value.absent(),
    this.fishingDepthMaxM = const Value.absent(),
    this.biteTempMinC = const Value.absent(),
    this.biteTempMaxC = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.biteActivityByMonth = const Value.absent(),
    this.referenceImageUrl = const Value.absent(),
    this.galleryUrls = const Value.absent(),
    this.habitatGalleryUrls = const Value.absent(),
    this.confusableWith = const Value.absent(),
    this.weightCoeffA = const Value.absent(),
    this.weightExpB = const Value.absent(),
    this.lengthType = const Value.absent(),
  }) : code = Value(code),
       scientificName = Value(scientificName),
       labels = Value(labels);
  static Insertable<FishesTableData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? scientificName,
    Expression<String>? taxonomyOrder,
    Expression<String>? family,
    Expression<String>? familyLatin,
    Expression<String>? genus,
    Expression<String>? waterSalinity,
    Expression<String>? dietType,
    Expression<int>? popularity,
    Expression<String>? labels,
    Expression<String>? aliases,
    Expression<String>? shortDescription,
    Expression<String>? fullDescription,
    Expression<String>? identificationFeatures,
    Expression<String>? safetyNote,
    Expression<String>? iucnStatus,
    Expression<bool>? isProtected,
    Expression<String>? protectionLevel,
    Expression<String>? protectionNote,
    Expression<int>? minCatchLengthCm,
    Expression<double>? dailyBagLimitKg,
    Expression<int>? dailyBagLimitCount,
    Expression<String>? spawningBanMonths,
    Expression<String>? spawningBanNote,
    Expression<double>? releaseAboveKg,
    Expression<String>? regulationsUrl,
    Expression<String>? waterTypes,
    Expression<double>? minDepthM,
    Expression<double>? maxDepthM,
    Expression<String>? bottomTypes,
    Expression<String>? environmentDescription,
    Expression<String>? flowPreference,
    Expression<double>? habitatTempMinC,
    Expression<double>? habitatTempMaxC,
    Expression<String>? oxygenDemand,
    Expression<String>? regions,
    Expression<String>? rfRegionCodes,
    Expression<String>? rangeDescription,
    Expression<bool>? rangeVerified,
    Expression<bool>? isIntroduced,
    Expression<bool>? isInvasive,
    Expression<String>? rangeMapImageUrl,
    Expression<String>? feedingBehavior,
    Expression<String>? activityPeriods,
    Expression<String>? socialBehavior,
    Expression<String>? winterBehavior,
    Expression<String>? migrationType,
    Expression<String>? preyItems,
    Expression<String>? habitsNote,
    Expression<String>? spawningMonths,
    Expression<String>? spawningTempLabel,
    Expression<double>? spawningTempMinC,
    Expression<double>? spawningTempMaxC,
    Expression<String>? spawningSubstrate,
    Expression<String>? spawningNote,
    Expression<int>? minLengthCm,
    Expression<int>? maxLengthCm,
    Expression<double>? avgWeightMinKg,
    Expression<double>? avgWeightMaxKg,
    Expression<int>? minLifespanYears,
    Expression<int>? maxLifespanYears,
    Expression<int>? maturityAgeYears,
    Expression<double>? recordWeightKg,
    Expression<int>? recordLengthCm,
    Expression<String>? recordSource,
    Expression<double>? trophyWeightKg,
    Expression<String>? fishingMethods,
    Expression<String>? baits,
    Expression<String>? lures,
    Expression<String>? fishingTips,
    Expression<String>? proTips,
    Expression<String>? bestMonths,
    Expression<String>? bestTimeOfDay,
    Expression<double>? fishingDepthMinM,
    Expression<double>? fishingDepthMaxM,
    Expression<double>? biteTempMinC,
    Expression<double>? biteTempMaxC,
    Expression<String>? difficulty,
    Expression<String>? biteActivityByMonth,
    Expression<String>? referenceImageUrl,
    Expression<String>? galleryUrls,
    Expression<String>? habitatGalleryUrls,
    Expression<String>? confusableWith,
    Expression<double>? weightCoeffA,
    Expression<double>? weightExpB,
    Expression<String>? lengthType,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (scientificName != null) 'scientific_name': scientificName,
      if (taxonomyOrder != null) 'taxonomy_order': taxonomyOrder,
      if (family != null) 'family': family,
      if (familyLatin != null) 'family_latin': familyLatin,
      if (genus != null) 'genus': genus,
      if (waterSalinity != null) 'water_salinity': waterSalinity,
      if (dietType != null) 'diet_type': dietType,
      if (popularity != null) 'popularity': popularity,
      if (labels != null) 'labels': labels,
      if (aliases != null) 'aliases': aliases,
      if (shortDescription != null) 'short_description': shortDescription,
      if (fullDescription != null) 'full_description': fullDescription,
      if (identificationFeatures != null)
        'identification_features': identificationFeatures,
      if (safetyNote != null) 'safety_note': safetyNote,
      if (iucnStatus != null) 'iucn_status': iucnStatus,
      if (isProtected != null) 'is_protected': isProtected,
      if (protectionLevel != null) 'protection_level': protectionLevel,
      if (protectionNote != null) 'protection_note': protectionNote,
      if (minCatchLengthCm != null) 'min_catch_length_cm': minCatchLengthCm,
      if (dailyBagLimitKg != null) 'daily_bag_limit_kg': dailyBagLimitKg,
      if (dailyBagLimitCount != null)
        'daily_bag_limit_count': dailyBagLimitCount,
      if (spawningBanMonths != null) 'spawning_ban_months': spawningBanMonths,
      if (spawningBanNote != null) 'spawning_ban_note': spawningBanNote,
      if (releaseAboveKg != null) 'release_above_kg': releaseAboveKg,
      if (regulationsUrl != null) 'regulations_url': regulationsUrl,
      if (waterTypes != null) 'water_types': waterTypes,
      if (minDepthM != null) 'min_depth_m': minDepthM,
      if (maxDepthM != null) 'max_depth_m': maxDepthM,
      if (bottomTypes != null) 'bottom_types': bottomTypes,
      if (environmentDescription != null)
        'environment_description': environmentDescription,
      if (flowPreference != null) 'flow_preference': flowPreference,
      if (habitatTempMinC != null) 'habitat_temp_min_c': habitatTempMinC,
      if (habitatTempMaxC != null) 'habitat_temp_max_c': habitatTempMaxC,
      if (oxygenDemand != null) 'oxygen_demand': oxygenDemand,
      if (regions != null) 'regions': regions,
      if (rfRegionCodes != null) 'rf_region_codes': rfRegionCodes,
      if (rangeDescription != null) 'range_description': rangeDescription,
      if (rangeVerified != null) 'range_verified': rangeVerified,
      if (isIntroduced != null) 'is_introduced': isIntroduced,
      if (isInvasive != null) 'is_invasive': isInvasive,
      if (rangeMapImageUrl != null) 'range_map_image_url': rangeMapImageUrl,
      if (feedingBehavior != null) 'feeding_behavior': feedingBehavior,
      if (activityPeriods != null) 'activity_periods': activityPeriods,
      if (socialBehavior != null) 'social_behavior': socialBehavior,
      if (winterBehavior != null) 'winter_behavior': winterBehavior,
      if (migrationType != null) 'migration_type': migrationType,
      if (preyItems != null) 'prey_items': preyItems,
      if (habitsNote != null) 'habits_note': habitsNote,
      if (spawningMonths != null) 'spawning_months': spawningMonths,
      if (spawningTempLabel != null) 'spawning_temp_label': spawningTempLabel,
      if (spawningTempMinC != null) 'spawning_temp_min_c': spawningTempMinC,
      if (spawningTempMaxC != null) 'spawning_temp_max_c': spawningTempMaxC,
      if (spawningSubstrate != null) 'spawning_substrate': spawningSubstrate,
      if (spawningNote != null) 'spawning_note': spawningNote,
      if (minLengthCm != null) 'min_length_cm': minLengthCm,
      if (maxLengthCm != null) 'max_length_cm': maxLengthCm,
      if (avgWeightMinKg != null) 'avg_weight_min_kg': avgWeightMinKg,
      if (avgWeightMaxKg != null) 'avg_weight_max_kg': avgWeightMaxKg,
      if (minLifespanYears != null) 'min_lifespan_years': minLifespanYears,
      if (maxLifespanYears != null) 'max_lifespan_years': maxLifespanYears,
      if (maturityAgeYears != null) 'maturity_age_years': maturityAgeYears,
      if (recordWeightKg != null) 'record_weight_kg': recordWeightKg,
      if (recordLengthCm != null) 'record_length_cm': recordLengthCm,
      if (recordSource != null) 'record_source': recordSource,
      if (trophyWeightKg != null) 'trophy_weight_kg': trophyWeightKg,
      if (fishingMethods != null) 'fishing_methods': fishingMethods,
      if (baits != null) 'baits': baits,
      if (lures != null) 'lures': lures,
      if (fishingTips != null) 'fishing_tips': fishingTips,
      if (proTips != null) 'pro_tips': proTips,
      if (bestMonths != null) 'best_months': bestMonths,
      if (bestTimeOfDay != null) 'best_time_of_day': bestTimeOfDay,
      if (fishingDepthMinM != null) 'fishing_depth_min_m': fishingDepthMinM,
      if (fishingDepthMaxM != null) 'fishing_depth_max_m': fishingDepthMaxM,
      if (biteTempMinC != null) 'bite_temp_min_c': biteTempMinC,
      if (biteTempMaxC != null) 'bite_temp_max_c': biteTempMaxC,
      if (difficulty != null) 'difficulty': difficulty,
      if (biteActivityByMonth != null)
        'bite_activity_by_month': biteActivityByMonth,
      if (referenceImageUrl != null) 'reference_image_url': referenceImageUrl,
      if (galleryUrls != null) 'gallery_urls': galleryUrls,
      if (habitatGalleryUrls != null)
        'habitat_gallery_urls': habitatGalleryUrls,
      if (confusableWith != null) 'confusable_with': confusableWith,
      if (weightCoeffA != null) 'weight_coeff_a': weightCoeffA,
      if (weightExpB != null) 'weight_exp_b': weightExpB,
      if (lengthType != null) 'length_type': lengthType,
    });
  }

  FishesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? scientificName,
    Value<String?>? taxonomyOrder,
    Value<String?>? family,
    Value<String?>? familyLatin,
    Value<String?>? genus,
    Value<WaterSalinity>? waterSalinity,
    Value<DietType>? dietType,
    Value<int>? popularity,
    Value<Map<String, String>>? labels,
    Value<Map<String, List<String>>>? aliases,
    Value<Map<String, String>>? shortDescription,
    Value<Map<String, String>>? fullDescription,
    Value<Map<String, List<String>>>? identificationFeatures,
    Value<Map<String, String>>? safetyNote,
    Value<IucnStatus>? iucnStatus,
    Value<bool>? isProtected,
    Value<ProtectionLevel>? protectionLevel,
    Value<Map<String, String>>? protectionNote,
    Value<int?>? minCatchLengthCm,
    Value<double?>? dailyBagLimitKg,
    Value<int?>? dailyBagLimitCount,
    Value<List<int>>? spawningBanMonths,
    Value<Map<String, String>>? spawningBanNote,
    Value<double?>? releaseAboveKg,
    Value<String?>? regulationsUrl,
    Value<List<WaterType>>? waterTypes,
    Value<double?>? minDepthM,
    Value<double?>? maxDepthM,
    Value<List<String>>? bottomTypes,
    Value<Map<String, String>>? environmentDescription,
    Value<FlowPreference?>? flowPreference,
    Value<double?>? habitatTempMinC,
    Value<double?>? habitatTempMaxC,
    Value<OxygenDemand?>? oxygenDemand,
    Value<List<RegionPresenceModel>>? regions,
    Value<List<int>>? rfRegionCodes,
    Value<Map<String, String>>? rangeDescription,
    Value<bool>? rangeVerified,
    Value<bool>? isIntroduced,
    Value<bool>? isInvasive,
    Value<String?>? rangeMapImageUrl,
    Value<FeedingBehavior?>? feedingBehavior,
    Value<List<ActivityPeriod>>? activityPeriods,
    Value<SocialBehavior?>? socialBehavior,
    Value<WinterBehavior?>? winterBehavior,
    Value<MigrationType?>? migrationType,
    Value<List<String>>? preyItems,
    Value<Map<String, String>>? habitsNote,
    Value<List<int>>? spawningMonths,
    Value<String?>? spawningTempLabel,
    Value<double?>? spawningTempMinC,
    Value<double?>? spawningTempMaxC,
    Value<List<String>>? spawningSubstrate,
    Value<Map<String, String>>? spawningNote,
    Value<int?>? minLengthCm,
    Value<int?>? maxLengthCm,
    Value<double?>? avgWeightMinKg,
    Value<double?>? avgWeightMaxKg,
    Value<int?>? minLifespanYears,
    Value<int?>? maxLifespanYears,
    Value<int?>? maturityAgeYears,
    Value<double?>? recordWeightKg,
    Value<int?>? recordLengthCm,
    Value<String?>? recordSource,
    Value<double?>? trophyWeightKg,
    Value<List<String>>? fishingMethods,
    Value<List<String>>? baits,
    Value<List<String>>? lures,
    Value<Map<String, String>>? fishingTips,
    Value<Map<String, List<String>>>? proTips,
    Value<List<int>>? bestMonths,
    Value<List<ActivityPeriod>>? bestTimeOfDay,
    Value<double?>? fishingDepthMinM,
    Value<double?>? fishingDepthMaxM,
    Value<double?>? biteTempMinC,
    Value<double?>? biteTempMaxC,
    Value<FishingDifficulty?>? difficulty,
    Value<List<int>>? biteActivityByMonth,
    Value<String?>? referenceImageUrl,
    Value<List<String>>? galleryUrls,
    Value<List<String>>? habitatGalleryUrls,
    Value<List<ConfusableSpeciesModel>>? confusableWith,
    Value<double?>? weightCoeffA,
    Value<double?>? weightExpB,
    Value<LengthMeasureType>? lengthType,
  }) {
    return FishesTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      scientificName: scientificName ?? this.scientificName,
      taxonomyOrder: taxonomyOrder ?? this.taxonomyOrder,
      family: family ?? this.family,
      familyLatin: familyLatin ?? this.familyLatin,
      genus: genus ?? this.genus,
      waterSalinity: waterSalinity ?? this.waterSalinity,
      dietType: dietType ?? this.dietType,
      popularity: popularity ?? this.popularity,
      labels: labels ?? this.labels,
      aliases: aliases ?? this.aliases,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
      identificationFeatures:
          identificationFeatures ?? this.identificationFeatures,
      safetyNote: safetyNote ?? this.safetyNote,
      iucnStatus: iucnStatus ?? this.iucnStatus,
      isProtected: isProtected ?? this.isProtected,
      protectionLevel: protectionLevel ?? this.protectionLevel,
      protectionNote: protectionNote ?? this.protectionNote,
      minCatchLengthCm: minCatchLengthCm ?? this.minCatchLengthCm,
      dailyBagLimitKg: dailyBagLimitKg ?? this.dailyBagLimitKg,
      dailyBagLimitCount: dailyBagLimitCount ?? this.dailyBagLimitCount,
      spawningBanMonths: spawningBanMonths ?? this.spawningBanMonths,
      spawningBanNote: spawningBanNote ?? this.spawningBanNote,
      releaseAboveKg: releaseAboveKg ?? this.releaseAboveKg,
      regulationsUrl: regulationsUrl ?? this.regulationsUrl,
      waterTypes: waterTypes ?? this.waterTypes,
      minDepthM: minDepthM ?? this.minDepthM,
      maxDepthM: maxDepthM ?? this.maxDepthM,
      bottomTypes: bottomTypes ?? this.bottomTypes,
      environmentDescription:
          environmentDescription ?? this.environmentDescription,
      flowPreference: flowPreference ?? this.flowPreference,
      habitatTempMinC: habitatTempMinC ?? this.habitatTempMinC,
      habitatTempMaxC: habitatTempMaxC ?? this.habitatTempMaxC,
      oxygenDemand: oxygenDemand ?? this.oxygenDemand,
      regions: regions ?? this.regions,
      rfRegionCodes: rfRegionCodes ?? this.rfRegionCodes,
      rangeDescription: rangeDescription ?? this.rangeDescription,
      rangeVerified: rangeVerified ?? this.rangeVerified,
      isIntroduced: isIntroduced ?? this.isIntroduced,
      isInvasive: isInvasive ?? this.isInvasive,
      rangeMapImageUrl: rangeMapImageUrl ?? this.rangeMapImageUrl,
      feedingBehavior: feedingBehavior ?? this.feedingBehavior,
      activityPeriods: activityPeriods ?? this.activityPeriods,
      socialBehavior: socialBehavior ?? this.socialBehavior,
      winterBehavior: winterBehavior ?? this.winterBehavior,
      migrationType: migrationType ?? this.migrationType,
      preyItems: preyItems ?? this.preyItems,
      habitsNote: habitsNote ?? this.habitsNote,
      spawningMonths: spawningMonths ?? this.spawningMonths,
      spawningTempLabel: spawningTempLabel ?? this.spawningTempLabel,
      spawningTempMinC: spawningTempMinC ?? this.spawningTempMinC,
      spawningTempMaxC: spawningTempMaxC ?? this.spawningTempMaxC,
      spawningSubstrate: spawningSubstrate ?? this.spawningSubstrate,
      spawningNote: spawningNote ?? this.spawningNote,
      minLengthCm: minLengthCm ?? this.minLengthCm,
      maxLengthCm: maxLengthCm ?? this.maxLengthCm,
      avgWeightMinKg: avgWeightMinKg ?? this.avgWeightMinKg,
      avgWeightMaxKg: avgWeightMaxKg ?? this.avgWeightMaxKg,
      minLifespanYears: minLifespanYears ?? this.minLifespanYears,
      maxLifespanYears: maxLifespanYears ?? this.maxLifespanYears,
      maturityAgeYears: maturityAgeYears ?? this.maturityAgeYears,
      recordWeightKg: recordWeightKg ?? this.recordWeightKg,
      recordLengthCm: recordLengthCm ?? this.recordLengthCm,
      recordSource: recordSource ?? this.recordSource,
      trophyWeightKg: trophyWeightKg ?? this.trophyWeightKg,
      fishingMethods: fishingMethods ?? this.fishingMethods,
      baits: baits ?? this.baits,
      lures: lures ?? this.lures,
      fishingTips: fishingTips ?? this.fishingTips,
      proTips: proTips ?? this.proTips,
      bestMonths: bestMonths ?? this.bestMonths,
      bestTimeOfDay: bestTimeOfDay ?? this.bestTimeOfDay,
      fishingDepthMinM: fishingDepthMinM ?? this.fishingDepthMinM,
      fishingDepthMaxM: fishingDepthMaxM ?? this.fishingDepthMaxM,
      biteTempMinC: biteTempMinC ?? this.biteTempMinC,
      biteTempMaxC: biteTempMaxC ?? this.biteTempMaxC,
      difficulty: difficulty ?? this.difficulty,
      biteActivityByMonth: biteActivityByMonth ?? this.biteActivityByMonth,
      referenceImageUrl: referenceImageUrl ?? this.referenceImageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      habitatGalleryUrls: habitatGalleryUrls ?? this.habitatGalleryUrls,
      confusableWith: confusableWith ?? this.confusableWith,
      weightCoeffA: weightCoeffA ?? this.weightCoeffA,
      weightExpB: weightExpB ?? this.weightExpB,
      lengthType: lengthType ?? this.lengthType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (taxonomyOrder.present) {
      map['taxonomy_order'] = Variable<String>(taxonomyOrder.value);
    }
    if (family.present) {
      map['family'] = Variable<String>(family.value);
    }
    if (familyLatin.present) {
      map['family_latin'] = Variable<String>(familyLatin.value);
    }
    if (genus.present) {
      map['genus'] = Variable<String>(genus.value);
    }
    if (waterSalinity.present) {
      map['water_salinity'] = Variable<String>(
        $FishesTableTable.$converterwaterSalinity.toSql(waterSalinity.value),
      );
    }
    if (dietType.present) {
      map['diet_type'] = Variable<String>(
        $FishesTableTable.$converterdietType.toSql(dietType.value),
      );
    }
    if (popularity.present) {
      map['popularity'] = Variable<int>(popularity.value);
    }
    if (labels.present) {
      map['labels'] = Variable<String>(
        $FishesTableTable.$converterlabels.toSql(labels.value),
      );
    }
    if (aliases.present) {
      map['aliases'] = Variable<String>(
        $FishesTableTable.$converteraliases.toSql(aliases.value),
      );
    }
    if (shortDescription.present) {
      map['short_description'] = Variable<String>(
        $FishesTableTable.$convertershortDescription.toSql(
          shortDescription.value,
        ),
      );
    }
    if (fullDescription.present) {
      map['full_description'] = Variable<String>(
        $FishesTableTable.$converterfullDescription.toSql(
          fullDescription.value,
        ),
      );
    }
    if (identificationFeatures.present) {
      map['identification_features'] = Variable<String>(
        $FishesTableTable.$converteridentificationFeatures.toSql(
          identificationFeatures.value,
        ),
      );
    }
    if (safetyNote.present) {
      map['safety_note'] = Variable<String>(
        $FishesTableTable.$convertersafetyNote.toSql(safetyNote.value),
      );
    }
    if (iucnStatus.present) {
      map['iucn_status'] = Variable<String>(
        $FishesTableTable.$converteriucnStatus.toSql(iucnStatus.value),
      );
    }
    if (isProtected.present) {
      map['is_protected'] = Variable<bool>(isProtected.value);
    }
    if (protectionLevel.present) {
      map['protection_level'] = Variable<String>(
        $FishesTableTable.$converterprotectionLevel.toSql(
          protectionLevel.value,
        ),
      );
    }
    if (protectionNote.present) {
      map['protection_note'] = Variable<String>(
        $FishesTableTable.$converterprotectionNote.toSql(protectionNote.value),
      );
    }
    if (minCatchLengthCm.present) {
      map['min_catch_length_cm'] = Variable<int>(minCatchLengthCm.value);
    }
    if (dailyBagLimitKg.present) {
      map['daily_bag_limit_kg'] = Variable<double>(dailyBagLimitKg.value);
    }
    if (dailyBagLimitCount.present) {
      map['daily_bag_limit_count'] = Variable<int>(dailyBagLimitCount.value);
    }
    if (spawningBanMonths.present) {
      map['spawning_ban_months'] = Variable<String>(
        $FishesTableTable.$converterspawningBanMonths.toSql(
          spawningBanMonths.value,
        ),
      );
    }
    if (spawningBanNote.present) {
      map['spawning_ban_note'] = Variable<String>(
        $FishesTableTable.$converterspawningBanNote.toSql(
          spawningBanNote.value,
        ),
      );
    }
    if (releaseAboveKg.present) {
      map['release_above_kg'] = Variable<double>(releaseAboveKg.value);
    }
    if (regulationsUrl.present) {
      map['regulations_url'] = Variable<String>(regulationsUrl.value);
    }
    if (waterTypes.present) {
      map['water_types'] = Variable<String>(
        $FishesTableTable.$converterwaterTypes.toSql(waterTypes.value),
      );
    }
    if (minDepthM.present) {
      map['min_depth_m'] = Variable<double>(minDepthM.value);
    }
    if (maxDepthM.present) {
      map['max_depth_m'] = Variable<double>(maxDepthM.value);
    }
    if (bottomTypes.present) {
      map['bottom_types'] = Variable<String>(
        $FishesTableTable.$converterbottomTypes.toSql(bottomTypes.value),
      );
    }
    if (environmentDescription.present) {
      map['environment_description'] = Variable<String>(
        $FishesTableTable.$converterenvironmentDescription.toSql(
          environmentDescription.value,
        ),
      );
    }
    if (flowPreference.present) {
      map['flow_preference'] = Variable<String>(
        $FishesTableTable.$converterflowPreference.toSql(flowPreference.value),
      );
    }
    if (habitatTempMinC.present) {
      map['habitat_temp_min_c'] = Variable<double>(habitatTempMinC.value);
    }
    if (habitatTempMaxC.present) {
      map['habitat_temp_max_c'] = Variable<double>(habitatTempMaxC.value);
    }
    if (oxygenDemand.present) {
      map['oxygen_demand'] = Variable<String>(
        $FishesTableTable.$converteroxygenDemand.toSql(oxygenDemand.value),
      );
    }
    if (regions.present) {
      map['regions'] = Variable<String>(
        $FishesTableTable.$converterregions.toSql(regions.value),
      );
    }
    if (rfRegionCodes.present) {
      map['rf_region_codes'] = Variable<String>(
        $FishesTableTable.$converterrfRegionCodes.toSql(rfRegionCodes.value),
      );
    }
    if (rangeDescription.present) {
      map['range_description'] = Variable<String>(
        $FishesTableTable.$converterrangeDescription.toSql(
          rangeDescription.value,
        ),
      );
    }
    if (rangeVerified.present) {
      map['range_verified'] = Variable<bool>(rangeVerified.value);
    }
    if (isIntroduced.present) {
      map['is_introduced'] = Variable<bool>(isIntroduced.value);
    }
    if (isInvasive.present) {
      map['is_invasive'] = Variable<bool>(isInvasive.value);
    }
    if (rangeMapImageUrl.present) {
      map['range_map_image_url'] = Variable<String>(rangeMapImageUrl.value);
    }
    if (feedingBehavior.present) {
      map['feeding_behavior'] = Variable<String>(
        $FishesTableTable.$converterfeedingBehavior.toSql(
          feedingBehavior.value,
        ),
      );
    }
    if (activityPeriods.present) {
      map['activity_periods'] = Variable<String>(
        $FishesTableTable.$converteractivityPeriods.toSql(
          activityPeriods.value,
        ),
      );
    }
    if (socialBehavior.present) {
      map['social_behavior'] = Variable<String>(
        $FishesTableTable.$convertersocialBehavior.toSql(socialBehavior.value),
      );
    }
    if (winterBehavior.present) {
      map['winter_behavior'] = Variable<String>(
        $FishesTableTable.$converterwinterBehavior.toSql(winterBehavior.value),
      );
    }
    if (migrationType.present) {
      map['migration_type'] = Variable<String>(
        $FishesTableTable.$convertermigrationType.toSql(migrationType.value),
      );
    }
    if (preyItems.present) {
      map['prey_items'] = Variable<String>(
        $FishesTableTable.$converterpreyItems.toSql(preyItems.value),
      );
    }
    if (habitsNote.present) {
      map['habits_note'] = Variable<String>(
        $FishesTableTable.$converterhabitsNote.toSql(habitsNote.value),
      );
    }
    if (spawningMonths.present) {
      map['spawning_months'] = Variable<String>(
        $FishesTableTable.$converterspawningMonths.toSql(spawningMonths.value),
      );
    }
    if (spawningTempLabel.present) {
      map['spawning_temp_label'] = Variable<String>(spawningTempLabel.value);
    }
    if (spawningTempMinC.present) {
      map['spawning_temp_min_c'] = Variable<double>(spawningTempMinC.value);
    }
    if (spawningTempMaxC.present) {
      map['spawning_temp_max_c'] = Variable<double>(spawningTempMaxC.value);
    }
    if (spawningSubstrate.present) {
      map['spawning_substrate'] = Variable<String>(
        $FishesTableTable.$converterspawningSubstrate.toSql(
          spawningSubstrate.value,
        ),
      );
    }
    if (spawningNote.present) {
      map['spawning_note'] = Variable<String>(
        $FishesTableTable.$converterspawningNote.toSql(spawningNote.value),
      );
    }
    if (minLengthCm.present) {
      map['min_length_cm'] = Variable<int>(minLengthCm.value);
    }
    if (maxLengthCm.present) {
      map['max_length_cm'] = Variable<int>(maxLengthCm.value);
    }
    if (avgWeightMinKg.present) {
      map['avg_weight_min_kg'] = Variable<double>(avgWeightMinKg.value);
    }
    if (avgWeightMaxKg.present) {
      map['avg_weight_max_kg'] = Variable<double>(avgWeightMaxKg.value);
    }
    if (minLifespanYears.present) {
      map['min_lifespan_years'] = Variable<int>(minLifespanYears.value);
    }
    if (maxLifespanYears.present) {
      map['max_lifespan_years'] = Variable<int>(maxLifespanYears.value);
    }
    if (maturityAgeYears.present) {
      map['maturity_age_years'] = Variable<int>(maturityAgeYears.value);
    }
    if (recordWeightKg.present) {
      map['record_weight_kg'] = Variable<double>(recordWeightKg.value);
    }
    if (recordLengthCm.present) {
      map['record_length_cm'] = Variable<int>(recordLengthCm.value);
    }
    if (recordSource.present) {
      map['record_source'] = Variable<String>(recordSource.value);
    }
    if (trophyWeightKg.present) {
      map['trophy_weight_kg'] = Variable<double>(trophyWeightKg.value);
    }
    if (fishingMethods.present) {
      map['fishing_methods'] = Variable<String>(
        $FishesTableTable.$converterfishingMethods.toSql(fishingMethods.value),
      );
    }
    if (baits.present) {
      map['baits'] = Variable<String>(
        $FishesTableTable.$converterbaits.toSql(baits.value),
      );
    }
    if (lures.present) {
      map['lures'] = Variable<String>(
        $FishesTableTable.$converterlures.toSql(lures.value),
      );
    }
    if (fishingTips.present) {
      map['fishing_tips'] = Variable<String>(
        $FishesTableTable.$converterfishingTips.toSql(fishingTips.value),
      );
    }
    if (proTips.present) {
      map['pro_tips'] = Variable<String>(
        $FishesTableTable.$converterproTips.toSql(proTips.value),
      );
    }
    if (bestMonths.present) {
      map['best_months'] = Variable<String>(
        $FishesTableTable.$converterbestMonths.toSql(bestMonths.value),
      );
    }
    if (bestTimeOfDay.present) {
      map['best_time_of_day'] = Variable<String>(
        $FishesTableTable.$converterbestTimeOfDay.toSql(bestTimeOfDay.value),
      );
    }
    if (fishingDepthMinM.present) {
      map['fishing_depth_min_m'] = Variable<double>(fishingDepthMinM.value);
    }
    if (fishingDepthMaxM.present) {
      map['fishing_depth_max_m'] = Variable<double>(fishingDepthMaxM.value);
    }
    if (biteTempMinC.present) {
      map['bite_temp_min_c'] = Variable<double>(biteTempMinC.value);
    }
    if (biteTempMaxC.present) {
      map['bite_temp_max_c'] = Variable<double>(biteTempMaxC.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(
        $FishesTableTable.$converterdifficulty.toSql(difficulty.value),
      );
    }
    if (biteActivityByMonth.present) {
      map['bite_activity_by_month'] = Variable<String>(
        $FishesTableTable.$converterbiteActivityByMonth.toSql(
          biteActivityByMonth.value,
        ),
      );
    }
    if (referenceImageUrl.present) {
      map['reference_image_url'] = Variable<String>(referenceImageUrl.value);
    }
    if (galleryUrls.present) {
      map['gallery_urls'] = Variable<String>(
        $FishesTableTable.$convertergalleryUrls.toSql(galleryUrls.value),
      );
    }
    if (habitatGalleryUrls.present) {
      map['habitat_gallery_urls'] = Variable<String>(
        $FishesTableTable.$converterhabitatGalleryUrls.toSql(
          habitatGalleryUrls.value,
        ),
      );
    }
    if (confusableWith.present) {
      map['confusable_with'] = Variable<String>(
        $FishesTableTable.$converterconfusableWith.toSql(confusableWith.value),
      );
    }
    if (weightCoeffA.present) {
      map['weight_coeff_a'] = Variable<double>(weightCoeffA.value);
    }
    if (weightExpB.present) {
      map['weight_exp_b'] = Variable<double>(weightExpB.value);
    }
    if (lengthType.present) {
      map['length_type'] = Variable<String>(
        $FishesTableTable.$converterlengthType.toSql(lengthType.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishesTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('scientificName: $scientificName, ')
          ..write('taxonomyOrder: $taxonomyOrder, ')
          ..write('family: $family, ')
          ..write('familyLatin: $familyLatin, ')
          ..write('genus: $genus, ')
          ..write('waterSalinity: $waterSalinity, ')
          ..write('dietType: $dietType, ')
          ..write('popularity: $popularity, ')
          ..write('labels: $labels, ')
          ..write('aliases: $aliases, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('identificationFeatures: $identificationFeatures, ')
          ..write('safetyNote: $safetyNote, ')
          ..write('iucnStatus: $iucnStatus, ')
          ..write('isProtected: $isProtected, ')
          ..write('protectionLevel: $protectionLevel, ')
          ..write('protectionNote: $protectionNote, ')
          ..write('minCatchLengthCm: $minCatchLengthCm, ')
          ..write('dailyBagLimitKg: $dailyBagLimitKg, ')
          ..write('dailyBagLimitCount: $dailyBagLimitCount, ')
          ..write('spawningBanMonths: $spawningBanMonths, ')
          ..write('spawningBanNote: $spawningBanNote, ')
          ..write('releaseAboveKg: $releaseAboveKg, ')
          ..write('regulationsUrl: $regulationsUrl, ')
          ..write('waterTypes: $waterTypes, ')
          ..write('minDepthM: $minDepthM, ')
          ..write('maxDepthM: $maxDepthM, ')
          ..write('bottomTypes: $bottomTypes, ')
          ..write('environmentDescription: $environmentDescription, ')
          ..write('flowPreference: $flowPreference, ')
          ..write('habitatTempMinC: $habitatTempMinC, ')
          ..write('habitatTempMaxC: $habitatTempMaxC, ')
          ..write('oxygenDemand: $oxygenDemand, ')
          ..write('regions: $regions, ')
          ..write('rfRegionCodes: $rfRegionCodes, ')
          ..write('rangeDescription: $rangeDescription, ')
          ..write('rangeVerified: $rangeVerified, ')
          ..write('isIntroduced: $isIntroduced, ')
          ..write('isInvasive: $isInvasive, ')
          ..write('rangeMapImageUrl: $rangeMapImageUrl, ')
          ..write('feedingBehavior: $feedingBehavior, ')
          ..write('activityPeriods: $activityPeriods, ')
          ..write('socialBehavior: $socialBehavior, ')
          ..write('winterBehavior: $winterBehavior, ')
          ..write('migrationType: $migrationType, ')
          ..write('preyItems: $preyItems, ')
          ..write('habitsNote: $habitsNote, ')
          ..write('spawningMonths: $spawningMonths, ')
          ..write('spawningTempLabel: $spawningTempLabel, ')
          ..write('spawningTempMinC: $spawningTempMinC, ')
          ..write('spawningTempMaxC: $spawningTempMaxC, ')
          ..write('spawningSubstrate: $spawningSubstrate, ')
          ..write('spawningNote: $spawningNote, ')
          ..write('minLengthCm: $minLengthCm, ')
          ..write('maxLengthCm: $maxLengthCm, ')
          ..write('avgWeightMinKg: $avgWeightMinKg, ')
          ..write('avgWeightMaxKg: $avgWeightMaxKg, ')
          ..write('minLifespanYears: $minLifespanYears, ')
          ..write('maxLifespanYears: $maxLifespanYears, ')
          ..write('maturityAgeYears: $maturityAgeYears, ')
          ..write('recordWeightKg: $recordWeightKg, ')
          ..write('recordLengthCm: $recordLengthCm, ')
          ..write('recordSource: $recordSource, ')
          ..write('trophyWeightKg: $trophyWeightKg, ')
          ..write('fishingMethods: $fishingMethods, ')
          ..write('baits: $baits, ')
          ..write('lures: $lures, ')
          ..write('fishingTips: $fishingTips, ')
          ..write('proTips: $proTips, ')
          ..write('bestMonths: $bestMonths, ')
          ..write('bestTimeOfDay: $bestTimeOfDay, ')
          ..write('fishingDepthMinM: $fishingDepthMinM, ')
          ..write('fishingDepthMaxM: $fishingDepthMaxM, ')
          ..write('biteTempMinC: $biteTempMinC, ')
          ..write('biteTempMaxC: $biteTempMaxC, ')
          ..write('difficulty: $difficulty, ')
          ..write('biteActivityByMonth: $biteActivityByMonth, ')
          ..write('referenceImageUrl: $referenceImageUrl, ')
          ..write('galleryUrls: $galleryUrls, ')
          ..write('habitatGalleryUrls: $habitatGalleryUrls, ')
          ..write('confusableWith: $confusableWith, ')
          ..write('weightCoeffA: $weightCoeffA, ')
          ..write('weightExpB: $weightExpB, ')
          ..write('lengthType: $lengthType')
          ..write(')'))
        .toString();
  }
}

class $FishDictionariesTableTable extends FishDictionariesTable
    with TableInfo<$FishDictionariesTableTable, FishDictionariesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishDictionariesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  labels =
      GeneratedColumn<String>(
        'labels',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Map<String, String>>(
        $FishDictionariesTableTable.$converterlabels,
      );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [category, code, labels, icon];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_dictionaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishDictionariesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {category, code};
  @override
  FishDictionariesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishDictionariesTableData(
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      labels: $FishDictionariesTableTable.$converterlabels.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}labels'],
        )!,
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
    );
  }

  @override
  $FishDictionariesTableTable createAlias(String alias) {
    return $FishDictionariesTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, String>, String> $converterlabels =
      const StringMapConverter();
}

class FishDictionariesTableData extends DataClass
    implements Insertable<FishDictionariesTableData> {
  /// Категория словаря: 'baits', 'lures', 'methods', 'prey_items', 'bottom_type'
  final String category;

  /// Ключ элемента: 'bloodworm', 'feeder'
  final String code;

  /// Переводы: {'ru': 'Мотыль', 'en': 'Bloodworm'}
  final Map<String, String> labels;

  /// Код иконки: 'svg:assets/icons/baits/worm.svg' или 'material:eco'
  final String? icon;
  const FishDictionariesTableData({
    required this.category,
    required this.code,
    required this.labels,
    this.icon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['category'] = Variable<String>(category);
    map['code'] = Variable<String>(code);
    {
      map['labels'] = Variable<String>(
        $FishDictionariesTableTable.$converterlabels.toSql(labels),
      );
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    return map;
  }

  FishDictionariesTableCompanion toCompanion(bool nullToAbsent) {
    return FishDictionariesTableCompanion(
      category: Value(category),
      code: Value(code),
      labels: Value(labels),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
    );
  }

  factory FishDictionariesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishDictionariesTableData(
      category: serializer.fromJson<String>(json['category']),
      code: serializer.fromJson<String>(json['code']),
      labels: serializer.fromJson<Map<String, String>>(json['labels']),
      icon: serializer.fromJson<String?>(json['icon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'category': serializer.toJson<String>(category),
      'code': serializer.toJson<String>(code),
      'labels': serializer.toJson<Map<String, String>>(labels),
      'icon': serializer.toJson<String?>(icon),
    };
  }

  FishDictionariesTableData copyWith({
    String? category,
    String? code,
    Map<String, String>? labels,
    Value<String?> icon = const Value.absent(),
  }) => FishDictionariesTableData(
    category: category ?? this.category,
    code: code ?? this.code,
    labels: labels ?? this.labels,
    icon: icon.present ? icon.value : this.icon,
  );
  FishDictionariesTableData copyWithCompanion(
    FishDictionariesTableCompanion data,
  ) {
    return FishDictionariesTableData(
      category: data.category.present ? data.category.value : this.category,
      code: data.code.present ? data.code.value : this.code,
      labels: data.labels.present ? data.labels.value : this.labels,
      icon: data.icon.present ? data.icon.value : this.icon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishDictionariesTableData(')
          ..write('category: $category, ')
          ..write('code: $code, ')
          ..write('labels: $labels, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(category, code, labels, icon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishDictionariesTableData &&
          other.category == this.category &&
          other.code == this.code &&
          other.labels == this.labels &&
          other.icon == this.icon);
}

class FishDictionariesTableCompanion
    extends UpdateCompanion<FishDictionariesTableData> {
  final Value<String> category;
  final Value<String> code;
  final Value<Map<String, String>> labels;
  final Value<String?> icon;
  final Value<int> rowid;
  const FishDictionariesTableCompanion({
    this.category = const Value.absent(),
    this.code = const Value.absent(),
    this.labels = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FishDictionariesTableCompanion.insert({
    required String category,
    required String code,
    required Map<String, String> labels,
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : category = Value(category),
       code = Value(code),
       labels = Value(labels);
  static Insertable<FishDictionariesTableData> custom({
    Expression<String>? category,
    Expression<String>? code,
    Expression<String>? labels,
    Expression<String>? icon,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (category != null) 'category': category,
      if (code != null) 'code': code,
      if (labels != null) 'labels': labels,
      if (icon != null) 'icon': icon,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FishDictionariesTableCompanion copyWith({
    Value<String>? category,
    Value<String>? code,
    Value<Map<String, String>>? labels,
    Value<String?>? icon,
    Value<int>? rowid,
  }) {
    return FishDictionariesTableCompanion(
      category: category ?? this.category,
      code: code ?? this.code,
      labels: labels ?? this.labels,
      icon: icon ?? this.icon,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (labels.present) {
      map['labels'] = Variable<String>(
        $FishDictionariesTableTable.$converterlabels.toSql(labels.value),
      );
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishDictionariesTableCompanion(')
          ..write('category: $category, ')
          ..write('code: $code, ')
          ..write('labels: $labels, ')
          ..write('icon: $icon, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScanResultsTableTable extends ScanResultsTable
    with TableInfo<$ScanResultsTableTable, ScanResultsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScanResultsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFishDetectedMeta = const VerificationMeta(
    'isFishDetected',
  );
  @override
  late final GeneratedColumn<bool> isFishDetected = GeneratedColumn<bool>(
    'is_fish_detected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_fish_detected" IN (0, 1))',
    ),
  );
  static const VerificationMeta _selectedFishIdMeta = const VerificationMeta(
    'selectedFishId',
  );
  @override
  late final GeneratedColumn<int> selectedFishId = GeneratedColumn<int>(
    'selected_fish_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fish_species (id)',
    ),
  );
  static const VerificationMeta _customUserLabelMeta = const VerificationMeta(
    'customUserLabel',
  );
  @override
  late final GeneratedColumn<String> customUserLabel = GeneratedColumn<String>(
    'custom_user_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    imagePath,
    isFishDetected,
    selectedFishId,
    customUserLabel,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScanResultsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('is_fish_detected')) {
      context.handle(
        _isFishDetectedMeta,
        isFishDetected.isAcceptableOrUnknown(
          data['is_fish_detected']!,
          _isFishDetectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isFishDetectedMeta);
    }
    if (data.containsKey('selected_fish_id')) {
      context.handle(
        _selectedFishIdMeta,
        selectedFishId.isAcceptableOrUnknown(
          data['selected_fish_id']!,
          _selectedFishIdMeta,
        ),
      );
    }
    if (data.containsKey('custom_user_label')) {
      context.handle(
        _customUserLabelMeta,
        customUserLabel.isAcceptableOrUnknown(
          data['custom_user_label']!,
          _customUserLabelMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScanResultsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanResultsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      isFishDetected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_fish_detected'],
      )!,
      selectedFishId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_fish_id'],
      ),
      customUserLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_user_label'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ScanResultsTableTable createAlias(String alias) {
    return $ScanResultsTableTable(attachedDatabase, alias);
  }
}

class ScanResultsTableData extends DataClass
    implements Insertable<ScanResultsTableData> {
  final int id;
  final String? imagePath;
  final bool isFishDetected;
  final int? selectedFishId;
  final String? customUserLabel;
  final DateTime createdAt;
  const ScanResultsTableData({
    required this.id,
    this.imagePath,
    required this.isFishDetected,
    this.selectedFishId,
    this.customUserLabel,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['is_fish_detected'] = Variable<bool>(isFishDetected);
    if (!nullToAbsent || selectedFishId != null) {
      map['selected_fish_id'] = Variable<int>(selectedFishId);
    }
    if (!nullToAbsent || customUserLabel != null) {
      map['custom_user_label'] = Variable<String>(customUserLabel);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ScanResultsTableCompanion toCompanion(bool nullToAbsent) {
    return ScanResultsTableCompanion(
      id: Value(id),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      isFishDetected: Value(isFishDetected),
      selectedFishId: selectedFishId == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedFishId),
      customUserLabel: customUserLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(customUserLabel),
      createdAt: Value(createdAt),
    );
  }

  factory ScanResultsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanResultsTableData(
      id: serializer.fromJson<int>(json['id']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      isFishDetected: serializer.fromJson<bool>(json['isFishDetected']),
      selectedFishId: serializer.fromJson<int?>(json['selectedFishId']),
      customUserLabel: serializer.fromJson<String?>(json['customUserLabel']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'imagePath': serializer.toJson<String?>(imagePath),
      'isFishDetected': serializer.toJson<bool>(isFishDetected),
      'selectedFishId': serializer.toJson<int?>(selectedFishId),
      'customUserLabel': serializer.toJson<String?>(customUserLabel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ScanResultsTableData copyWith({
    int? id,
    Value<String?> imagePath = const Value.absent(),
    bool? isFishDetected,
    Value<int?> selectedFishId = const Value.absent(),
    Value<String?> customUserLabel = const Value.absent(),
    DateTime? createdAt,
  }) => ScanResultsTableData(
    id: id ?? this.id,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    isFishDetected: isFishDetected ?? this.isFishDetected,
    selectedFishId: selectedFishId.present
        ? selectedFishId.value
        : this.selectedFishId,
    customUserLabel: customUserLabel.present
        ? customUserLabel.value
        : this.customUserLabel,
    createdAt: createdAt ?? this.createdAt,
  );
  ScanResultsTableData copyWithCompanion(ScanResultsTableCompanion data) {
    return ScanResultsTableData(
      id: data.id.present ? data.id.value : this.id,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      isFishDetected: data.isFishDetected.present
          ? data.isFishDetected.value
          : this.isFishDetected,
      selectedFishId: data.selectedFishId.present
          ? data.selectedFishId.value
          : this.selectedFishId,
      customUserLabel: data.customUserLabel.present
          ? data.customUserLabel.value
          : this.customUserLabel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanResultsTableData(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath, ')
          ..write('isFishDetected: $isFishDetected, ')
          ..write('selectedFishId: $selectedFishId, ')
          ..write('customUserLabel: $customUserLabel, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    imagePath,
    isFishDetected,
    selectedFishId,
    customUserLabel,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanResultsTableData &&
          other.id == this.id &&
          other.imagePath == this.imagePath &&
          other.isFishDetected == this.isFishDetected &&
          other.selectedFishId == this.selectedFishId &&
          other.customUserLabel == this.customUserLabel &&
          other.createdAt == this.createdAt);
}

class ScanResultsTableCompanion extends UpdateCompanion<ScanResultsTableData> {
  final Value<int> id;
  final Value<String?> imagePath;
  final Value<bool> isFishDetected;
  final Value<int?> selectedFishId;
  final Value<String?> customUserLabel;
  final Value<DateTime> createdAt;
  const ScanResultsTableCompanion({
    this.id = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.isFishDetected = const Value.absent(),
    this.selectedFishId = const Value.absent(),
    this.customUserLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ScanResultsTableCompanion.insert({
    this.id = const Value.absent(),
    this.imagePath = const Value.absent(),
    required bool isFishDetected,
    this.selectedFishId = const Value.absent(),
    this.customUserLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : isFishDetected = Value(isFishDetected);
  static Insertable<ScanResultsTableData> custom({
    Expression<int>? id,
    Expression<String>? imagePath,
    Expression<bool>? isFishDetected,
    Expression<int>? selectedFishId,
    Expression<String>? customUserLabel,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (imagePath != null) 'image_path': imagePath,
      if (isFishDetected != null) 'is_fish_detected': isFishDetected,
      if (selectedFishId != null) 'selected_fish_id': selectedFishId,
      if (customUserLabel != null) 'custom_user_label': customUserLabel,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ScanResultsTableCompanion copyWith({
    Value<int>? id,
    Value<String?>? imagePath,
    Value<bool>? isFishDetected,
    Value<int?>? selectedFishId,
    Value<String?>? customUserLabel,
    Value<DateTime>? createdAt,
  }) {
    return ScanResultsTableCompanion(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      isFishDetected: isFishDetected ?? this.isFishDetected,
      selectedFishId: selectedFishId ?? this.selectedFishId,
      customUserLabel: customUserLabel ?? this.customUserLabel,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (isFishDetected.present) {
      map['is_fish_detected'] = Variable<bool>(isFishDetected.value);
    }
    if (selectedFishId.present) {
      map['selected_fish_id'] = Variable<int>(selectedFishId.value);
    }
    if (customUserLabel.present) {
      map['custom_user_label'] = Variable<String>(customUserLabel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanResultsTableCompanion(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath, ')
          ..write('isFishDetected: $isFishDetected, ')
          ..write('selectedFishId: $selectedFishId, ')
          ..write('customUserLabel: $customUserLabel, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ScanPredictionsTableTable extends ScanPredictionsTable
    with TableInfo<$ScanPredictionsTableTable, ScanPredictionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScanPredictionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _scanResultIdMeta = const VerificationMeta(
    'scanResultId',
  );
  @override
  late final GeneratedColumn<int> scanResultId = GeneratedColumn<int>(
    'scan_result_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scan_results (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fishIdMeta = const VerificationMeta('fishId');
  @override
  late final GeneratedColumn<int> fishId = GeneratedColumn<int>(
    'fish_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fish_species (id)',
    ),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isBestMatchMeta = const VerificationMeta(
    'isBestMatch',
  );
  @override
  late final GeneratedColumn<bool> isBestMatch = GeneratedColumn<bool>(
    'is_best_match',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_best_match" IN (0, 1))',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>, String>
  labels =
      GeneratedColumn<String>(
        'labels',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Map<String, String>>(
        $ScanPredictionsTableTable.$converterlabels,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scanResultId,
    fishId,
    confidence,
    isBestMatch,
    code,
    scientificName,
    labels,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_predictions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScanPredictionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scan_result_id')) {
      context.handle(
        _scanResultIdMeta,
        scanResultId.isAcceptableOrUnknown(
          data['scan_result_id']!,
          _scanResultIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scanResultIdMeta);
    }
    if (data.containsKey('fish_id')) {
      context.handle(
        _fishIdMeta,
        fishId.isAcceptableOrUnknown(data['fish_id']!, _fishIdMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('is_best_match')) {
      context.handle(
        _isBestMatchMeta,
        isBestMatch.isAcceptableOrUnknown(
          data['is_best_match']!,
          _isBestMatchMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isBestMatchMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scientificNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScanPredictionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanPredictionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scanResultId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scan_result_id'],
      )!,
      fishId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fish_id'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      isBestMatch: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_best_match'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      )!,
      labels: $ScanPredictionsTableTable.$converterlabels.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}labels'],
        )!,
      ),
    );
  }

  @override
  $ScanPredictionsTableTable createAlias(String alias) {
    return $ScanPredictionsTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, String>, String> $converterlabels =
      const StringMapConverter();
}

class ScanPredictionsTableData extends DataClass
    implements Insertable<ScanPredictionsTableData> {
  final int id;
  final int scanResultId;
  final int? fishId;
  final double confidence;
  final bool isBestMatch;
  final String code;
  final String scientificName;
  final Map<String, String> labels;
  const ScanPredictionsTableData({
    required this.id,
    required this.scanResultId,
    this.fishId,
    required this.confidence,
    required this.isBestMatch,
    required this.code,
    required this.scientificName,
    required this.labels,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scan_result_id'] = Variable<int>(scanResultId);
    if (!nullToAbsent || fishId != null) {
      map['fish_id'] = Variable<int>(fishId);
    }
    map['confidence'] = Variable<double>(confidence);
    map['is_best_match'] = Variable<bool>(isBestMatch);
    map['code'] = Variable<String>(code);
    map['scientific_name'] = Variable<String>(scientificName);
    {
      map['labels'] = Variable<String>(
        $ScanPredictionsTableTable.$converterlabels.toSql(labels),
      );
    }
    return map;
  }

  ScanPredictionsTableCompanion toCompanion(bool nullToAbsent) {
    return ScanPredictionsTableCompanion(
      id: Value(id),
      scanResultId: Value(scanResultId),
      fishId: fishId == null && nullToAbsent
          ? const Value.absent()
          : Value(fishId),
      confidence: Value(confidence),
      isBestMatch: Value(isBestMatch),
      code: Value(code),
      scientificName: Value(scientificName),
      labels: Value(labels),
    );
  }

  factory ScanPredictionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanPredictionsTableData(
      id: serializer.fromJson<int>(json['id']),
      scanResultId: serializer.fromJson<int>(json['scanResultId']),
      fishId: serializer.fromJson<int?>(json['fishId']),
      confidence: serializer.fromJson<double>(json['confidence']),
      isBestMatch: serializer.fromJson<bool>(json['isBestMatch']),
      code: serializer.fromJson<String>(json['code']),
      scientificName: serializer.fromJson<String>(json['scientificName']),
      labels: serializer.fromJson<Map<String, String>>(json['labels']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scanResultId': serializer.toJson<int>(scanResultId),
      'fishId': serializer.toJson<int?>(fishId),
      'confidence': serializer.toJson<double>(confidence),
      'isBestMatch': serializer.toJson<bool>(isBestMatch),
      'code': serializer.toJson<String>(code),
      'scientificName': serializer.toJson<String>(scientificName),
      'labels': serializer.toJson<Map<String, String>>(labels),
    };
  }

  ScanPredictionsTableData copyWith({
    int? id,
    int? scanResultId,
    Value<int?> fishId = const Value.absent(),
    double? confidence,
    bool? isBestMatch,
    String? code,
    String? scientificName,
    Map<String, String>? labels,
  }) => ScanPredictionsTableData(
    id: id ?? this.id,
    scanResultId: scanResultId ?? this.scanResultId,
    fishId: fishId.present ? fishId.value : this.fishId,
    confidence: confidence ?? this.confidence,
    isBestMatch: isBestMatch ?? this.isBestMatch,
    code: code ?? this.code,
    scientificName: scientificName ?? this.scientificName,
    labels: labels ?? this.labels,
  );
  ScanPredictionsTableData copyWithCompanion(
    ScanPredictionsTableCompanion data,
  ) {
    return ScanPredictionsTableData(
      id: data.id.present ? data.id.value : this.id,
      scanResultId: data.scanResultId.present
          ? data.scanResultId.value
          : this.scanResultId,
      fishId: data.fishId.present ? data.fishId.value : this.fishId,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      isBestMatch: data.isBestMatch.present
          ? data.isBestMatch.value
          : this.isBestMatch,
      code: data.code.present ? data.code.value : this.code,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      labels: data.labels.present ? data.labels.value : this.labels,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanPredictionsTableData(')
          ..write('id: $id, ')
          ..write('scanResultId: $scanResultId, ')
          ..write('fishId: $fishId, ')
          ..write('confidence: $confidence, ')
          ..write('isBestMatch: $isBestMatch, ')
          ..write('code: $code, ')
          ..write('scientificName: $scientificName, ')
          ..write('labels: $labels')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scanResultId,
    fishId,
    confidence,
    isBestMatch,
    code,
    scientificName,
    labels,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanPredictionsTableData &&
          other.id == this.id &&
          other.scanResultId == this.scanResultId &&
          other.fishId == this.fishId &&
          other.confidence == this.confidence &&
          other.isBestMatch == this.isBestMatch &&
          other.code == this.code &&
          other.scientificName == this.scientificName &&
          other.labels == this.labels);
}

class ScanPredictionsTableCompanion
    extends UpdateCompanion<ScanPredictionsTableData> {
  final Value<int> id;
  final Value<int> scanResultId;
  final Value<int?> fishId;
  final Value<double> confidence;
  final Value<bool> isBestMatch;
  final Value<String> code;
  final Value<String> scientificName;
  final Value<Map<String, String>> labels;
  const ScanPredictionsTableCompanion({
    this.id = const Value.absent(),
    this.scanResultId = const Value.absent(),
    this.fishId = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isBestMatch = const Value.absent(),
    this.code = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.labels = const Value.absent(),
  });
  ScanPredictionsTableCompanion.insert({
    this.id = const Value.absent(),
    required int scanResultId,
    this.fishId = const Value.absent(),
    required double confidence,
    required bool isBestMatch,
    required String code,
    required String scientificName,
    required Map<String, String> labels,
  }) : scanResultId = Value(scanResultId),
       confidence = Value(confidence),
       isBestMatch = Value(isBestMatch),
       code = Value(code),
       scientificName = Value(scientificName),
       labels = Value(labels);
  static Insertable<ScanPredictionsTableData> custom({
    Expression<int>? id,
    Expression<int>? scanResultId,
    Expression<int>? fishId,
    Expression<double>? confidence,
    Expression<bool>? isBestMatch,
    Expression<String>? code,
    Expression<String>? scientificName,
    Expression<String>? labels,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scanResultId != null) 'scan_result_id': scanResultId,
      if (fishId != null) 'fish_id': fishId,
      if (confidence != null) 'confidence': confidence,
      if (isBestMatch != null) 'is_best_match': isBestMatch,
      if (code != null) 'code': code,
      if (scientificName != null) 'scientific_name': scientificName,
      if (labels != null) 'labels': labels,
    });
  }

  ScanPredictionsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? scanResultId,
    Value<int?>? fishId,
    Value<double>? confidence,
    Value<bool>? isBestMatch,
    Value<String>? code,
    Value<String>? scientificName,
    Value<Map<String, String>>? labels,
  }) {
    return ScanPredictionsTableCompanion(
      id: id ?? this.id,
      scanResultId: scanResultId ?? this.scanResultId,
      fishId: fishId ?? this.fishId,
      confidence: confidence ?? this.confidence,
      isBestMatch: isBestMatch ?? this.isBestMatch,
      code: code ?? this.code,
      scientificName: scientificName ?? this.scientificName,
      labels: labels ?? this.labels,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scanResultId.present) {
      map['scan_result_id'] = Variable<int>(scanResultId.value);
    }
    if (fishId.present) {
      map['fish_id'] = Variable<int>(fishId.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (isBestMatch.present) {
      map['is_best_match'] = Variable<bool>(isBestMatch.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (labels.present) {
      map['labels'] = Variable<String>(
        $ScanPredictionsTableTable.$converterlabels.toSql(labels.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanPredictionsTableCompanion(')
          ..write('id: $id, ')
          ..write('scanResultId: $scanResultId, ')
          ..write('fishId: $fishId, ')
          ..write('confidence: $confidence, ')
          ..write('isBestMatch: $isBestMatch, ')
          ..write('code: $code, ')
          ..write('scientificName: $scientificName, ')
          ..write('labels: $labels')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FishesTableTable fishesTable = $FishesTableTable(this);
  late final $FishDictionariesTableTable fishDictionariesTable =
      $FishDictionariesTableTable(this);
  late final $ScanResultsTableTable scanResultsTable = $ScanResultsTableTable(
    this,
  );
  late final $ScanPredictionsTableTable scanPredictionsTable =
      $ScanPredictionsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    fishesTable,
    fishDictionariesTable,
    scanResultsTable,
    scanPredictionsTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'scan_results',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('scan_predictions', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$FishesTableTableCreateCompanionBuilder =
    FishesTableCompanion Function({
      Value<int> id,
      required String code,
      required String scientificName,
      Value<String?> taxonomyOrder,
      Value<String?> family,
      Value<String?> familyLatin,
      Value<String?> genus,
      Value<WaterSalinity> waterSalinity,
      Value<DietType> dietType,
      Value<int> popularity,
      required Map<String, String> labels,
      Value<Map<String, List<String>>> aliases,
      Value<Map<String, String>> shortDescription,
      Value<Map<String, String>> fullDescription,
      Value<Map<String, List<String>>> identificationFeatures,
      Value<Map<String, String>> safetyNote,
      Value<IucnStatus> iucnStatus,
      Value<bool> isProtected,
      Value<ProtectionLevel> protectionLevel,
      Value<Map<String, String>> protectionNote,
      Value<int?> minCatchLengthCm,
      Value<double?> dailyBagLimitKg,
      Value<int?> dailyBagLimitCount,
      Value<List<int>> spawningBanMonths,
      Value<Map<String, String>> spawningBanNote,
      Value<double?> releaseAboveKg,
      Value<String?> regulationsUrl,
      Value<List<WaterType>> waterTypes,
      Value<double?> minDepthM,
      Value<double?> maxDepthM,
      Value<List<String>> bottomTypes,
      Value<Map<String, String>> environmentDescription,
      Value<FlowPreference?> flowPreference,
      Value<double?> habitatTempMinC,
      Value<double?> habitatTempMaxC,
      Value<OxygenDemand?> oxygenDemand,
      Value<List<RegionPresenceModel>> regions,
      Value<List<int>> rfRegionCodes,
      Value<Map<String, String>> rangeDescription,
      Value<bool> rangeVerified,
      Value<bool> isIntroduced,
      Value<bool> isInvasive,
      Value<String?> rangeMapImageUrl,
      Value<FeedingBehavior?> feedingBehavior,
      Value<List<ActivityPeriod>> activityPeriods,
      Value<SocialBehavior?> socialBehavior,
      Value<WinterBehavior?> winterBehavior,
      Value<MigrationType?> migrationType,
      Value<List<String>> preyItems,
      Value<Map<String, String>> habitsNote,
      Value<List<int>> spawningMonths,
      Value<String?> spawningTempLabel,
      Value<double?> spawningTempMinC,
      Value<double?> spawningTempMaxC,
      Value<List<String>> spawningSubstrate,
      Value<Map<String, String>> spawningNote,
      Value<int?> minLengthCm,
      Value<int?> maxLengthCm,
      Value<double?> avgWeightMinKg,
      Value<double?> avgWeightMaxKg,
      Value<int?> minLifespanYears,
      Value<int?> maxLifespanYears,
      Value<int?> maturityAgeYears,
      Value<double?> recordWeightKg,
      Value<int?> recordLengthCm,
      Value<String?> recordSource,
      Value<double?> trophyWeightKg,
      Value<List<String>> fishingMethods,
      Value<List<String>> baits,
      Value<List<String>> lures,
      Value<Map<String, String>> fishingTips,
      Value<Map<String, List<String>>> proTips,
      Value<List<int>> bestMonths,
      Value<List<ActivityPeriod>> bestTimeOfDay,
      Value<double?> fishingDepthMinM,
      Value<double?> fishingDepthMaxM,
      Value<double?> biteTempMinC,
      Value<double?> biteTempMaxC,
      Value<FishingDifficulty?> difficulty,
      Value<List<int>> biteActivityByMonth,
      Value<String?> referenceImageUrl,
      Value<List<String>> galleryUrls,
      Value<List<String>> habitatGalleryUrls,
      Value<List<ConfusableSpeciesModel>> confusableWith,
      Value<double?> weightCoeffA,
      Value<double?> weightExpB,
      Value<LengthMeasureType> lengthType,
    });
typedef $$FishesTableTableUpdateCompanionBuilder =
    FishesTableCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> scientificName,
      Value<String?> taxonomyOrder,
      Value<String?> family,
      Value<String?> familyLatin,
      Value<String?> genus,
      Value<WaterSalinity> waterSalinity,
      Value<DietType> dietType,
      Value<int> popularity,
      Value<Map<String, String>> labels,
      Value<Map<String, List<String>>> aliases,
      Value<Map<String, String>> shortDescription,
      Value<Map<String, String>> fullDescription,
      Value<Map<String, List<String>>> identificationFeatures,
      Value<Map<String, String>> safetyNote,
      Value<IucnStatus> iucnStatus,
      Value<bool> isProtected,
      Value<ProtectionLevel> protectionLevel,
      Value<Map<String, String>> protectionNote,
      Value<int?> minCatchLengthCm,
      Value<double?> dailyBagLimitKg,
      Value<int?> dailyBagLimitCount,
      Value<List<int>> spawningBanMonths,
      Value<Map<String, String>> spawningBanNote,
      Value<double?> releaseAboveKg,
      Value<String?> regulationsUrl,
      Value<List<WaterType>> waterTypes,
      Value<double?> minDepthM,
      Value<double?> maxDepthM,
      Value<List<String>> bottomTypes,
      Value<Map<String, String>> environmentDescription,
      Value<FlowPreference?> flowPreference,
      Value<double?> habitatTempMinC,
      Value<double?> habitatTempMaxC,
      Value<OxygenDemand?> oxygenDemand,
      Value<List<RegionPresenceModel>> regions,
      Value<List<int>> rfRegionCodes,
      Value<Map<String, String>> rangeDescription,
      Value<bool> rangeVerified,
      Value<bool> isIntroduced,
      Value<bool> isInvasive,
      Value<String?> rangeMapImageUrl,
      Value<FeedingBehavior?> feedingBehavior,
      Value<List<ActivityPeriod>> activityPeriods,
      Value<SocialBehavior?> socialBehavior,
      Value<WinterBehavior?> winterBehavior,
      Value<MigrationType?> migrationType,
      Value<List<String>> preyItems,
      Value<Map<String, String>> habitsNote,
      Value<List<int>> spawningMonths,
      Value<String?> spawningTempLabel,
      Value<double?> spawningTempMinC,
      Value<double?> spawningTempMaxC,
      Value<List<String>> spawningSubstrate,
      Value<Map<String, String>> spawningNote,
      Value<int?> minLengthCm,
      Value<int?> maxLengthCm,
      Value<double?> avgWeightMinKg,
      Value<double?> avgWeightMaxKg,
      Value<int?> minLifespanYears,
      Value<int?> maxLifespanYears,
      Value<int?> maturityAgeYears,
      Value<double?> recordWeightKg,
      Value<int?> recordLengthCm,
      Value<String?> recordSource,
      Value<double?> trophyWeightKg,
      Value<List<String>> fishingMethods,
      Value<List<String>> baits,
      Value<List<String>> lures,
      Value<Map<String, String>> fishingTips,
      Value<Map<String, List<String>>> proTips,
      Value<List<int>> bestMonths,
      Value<List<ActivityPeriod>> bestTimeOfDay,
      Value<double?> fishingDepthMinM,
      Value<double?> fishingDepthMaxM,
      Value<double?> biteTempMinC,
      Value<double?> biteTempMaxC,
      Value<FishingDifficulty?> difficulty,
      Value<List<int>> biteActivityByMonth,
      Value<String?> referenceImageUrl,
      Value<List<String>> galleryUrls,
      Value<List<String>> habitatGalleryUrls,
      Value<List<ConfusableSpeciesModel>> confusableWith,
      Value<double?> weightCoeffA,
      Value<double?> weightExpB,
      Value<LengthMeasureType> lengthType,
    });

final class $$FishesTableTableReferences
    extends BaseReferences<_$AppDatabase, $FishesTableTable, FishesTableData> {
  $$FishesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ScanResultsTableTable, List<ScanResultsTableData>>
  _scanResultsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scanResultsTable,
    aliasName: 'fish_species__id__scan_results__selected_fish_id',
  );

  $$ScanResultsTableTableProcessedTableManager get scanResultsTableRefs {
    final manager = $$ScanResultsTableTableTableManager(
      $_db,
      $_db.scanResultsTable,
    ).filter((f) => f.selectedFishId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scanResultsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ScanPredictionsTableTable,
    List<ScanPredictionsTableData>
  >
  _scanPredictionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scanPredictionsTable,
        aliasName: 'fish_species__id__scan_predictions__fish_id',
      );

  $$ScanPredictionsTableTableProcessedTableManager
  get scanPredictionsTableRefs {
    final manager = $$ScanPredictionsTableTableTableManager(
      $_db,
      $_db.scanPredictionsTable,
    ).filter((f) => f.fishId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scanPredictionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FishesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FishesTableTable> {
  $$FishesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxonomyOrder => $composableBuilder(
    column: $table.taxonomyOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get family => $composableBuilder(
    column: $table.family,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyLatin => $composableBuilder(
    column: $table.familyLatin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genus => $composableBuilder(
    column: $table.genus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WaterSalinity, WaterSalinity, String>
  get waterSalinity => $composableBuilder(
    column: $table.waterSalinity,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DietType, DietType, String> get dietType =>
      $composableBuilder(
        column: $table.dietType,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get popularity => $composableBuilder(
    column: $table.popularity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, List<String>>,
    Map<String, List<String>>,
    String
  >
  get aliases => $composableBuilder(
    column: $table.aliases,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, List<String>>,
    Map<String, List<String>>,
    String
  >
  get identificationFeatures => $composableBuilder(
    column: $table.identificationFeatures,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get safetyNote => $composableBuilder(
    column: $table.safetyNote,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<IucnStatus, IucnStatus, String>
  get iucnStatus => $composableBuilder(
    column: $table.iucnStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isProtected => $composableBuilder(
    column: $table.isProtected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ProtectionLevel, ProtectionLevel, String>
  get protectionLevel => $composableBuilder(
    column: $table.protectionLevel,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get protectionNote => $composableBuilder(
    column: $table.protectionNote,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get minCatchLengthCm => $composableBuilder(
    column: $table.minCatchLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyBagLimitKg => $composableBuilder(
    column: $table.dailyBagLimitKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyBagLimitCount => $composableBuilder(
    column: $table.dailyBagLimitCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
  get spawningBanMonths => $composableBuilder(
    column: $table.spawningBanMonths,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get spawningBanNote => $composableBuilder(
    column: $table.spawningBanNote,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get releaseAboveKg => $composableBuilder(
    column: $table.releaseAboveKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regulationsUrl => $composableBuilder(
    column: $table.regulationsUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<WaterType>, List<WaterType>, String>
  get waterTypes => $composableBuilder(
    column: $table.waterTypes,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get minDepthM => $composableBuilder(
    column: $table.minDepthM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDepthM => $composableBuilder(
    column: $table.maxDepthM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get bottomTypes => $composableBuilder(
    column: $table.bottomTypes,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get environmentDescription => $composableBuilder(
    column: $table.environmentDescription,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<FlowPreference?, FlowPreference, String>
  get flowPreference => $composableBuilder(
    column: $table.flowPreference,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get habitatTempMinC => $composableBuilder(
    column: $table.habitatTempMinC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get habitatTempMaxC => $composableBuilder(
    column: $table.habitatTempMaxC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OxygenDemand?, OxygenDemand, String>
  get oxygenDemand => $composableBuilder(
    column: $table.oxygenDemand,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<RegionPresenceModel>,
    List<RegionPresenceModel>,
    String
  >
  get regions => $composableBuilder(
    column: $table.regions,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
  get rfRegionCodes => $composableBuilder(
    column: $table.rfRegionCodes,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get rangeDescription => $composableBuilder(
    column: $table.rangeDescription,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get rangeVerified => $composableBuilder(
    column: $table.rangeVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isIntroduced => $composableBuilder(
    column: $table.isIntroduced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInvasive => $composableBuilder(
    column: $table.isInvasive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rangeMapImageUrl => $composableBuilder(
    column: $table.rangeMapImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FeedingBehavior?, FeedingBehavior, String>
  get feedingBehavior => $composableBuilder(
    column: $table.feedingBehavior,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<ActivityPeriod>,
    List<ActivityPeriod>,
    String
  >
  get activityPeriods => $composableBuilder(
    column: $table.activityPeriods,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<SocialBehavior?, SocialBehavior, String>
  get socialBehavior => $composableBuilder(
    column: $table.socialBehavior,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<WinterBehavior?, WinterBehavior, String>
  get winterBehavior => $composableBuilder(
    column: $table.winterBehavior,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<MigrationType?, MigrationType, String>
  get migrationType => $composableBuilder(
    column: $table.migrationType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get preyItems => $composableBuilder(
    column: $table.preyItems,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get habitsNote => $composableBuilder(
    column: $table.habitsNote,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
  get spawningMonths => $composableBuilder(
    column: $table.spawningMonths,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get spawningTempLabel => $composableBuilder(
    column: $table.spawningTempLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get spawningTempMinC => $composableBuilder(
    column: $table.spawningTempMinC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get spawningTempMaxC => $composableBuilder(
    column: $table.spawningTempMaxC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get spawningSubstrate => $composableBuilder(
    column: $table.spawningSubstrate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get spawningNote => $composableBuilder(
    column: $table.spawningNote,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get minLengthCm => $composableBuilder(
    column: $table.minLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgWeightMinKg => $composableBuilder(
    column: $table.avgWeightMinKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgWeightMaxKg => $composableBuilder(
    column: $table.avgWeightMaxKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minLifespanYears => $composableBuilder(
    column: $table.minLifespanYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxLifespanYears => $composableBuilder(
    column: $table.maxLifespanYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maturityAgeYears => $composableBuilder(
    column: $table.maturityAgeYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get recordWeightKg => $composableBuilder(
    column: $table.recordWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordLengthCm => $composableBuilder(
    column: $table.recordLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordSource => $composableBuilder(
    column: $table.recordSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get trophyWeightKg => $composableBuilder(
    column: $table.trophyWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get fishingMethods => $composableBuilder(
    column: $table.fishingMethods,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get baits => $composableBuilder(
    column: $table.baits,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get lures => $composableBuilder(
    column: $table.lures,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get fishingTips => $composableBuilder(
    column: $table.fishingTips,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, List<String>>,
    Map<String, List<String>>,
    String
  >
  get proTips => $composableBuilder(
    column: $table.proTips,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String> get bestMonths =>
      $composableBuilder(
        column: $table.bestMonths,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<
    List<ActivityPeriod>,
    List<ActivityPeriod>,
    String
  >
  get bestTimeOfDay => $composableBuilder(
    column: $table.bestTimeOfDay,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get fishingDepthMinM => $composableBuilder(
    column: $table.fishingDepthMinM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fishingDepthMaxM => $composableBuilder(
    column: $table.fishingDepthMaxM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biteTempMinC => $composableBuilder(
    column: $table.biteTempMinC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biteTempMaxC => $composableBuilder(
    column: $table.biteTempMaxC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FishingDifficulty?, FishingDifficulty, String>
  get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
  get biteActivityByMonth => $composableBuilder(
    column: $table.biteActivityByMonth,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get referenceImageUrl => $composableBuilder(
    column: $table.referenceImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get galleryUrls => $composableBuilder(
    column: $table.galleryUrls,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get habitatGalleryUrls => $composableBuilder(
    column: $table.habitatGalleryUrls,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<ConfusableSpeciesModel>,
    List<ConfusableSpeciesModel>,
    String
  >
  get confusableWith => $composableBuilder(
    column: $table.confusableWith,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get weightCoeffA => $composableBuilder(
    column: $table.weightCoeffA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightExpB => $composableBuilder(
    column: $table.weightExpB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LengthMeasureType, LengthMeasureType, String>
  get lengthType => $composableBuilder(
    column: $table.lengthType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> scanResultsTableRefs(
    Expression<bool> Function($$ScanResultsTableTableFilterComposer f) f,
  ) {
    final $$ScanResultsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scanResultsTable,
      getReferencedColumn: (t) => t.selectedFishId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanResultsTableTableFilterComposer(
            $db: $db,
            $table: $db.scanResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scanPredictionsTableRefs(
    Expression<bool> Function($$ScanPredictionsTableTableFilterComposer f) f,
  ) {
    final $$ScanPredictionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scanPredictionsTable,
      getReferencedColumn: (t) => t.fishId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanPredictionsTableTableFilterComposer(
            $db: $db,
            $table: $db.scanPredictionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FishesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FishesTableTable> {
  $$FishesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxonomyOrder => $composableBuilder(
    column: $table.taxonomyOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get family => $composableBuilder(
    column: $table.family,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyLatin => $composableBuilder(
    column: $table.familyLatin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genus => $composableBuilder(
    column: $table.genus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterSalinity => $composableBuilder(
    column: $table.waterSalinity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietType => $composableBuilder(
    column: $table.dietType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get popularity => $composableBuilder(
    column: $table.popularity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aliases => $composableBuilder(
    column: $table.aliases,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get identificationFeatures => $composableBuilder(
    column: $table.identificationFeatures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get safetyNote => $composableBuilder(
    column: $table.safetyNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iucnStatus => $composableBuilder(
    column: $table.iucnStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProtected => $composableBuilder(
    column: $table.isProtected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protectionLevel => $composableBuilder(
    column: $table.protectionLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protectionNote => $composableBuilder(
    column: $table.protectionNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minCatchLengthCm => $composableBuilder(
    column: $table.minCatchLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyBagLimitKg => $composableBuilder(
    column: $table.dailyBagLimitKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyBagLimitCount => $composableBuilder(
    column: $table.dailyBagLimitCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningBanMonths => $composableBuilder(
    column: $table.spawningBanMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningBanNote => $composableBuilder(
    column: $table.spawningBanNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get releaseAboveKg => $composableBuilder(
    column: $table.releaseAboveKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regulationsUrl => $composableBuilder(
    column: $table.regulationsUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterTypes => $composableBuilder(
    column: $table.waterTypes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minDepthM => $composableBuilder(
    column: $table.minDepthM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDepthM => $composableBuilder(
    column: $table.maxDepthM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bottomTypes => $composableBuilder(
    column: $table.bottomTypes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get environmentDescription => $composableBuilder(
    column: $table.environmentDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flowPreference => $composableBuilder(
    column: $table.flowPreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get habitatTempMinC => $composableBuilder(
    column: $table.habitatTempMinC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get habitatTempMaxC => $composableBuilder(
    column: $table.habitatTempMaxC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oxygenDemand => $composableBuilder(
    column: $table.oxygenDemand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regions => $composableBuilder(
    column: $table.regions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rfRegionCodes => $composableBuilder(
    column: $table.rfRegionCodes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rangeDescription => $composableBuilder(
    column: $table.rangeDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rangeVerified => $composableBuilder(
    column: $table.rangeVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isIntroduced => $composableBuilder(
    column: $table.isIntroduced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInvasive => $composableBuilder(
    column: $table.isInvasive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rangeMapImageUrl => $composableBuilder(
    column: $table.rangeMapImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedingBehavior => $composableBuilder(
    column: $table.feedingBehavior,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityPeriods => $composableBuilder(
    column: $table.activityPeriods,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get socialBehavior => $composableBuilder(
    column: $table.socialBehavior,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get winterBehavior => $composableBuilder(
    column: $table.winterBehavior,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get migrationType => $composableBuilder(
    column: $table.migrationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preyItems => $composableBuilder(
    column: $table.preyItems,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitsNote => $composableBuilder(
    column: $table.habitsNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningMonths => $composableBuilder(
    column: $table.spawningMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningTempLabel => $composableBuilder(
    column: $table.spawningTempLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get spawningTempMinC => $composableBuilder(
    column: $table.spawningTempMinC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get spawningTempMaxC => $composableBuilder(
    column: $table.spawningTempMaxC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningSubstrate => $composableBuilder(
    column: $table.spawningSubstrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spawningNote => $composableBuilder(
    column: $table.spawningNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minLengthCm => $composableBuilder(
    column: $table.minLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgWeightMinKg => $composableBuilder(
    column: $table.avgWeightMinKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgWeightMaxKg => $composableBuilder(
    column: $table.avgWeightMaxKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minLifespanYears => $composableBuilder(
    column: $table.minLifespanYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxLifespanYears => $composableBuilder(
    column: $table.maxLifespanYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maturityAgeYears => $composableBuilder(
    column: $table.maturityAgeYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get recordWeightKg => $composableBuilder(
    column: $table.recordWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordLengthCm => $composableBuilder(
    column: $table.recordLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordSource => $composableBuilder(
    column: $table.recordSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get trophyWeightKg => $composableBuilder(
    column: $table.trophyWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fishingMethods => $composableBuilder(
    column: $table.fishingMethods,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baits => $composableBuilder(
    column: $table.baits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lures => $composableBuilder(
    column: $table.lures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fishingTips => $composableBuilder(
    column: $table.fishingTips,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proTips => $composableBuilder(
    column: $table.proTips,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bestMonths => $composableBuilder(
    column: $table.bestMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bestTimeOfDay => $composableBuilder(
    column: $table.bestTimeOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fishingDepthMinM => $composableBuilder(
    column: $table.fishingDepthMinM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fishingDepthMaxM => $composableBuilder(
    column: $table.fishingDepthMaxM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biteTempMinC => $composableBuilder(
    column: $table.biteTempMinC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biteTempMaxC => $composableBuilder(
    column: $table.biteTempMaxC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biteActivityByMonth => $composableBuilder(
    column: $table.biteActivityByMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceImageUrl => $composableBuilder(
    column: $table.referenceImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get galleryUrls => $composableBuilder(
    column: $table.galleryUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitatGalleryUrls => $composableBuilder(
    column: $table.habitatGalleryUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confusableWith => $composableBuilder(
    column: $table.confusableWith,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightCoeffA => $composableBuilder(
    column: $table.weightCoeffA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightExpB => $composableBuilder(
    column: $table.weightExpB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lengthType => $composableBuilder(
    column: $table.lengthType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FishesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FishesTableTable> {
  $$FishesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taxonomyOrder => $composableBuilder(
    column: $table.taxonomyOrder,
    builder: (column) => column,
  );

  GeneratedColumn<String> get family =>
      $composableBuilder(column: $table.family, builder: (column) => column);

  GeneratedColumn<String> get familyLatin => $composableBuilder(
    column: $table.familyLatin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genus =>
      $composableBuilder(column: $table.genus, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WaterSalinity, String> get waterSalinity =>
      $composableBuilder(
        column: $table.waterSalinity,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DietType, String> get dietType =>
      $composableBuilder(column: $table.dietType, builder: (column) => column);

  GeneratedColumn<int> get popularity => $composableBuilder(
    column: $table.popularity,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String> get labels =>
      $composableBuilder(column: $table.labels, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  get aliases =>
      $composableBuilder(column: $table.aliases, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  get identificationFeatures => $composableBuilder(
    column: $table.identificationFeatures,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get safetyNote => $composableBuilder(
    column: $table.safetyNote,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<IucnStatus, String> get iucnStatus =>
      $composableBuilder(
        column: $table.iucnStatus,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isProtected => $composableBuilder(
    column: $table.isProtected,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ProtectionLevel, String>
  get protectionLevel => $composableBuilder(
    column: $table.protectionLevel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get protectionNote => $composableBuilder(
    column: $table.protectionNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minCatchLengthCm => $composableBuilder(
    column: $table.minCatchLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dailyBagLimitKg => $composableBuilder(
    column: $table.dailyBagLimitKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyBagLimitCount => $composableBuilder(
    column: $table.dailyBagLimitCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<int>, String> get spawningBanMonths =>
      $composableBuilder(
        column: $table.spawningBanMonths,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get spawningBanNote => $composableBuilder(
    column: $table.spawningBanNote,
    builder: (column) => column,
  );

  GeneratedColumn<double> get releaseAboveKg => $composableBuilder(
    column: $table.releaseAboveKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get regulationsUrl => $composableBuilder(
    column: $table.regulationsUrl,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<WaterType>, String> get waterTypes =>
      $composableBuilder(
        column: $table.waterTypes,
        builder: (column) => column,
      );

  GeneratedColumn<double> get minDepthM =>
      $composableBuilder(column: $table.minDepthM, builder: (column) => column);

  GeneratedColumn<double> get maxDepthM =>
      $composableBuilder(column: $table.maxDepthM, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get bottomTypes =>
      $composableBuilder(
        column: $table.bottomTypes,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get environmentDescription => $composableBuilder(
    column: $table.environmentDescription,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<FlowPreference?, String>
  get flowPreference => $composableBuilder(
    column: $table.flowPreference,
    builder: (column) => column,
  );

  GeneratedColumn<double> get habitatTempMinC => $composableBuilder(
    column: $table.habitatTempMinC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get habitatTempMaxC => $composableBuilder(
    column: $table.habitatTempMaxC,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<OxygenDemand?, String> get oxygenDemand =>
      $composableBuilder(
        column: $table.oxygenDemand,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<RegionPresenceModel>, String>
  get regions =>
      $composableBuilder(column: $table.regions, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<int>, String> get rfRegionCodes =>
      $composableBuilder(
        column: $table.rfRegionCodes,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get rangeDescription => $composableBuilder(
    column: $table.rangeDescription,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get rangeVerified => $composableBuilder(
    column: $table.rangeVerified,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isIntroduced => $composableBuilder(
    column: $table.isIntroduced,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isInvasive => $composableBuilder(
    column: $table.isInvasive,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rangeMapImageUrl => $composableBuilder(
    column: $table.rangeMapImageUrl,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<FeedingBehavior?, String>
  get feedingBehavior => $composableBuilder(
    column: $table.feedingBehavior,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<ActivityPeriod>, String>
  get activityPeriods => $composableBuilder(
    column: $table.activityPeriods,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SocialBehavior?, String>
  get socialBehavior => $composableBuilder(
    column: $table.socialBehavior,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<WinterBehavior?, String>
  get winterBehavior => $composableBuilder(
    column: $table.winterBehavior,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MigrationType?, String> get migrationType =>
      $composableBuilder(
        column: $table.migrationType,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<String>, String> get preyItems =>
      $composableBuilder(column: $table.preyItems, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get habitsNote => $composableBuilder(
    column: $table.habitsNote,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<int>, String> get spawningMonths =>
      $composableBuilder(
        column: $table.spawningMonths,
        builder: (column) => column,
      );

  GeneratedColumn<String> get spawningTempLabel => $composableBuilder(
    column: $table.spawningTempLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get spawningTempMinC => $composableBuilder(
    column: $table.spawningTempMinC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get spawningTempMaxC => $composableBuilder(
    column: $table.spawningTempMaxC,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String>
  get spawningSubstrate => $composableBuilder(
    column: $table.spawningSubstrate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get spawningNote => $composableBuilder(
    column: $table.spawningNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minLengthCm => $composableBuilder(
    column: $table.minLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgWeightMinKg => $composableBuilder(
    column: $table.avgWeightMinKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgWeightMaxKg => $composableBuilder(
    column: $table.avgWeightMaxKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minLifespanYears => $composableBuilder(
    column: $table.minLifespanYears,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxLifespanYears => $composableBuilder(
    column: $table.maxLifespanYears,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maturityAgeYears => $composableBuilder(
    column: $table.maturityAgeYears,
    builder: (column) => column,
  );

  GeneratedColumn<double> get recordWeightKg => $composableBuilder(
    column: $table.recordWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordLengthCm => $composableBuilder(
    column: $table.recordLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recordSource => $composableBuilder(
    column: $table.recordSource,
    builder: (column) => column,
  );

  GeneratedColumn<double> get trophyWeightKg => $composableBuilder(
    column: $table.trophyWeightKg,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get fishingMethods =>
      $composableBuilder(
        column: $table.fishingMethods,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<String>, String> get baits =>
      $composableBuilder(column: $table.baits, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get lures =>
      $composableBuilder(column: $table.lures, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>, String>
  get fishingTips => $composableBuilder(
    column: $table.fishingTips,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, List<String>>, String>
  get proTips =>
      $composableBuilder(column: $table.proTips, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<int>, String> get bestMonths =>
      $composableBuilder(
        column: $table.bestMonths,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<ActivityPeriod>, String>
  get bestTimeOfDay => $composableBuilder(
    column: $table.bestTimeOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fishingDepthMinM => $composableBuilder(
    column: $table.fishingDepthMinM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fishingDepthMaxM => $composableBuilder(
    column: $table.fishingDepthMaxM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get biteTempMinC => $composableBuilder(
    column: $table.biteTempMinC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get biteTempMaxC => $composableBuilder(
    column: $table.biteTempMaxC,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<FishingDifficulty?, String> get difficulty =>
      $composableBuilder(
        column: $table.difficulty,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<int>, String> get biteActivityByMonth =>
      $composableBuilder(
        column: $table.biteActivityByMonth,
        builder: (column) => column,
      );

  GeneratedColumn<String> get referenceImageUrl => $composableBuilder(
    column: $table.referenceImageUrl,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get galleryUrls =>
      $composableBuilder(
        column: $table.galleryUrls,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<String>, String>
  get habitatGalleryUrls => $composableBuilder(
    column: $table.habitatGalleryUrls,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<ConfusableSpeciesModel>, String>
  get confusableWith => $composableBuilder(
    column: $table.confusableWith,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightCoeffA => $composableBuilder(
    column: $table.weightCoeffA,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightExpB => $composableBuilder(
    column: $table.weightExpB,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LengthMeasureType, String> get lengthType =>
      $composableBuilder(
        column: $table.lengthType,
        builder: (column) => column,
      );

  Expression<T> scanResultsTableRefs<T extends Object>(
    Expression<T> Function($$ScanResultsTableTableAnnotationComposer a) f,
  ) {
    final $$ScanResultsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scanResultsTable,
      getReferencedColumn: (t) => t.selectedFishId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanResultsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.scanResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scanPredictionsTableRefs<T extends Object>(
    Expression<T> Function($$ScanPredictionsTableTableAnnotationComposer a) f,
  ) {
    final $$ScanPredictionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scanPredictionsTable,
          getReferencedColumn: (t) => t.fishId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScanPredictionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.scanPredictionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$FishesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FishesTableTable,
          FishesTableData,
          $$FishesTableTableFilterComposer,
          $$FishesTableTableOrderingComposer,
          $$FishesTableTableAnnotationComposer,
          $$FishesTableTableCreateCompanionBuilder,
          $$FishesTableTableUpdateCompanionBuilder,
          (FishesTableData, $$FishesTableTableReferences),
          FishesTableData,
          PrefetchHooks Function({
            bool scanResultsTableRefs,
            bool scanPredictionsTableRefs,
          })
        > {
  $$FishesTableTableTableManager(_$AppDatabase db, $FishesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FishesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FishesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> scientificName = const Value.absent(),
                Value<String?> taxonomyOrder = const Value.absent(),
                Value<String?> family = const Value.absent(),
                Value<String?> familyLatin = const Value.absent(),
                Value<String?> genus = const Value.absent(),
                Value<WaterSalinity> waterSalinity = const Value.absent(),
                Value<DietType> dietType = const Value.absent(),
                Value<int> popularity = const Value.absent(),
                Value<Map<String, String>> labels = const Value.absent(),
                Value<Map<String, List<String>>> aliases = const Value.absent(),
                Value<Map<String, String>> shortDescription =
                    const Value.absent(),
                Value<Map<String, String>> fullDescription =
                    const Value.absent(),
                Value<Map<String, List<String>>> identificationFeatures =
                    const Value.absent(),
                Value<Map<String, String>> safetyNote = const Value.absent(),
                Value<IucnStatus> iucnStatus = const Value.absent(),
                Value<bool> isProtected = const Value.absent(),
                Value<ProtectionLevel> protectionLevel = const Value.absent(),
                Value<Map<String, String>> protectionNote =
                    const Value.absent(),
                Value<int?> minCatchLengthCm = const Value.absent(),
                Value<double?> dailyBagLimitKg = const Value.absent(),
                Value<int?> dailyBagLimitCount = const Value.absent(),
                Value<List<int>> spawningBanMonths = const Value.absent(),
                Value<Map<String, String>> spawningBanNote =
                    const Value.absent(),
                Value<double?> releaseAboveKg = const Value.absent(),
                Value<String?> regulationsUrl = const Value.absent(),
                Value<List<WaterType>> waterTypes = const Value.absent(),
                Value<double?> minDepthM = const Value.absent(),
                Value<double?> maxDepthM = const Value.absent(),
                Value<List<String>> bottomTypes = const Value.absent(),
                Value<Map<String, String>> environmentDescription =
                    const Value.absent(),
                Value<FlowPreference?> flowPreference = const Value.absent(),
                Value<double?> habitatTempMinC = const Value.absent(),
                Value<double?> habitatTempMaxC = const Value.absent(),
                Value<OxygenDemand?> oxygenDemand = const Value.absent(),
                Value<List<RegionPresenceModel>> regions = const Value.absent(),
                Value<List<int>> rfRegionCodes = const Value.absent(),
                Value<Map<String, String>> rangeDescription =
                    const Value.absent(),
                Value<bool> rangeVerified = const Value.absent(),
                Value<bool> isIntroduced = const Value.absent(),
                Value<bool> isInvasive = const Value.absent(),
                Value<String?> rangeMapImageUrl = const Value.absent(),
                Value<FeedingBehavior?> feedingBehavior = const Value.absent(),
                Value<List<ActivityPeriod>> activityPeriods =
                    const Value.absent(),
                Value<SocialBehavior?> socialBehavior = const Value.absent(),
                Value<WinterBehavior?> winterBehavior = const Value.absent(),
                Value<MigrationType?> migrationType = const Value.absent(),
                Value<List<String>> preyItems = const Value.absent(),
                Value<Map<String, String>> habitsNote = const Value.absent(),
                Value<List<int>> spawningMonths = const Value.absent(),
                Value<String?> spawningTempLabel = const Value.absent(),
                Value<double?> spawningTempMinC = const Value.absent(),
                Value<double?> spawningTempMaxC = const Value.absent(),
                Value<List<String>> spawningSubstrate = const Value.absent(),
                Value<Map<String, String>> spawningNote = const Value.absent(),
                Value<int?> minLengthCm = const Value.absent(),
                Value<int?> maxLengthCm = const Value.absent(),
                Value<double?> avgWeightMinKg = const Value.absent(),
                Value<double?> avgWeightMaxKg = const Value.absent(),
                Value<int?> minLifespanYears = const Value.absent(),
                Value<int?> maxLifespanYears = const Value.absent(),
                Value<int?> maturityAgeYears = const Value.absent(),
                Value<double?> recordWeightKg = const Value.absent(),
                Value<int?> recordLengthCm = const Value.absent(),
                Value<String?> recordSource = const Value.absent(),
                Value<double?> trophyWeightKg = const Value.absent(),
                Value<List<String>> fishingMethods = const Value.absent(),
                Value<List<String>> baits = const Value.absent(),
                Value<List<String>> lures = const Value.absent(),
                Value<Map<String, String>> fishingTips = const Value.absent(),
                Value<Map<String, List<String>>> proTips = const Value.absent(),
                Value<List<int>> bestMonths = const Value.absent(),
                Value<List<ActivityPeriod>> bestTimeOfDay =
                    const Value.absent(),
                Value<double?> fishingDepthMinM = const Value.absent(),
                Value<double?> fishingDepthMaxM = const Value.absent(),
                Value<double?> biteTempMinC = const Value.absent(),
                Value<double?> biteTempMaxC = const Value.absent(),
                Value<FishingDifficulty?> difficulty = const Value.absent(),
                Value<List<int>> biteActivityByMonth = const Value.absent(),
                Value<String?> referenceImageUrl = const Value.absent(),
                Value<List<String>> galleryUrls = const Value.absent(),
                Value<List<String>> habitatGalleryUrls = const Value.absent(),
                Value<List<ConfusableSpeciesModel>> confusableWith =
                    const Value.absent(),
                Value<double?> weightCoeffA = const Value.absent(),
                Value<double?> weightExpB = const Value.absent(),
                Value<LengthMeasureType> lengthType = const Value.absent(),
              }) => FishesTableCompanion(
                id: id,
                code: code,
                scientificName: scientificName,
                taxonomyOrder: taxonomyOrder,
                family: family,
                familyLatin: familyLatin,
                genus: genus,
                waterSalinity: waterSalinity,
                dietType: dietType,
                popularity: popularity,
                labels: labels,
                aliases: aliases,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
                identificationFeatures: identificationFeatures,
                safetyNote: safetyNote,
                iucnStatus: iucnStatus,
                isProtected: isProtected,
                protectionLevel: protectionLevel,
                protectionNote: protectionNote,
                minCatchLengthCm: minCatchLengthCm,
                dailyBagLimitKg: dailyBagLimitKg,
                dailyBagLimitCount: dailyBagLimitCount,
                spawningBanMonths: spawningBanMonths,
                spawningBanNote: spawningBanNote,
                releaseAboveKg: releaseAboveKg,
                regulationsUrl: regulationsUrl,
                waterTypes: waterTypes,
                minDepthM: minDepthM,
                maxDepthM: maxDepthM,
                bottomTypes: bottomTypes,
                environmentDescription: environmentDescription,
                flowPreference: flowPreference,
                habitatTempMinC: habitatTempMinC,
                habitatTempMaxC: habitatTempMaxC,
                oxygenDemand: oxygenDemand,
                regions: regions,
                rfRegionCodes: rfRegionCodes,
                rangeDescription: rangeDescription,
                rangeVerified: rangeVerified,
                isIntroduced: isIntroduced,
                isInvasive: isInvasive,
                rangeMapImageUrl: rangeMapImageUrl,
                feedingBehavior: feedingBehavior,
                activityPeriods: activityPeriods,
                socialBehavior: socialBehavior,
                winterBehavior: winterBehavior,
                migrationType: migrationType,
                preyItems: preyItems,
                habitsNote: habitsNote,
                spawningMonths: spawningMonths,
                spawningTempLabel: spawningTempLabel,
                spawningTempMinC: spawningTempMinC,
                spawningTempMaxC: spawningTempMaxC,
                spawningSubstrate: spawningSubstrate,
                spawningNote: spawningNote,
                minLengthCm: minLengthCm,
                maxLengthCm: maxLengthCm,
                avgWeightMinKg: avgWeightMinKg,
                avgWeightMaxKg: avgWeightMaxKg,
                minLifespanYears: minLifespanYears,
                maxLifespanYears: maxLifespanYears,
                maturityAgeYears: maturityAgeYears,
                recordWeightKg: recordWeightKg,
                recordLengthCm: recordLengthCm,
                recordSource: recordSource,
                trophyWeightKg: trophyWeightKg,
                fishingMethods: fishingMethods,
                baits: baits,
                lures: lures,
                fishingTips: fishingTips,
                proTips: proTips,
                bestMonths: bestMonths,
                bestTimeOfDay: bestTimeOfDay,
                fishingDepthMinM: fishingDepthMinM,
                fishingDepthMaxM: fishingDepthMaxM,
                biteTempMinC: biteTempMinC,
                biteTempMaxC: biteTempMaxC,
                difficulty: difficulty,
                biteActivityByMonth: biteActivityByMonth,
                referenceImageUrl: referenceImageUrl,
                galleryUrls: galleryUrls,
                habitatGalleryUrls: habitatGalleryUrls,
                confusableWith: confusableWith,
                weightCoeffA: weightCoeffA,
                weightExpB: weightExpB,
                lengthType: lengthType,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String scientificName,
                Value<String?> taxonomyOrder = const Value.absent(),
                Value<String?> family = const Value.absent(),
                Value<String?> familyLatin = const Value.absent(),
                Value<String?> genus = const Value.absent(),
                Value<WaterSalinity> waterSalinity = const Value.absent(),
                Value<DietType> dietType = const Value.absent(),
                Value<int> popularity = const Value.absent(),
                required Map<String, String> labels,
                Value<Map<String, List<String>>> aliases = const Value.absent(),
                Value<Map<String, String>> shortDescription =
                    const Value.absent(),
                Value<Map<String, String>> fullDescription =
                    const Value.absent(),
                Value<Map<String, List<String>>> identificationFeatures =
                    const Value.absent(),
                Value<Map<String, String>> safetyNote = const Value.absent(),
                Value<IucnStatus> iucnStatus = const Value.absent(),
                Value<bool> isProtected = const Value.absent(),
                Value<ProtectionLevel> protectionLevel = const Value.absent(),
                Value<Map<String, String>> protectionNote =
                    const Value.absent(),
                Value<int?> minCatchLengthCm = const Value.absent(),
                Value<double?> dailyBagLimitKg = const Value.absent(),
                Value<int?> dailyBagLimitCount = const Value.absent(),
                Value<List<int>> spawningBanMonths = const Value.absent(),
                Value<Map<String, String>> spawningBanNote =
                    const Value.absent(),
                Value<double?> releaseAboveKg = const Value.absent(),
                Value<String?> regulationsUrl = const Value.absent(),
                Value<List<WaterType>> waterTypes = const Value.absent(),
                Value<double?> minDepthM = const Value.absent(),
                Value<double?> maxDepthM = const Value.absent(),
                Value<List<String>> bottomTypes = const Value.absent(),
                Value<Map<String, String>> environmentDescription =
                    const Value.absent(),
                Value<FlowPreference?> flowPreference = const Value.absent(),
                Value<double?> habitatTempMinC = const Value.absent(),
                Value<double?> habitatTempMaxC = const Value.absent(),
                Value<OxygenDemand?> oxygenDemand = const Value.absent(),
                Value<List<RegionPresenceModel>> regions = const Value.absent(),
                Value<List<int>> rfRegionCodes = const Value.absent(),
                Value<Map<String, String>> rangeDescription =
                    const Value.absent(),
                Value<bool> rangeVerified = const Value.absent(),
                Value<bool> isIntroduced = const Value.absent(),
                Value<bool> isInvasive = const Value.absent(),
                Value<String?> rangeMapImageUrl = const Value.absent(),
                Value<FeedingBehavior?> feedingBehavior = const Value.absent(),
                Value<List<ActivityPeriod>> activityPeriods =
                    const Value.absent(),
                Value<SocialBehavior?> socialBehavior = const Value.absent(),
                Value<WinterBehavior?> winterBehavior = const Value.absent(),
                Value<MigrationType?> migrationType = const Value.absent(),
                Value<List<String>> preyItems = const Value.absent(),
                Value<Map<String, String>> habitsNote = const Value.absent(),
                Value<List<int>> spawningMonths = const Value.absent(),
                Value<String?> spawningTempLabel = const Value.absent(),
                Value<double?> spawningTempMinC = const Value.absent(),
                Value<double?> spawningTempMaxC = const Value.absent(),
                Value<List<String>> spawningSubstrate = const Value.absent(),
                Value<Map<String, String>> spawningNote = const Value.absent(),
                Value<int?> minLengthCm = const Value.absent(),
                Value<int?> maxLengthCm = const Value.absent(),
                Value<double?> avgWeightMinKg = const Value.absent(),
                Value<double?> avgWeightMaxKg = const Value.absent(),
                Value<int?> minLifespanYears = const Value.absent(),
                Value<int?> maxLifespanYears = const Value.absent(),
                Value<int?> maturityAgeYears = const Value.absent(),
                Value<double?> recordWeightKg = const Value.absent(),
                Value<int?> recordLengthCm = const Value.absent(),
                Value<String?> recordSource = const Value.absent(),
                Value<double?> trophyWeightKg = const Value.absent(),
                Value<List<String>> fishingMethods = const Value.absent(),
                Value<List<String>> baits = const Value.absent(),
                Value<List<String>> lures = const Value.absent(),
                Value<Map<String, String>> fishingTips = const Value.absent(),
                Value<Map<String, List<String>>> proTips = const Value.absent(),
                Value<List<int>> bestMonths = const Value.absent(),
                Value<List<ActivityPeriod>> bestTimeOfDay =
                    const Value.absent(),
                Value<double?> fishingDepthMinM = const Value.absent(),
                Value<double?> fishingDepthMaxM = const Value.absent(),
                Value<double?> biteTempMinC = const Value.absent(),
                Value<double?> biteTempMaxC = const Value.absent(),
                Value<FishingDifficulty?> difficulty = const Value.absent(),
                Value<List<int>> biteActivityByMonth = const Value.absent(),
                Value<String?> referenceImageUrl = const Value.absent(),
                Value<List<String>> galleryUrls = const Value.absent(),
                Value<List<String>> habitatGalleryUrls = const Value.absent(),
                Value<List<ConfusableSpeciesModel>> confusableWith =
                    const Value.absent(),
                Value<double?> weightCoeffA = const Value.absent(),
                Value<double?> weightExpB = const Value.absent(),
                Value<LengthMeasureType> lengthType = const Value.absent(),
              }) => FishesTableCompanion.insert(
                id: id,
                code: code,
                scientificName: scientificName,
                taxonomyOrder: taxonomyOrder,
                family: family,
                familyLatin: familyLatin,
                genus: genus,
                waterSalinity: waterSalinity,
                dietType: dietType,
                popularity: popularity,
                labels: labels,
                aliases: aliases,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
                identificationFeatures: identificationFeatures,
                safetyNote: safetyNote,
                iucnStatus: iucnStatus,
                isProtected: isProtected,
                protectionLevel: protectionLevel,
                protectionNote: protectionNote,
                minCatchLengthCm: minCatchLengthCm,
                dailyBagLimitKg: dailyBagLimitKg,
                dailyBagLimitCount: dailyBagLimitCount,
                spawningBanMonths: spawningBanMonths,
                spawningBanNote: spawningBanNote,
                releaseAboveKg: releaseAboveKg,
                regulationsUrl: regulationsUrl,
                waterTypes: waterTypes,
                minDepthM: minDepthM,
                maxDepthM: maxDepthM,
                bottomTypes: bottomTypes,
                environmentDescription: environmentDescription,
                flowPreference: flowPreference,
                habitatTempMinC: habitatTempMinC,
                habitatTempMaxC: habitatTempMaxC,
                oxygenDemand: oxygenDemand,
                regions: regions,
                rfRegionCodes: rfRegionCodes,
                rangeDescription: rangeDescription,
                rangeVerified: rangeVerified,
                isIntroduced: isIntroduced,
                isInvasive: isInvasive,
                rangeMapImageUrl: rangeMapImageUrl,
                feedingBehavior: feedingBehavior,
                activityPeriods: activityPeriods,
                socialBehavior: socialBehavior,
                winterBehavior: winterBehavior,
                migrationType: migrationType,
                preyItems: preyItems,
                habitsNote: habitsNote,
                spawningMonths: spawningMonths,
                spawningTempLabel: spawningTempLabel,
                spawningTempMinC: spawningTempMinC,
                spawningTempMaxC: spawningTempMaxC,
                spawningSubstrate: spawningSubstrate,
                spawningNote: spawningNote,
                minLengthCm: minLengthCm,
                maxLengthCm: maxLengthCm,
                avgWeightMinKg: avgWeightMinKg,
                avgWeightMaxKg: avgWeightMaxKg,
                minLifespanYears: minLifespanYears,
                maxLifespanYears: maxLifespanYears,
                maturityAgeYears: maturityAgeYears,
                recordWeightKg: recordWeightKg,
                recordLengthCm: recordLengthCm,
                recordSource: recordSource,
                trophyWeightKg: trophyWeightKg,
                fishingMethods: fishingMethods,
                baits: baits,
                lures: lures,
                fishingTips: fishingTips,
                proTips: proTips,
                bestMonths: bestMonths,
                bestTimeOfDay: bestTimeOfDay,
                fishingDepthMinM: fishingDepthMinM,
                fishingDepthMaxM: fishingDepthMaxM,
                biteTempMinC: biteTempMinC,
                biteTempMaxC: biteTempMaxC,
                difficulty: difficulty,
                biteActivityByMonth: biteActivityByMonth,
                referenceImageUrl: referenceImageUrl,
                galleryUrls: galleryUrls,
                habitatGalleryUrls: habitatGalleryUrls,
                confusableWith: confusableWith,
                weightCoeffA: weightCoeffA,
                weightExpB: weightExpB,
                lengthType: lengthType,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FishesTableTable, FishesTableData>(table),
                  $$FishesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                scanResultsTableRefs = false,
                scanPredictionsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (scanResultsTableRefs) db.scanResultsTable,
                    if (scanPredictionsTableRefs) db.scanPredictionsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (scanResultsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          FishesTableData,
                          $FishesTableTable,
                          ScanResultsTableData,
                          $ScanResultsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$FishesTableTableReferences
                              ._scanResultsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FishesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).scanResultsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'selected_fish_id',
                          typedResults: items,
                        ),
                      if (scanPredictionsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          FishesTableData,
                          $FishesTableTable,
                          ScanPredictionsTableData,
                          $ScanPredictionsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$FishesTableTableReferences
                              ._scanPredictionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FishesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).scanPredictionsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'fish_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FishesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FishesTableTable,
      FishesTableData,
      $$FishesTableTableFilterComposer,
      $$FishesTableTableOrderingComposer,
      $$FishesTableTableAnnotationComposer,
      $$FishesTableTableCreateCompanionBuilder,
      $$FishesTableTableUpdateCompanionBuilder,
      (FishesTableData, $$FishesTableTableReferences),
      FishesTableData,
      PrefetchHooks Function({
        bool scanResultsTableRefs,
        bool scanPredictionsTableRefs,
      })
    >;
typedef $$FishDictionariesTableTableCreateCompanionBuilder =
    FishDictionariesTableCompanion Function({
      required String category,
      required String code,
      required Map<String, String> labels,
      Value<String?> icon,
      Value<int> rowid,
    });
typedef $$FishDictionariesTableTableUpdateCompanionBuilder =
    FishDictionariesTableCompanion Function({
      Value<String> category,
      Value<String> code,
      Value<Map<String, String>> labels,
      Value<String?> icon,
      Value<int> rowid,
    });

class $$FishDictionariesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FishDictionariesTableTable> {
  $$FishDictionariesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FishDictionariesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FishDictionariesTableTable> {
  $$FishDictionariesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FishDictionariesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FishDictionariesTableTable> {
  $$FishDictionariesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>, String> get labels =>
      $composableBuilder(column: $table.labels, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);
}

class $$FishDictionariesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FishDictionariesTableTable,
          FishDictionariesTableData,
          $$FishDictionariesTableTableFilterComposer,
          $$FishDictionariesTableTableOrderingComposer,
          $$FishDictionariesTableTableAnnotationComposer,
          $$FishDictionariesTableTableCreateCompanionBuilder,
          $$FishDictionariesTableTableUpdateCompanionBuilder,
          (
            FishDictionariesTableData,
            BaseReferences<
              _$AppDatabase,
              $FishDictionariesTableTable,
              FishDictionariesTableData
            >,
          ),
          FishDictionariesTableData,
          PrefetchHooks Function()
        > {
  $$FishDictionariesTableTableTableManager(
    _$AppDatabase db,
    $FishDictionariesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishDictionariesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FishDictionariesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FishDictionariesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> category = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<Map<String, String>> labels = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishDictionariesTableCompanion(
                category: category,
                code: code,
                labels: labels,
                icon: icon,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String category,
                required String code,
                required Map<String, String> labels,
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishDictionariesTableCompanion.insert(
                category: category,
                code: code,
                labels: labels,
                icon: icon,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FishDictionariesTableTable,
                    FishDictionariesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FishDictionariesTableTable,
                    FishDictionariesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FishDictionariesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FishDictionariesTableTable,
      FishDictionariesTableData,
      $$FishDictionariesTableTableFilterComposer,
      $$FishDictionariesTableTableOrderingComposer,
      $$FishDictionariesTableTableAnnotationComposer,
      $$FishDictionariesTableTableCreateCompanionBuilder,
      $$FishDictionariesTableTableUpdateCompanionBuilder,
      (
        FishDictionariesTableData,
        BaseReferences<
          _$AppDatabase,
          $FishDictionariesTableTable,
          FishDictionariesTableData
        >,
      ),
      FishDictionariesTableData,
      PrefetchHooks Function()
    >;
typedef $$ScanResultsTableTableCreateCompanionBuilder =
    ScanResultsTableCompanion Function({
      Value<int> id,
      Value<String?> imagePath,
      required bool isFishDetected,
      Value<int?> selectedFishId,
      Value<String?> customUserLabel,
      Value<DateTime> createdAt,
    });
typedef $$ScanResultsTableTableUpdateCompanionBuilder =
    ScanResultsTableCompanion Function({
      Value<int> id,
      Value<String?> imagePath,
      Value<bool> isFishDetected,
      Value<int?> selectedFishId,
      Value<String?> customUserLabel,
      Value<DateTime> createdAt,
    });

final class $$ScanResultsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ScanResultsTableTable,
          ScanResultsTableData
        > {
  $$ScanResultsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FishesTableTable _selectedFishIdTable(_$AppDatabase db) => db
      .fishesTable
      .createAlias('scan_results__selected_fish_id__fish_species__id');

  $$FishesTableTableProcessedTableManager? get selectedFishId {
    final $_column = $_itemColumn<int>('selected_fish_id');
    if ($_column == null) return null;
    final manager = $$FishesTableTableTableManager(
      $_db,
      $_db.fishesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_selectedFishIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ScanPredictionsTableTable,
    List<ScanPredictionsTableData>
  >
  _scanPredictionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scanPredictionsTable,
        aliasName: 'scan_results__id__scan_predictions__scan_result_id',
      );

  $$ScanPredictionsTableTableProcessedTableManager
  get scanPredictionsTableRefs {
    final manager = $$ScanPredictionsTableTableTableManager(
      $_db,
      $_db.scanPredictionsTable,
    ).filter((f) => f.scanResultId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scanPredictionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ScanResultsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ScanResultsTableTable> {
  $$ScanResultsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFishDetected => $composableBuilder(
    column: $table.isFishDetected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customUserLabel => $composableBuilder(
    column: $table.customUserLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FishesTableTableFilterComposer get selectedFishId {
    final $$FishesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.selectedFishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableFilterComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> scanPredictionsTableRefs(
    Expression<bool> Function($$ScanPredictionsTableTableFilterComposer f) f,
  ) {
    final $$ScanPredictionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scanPredictionsTable,
      getReferencedColumn: (t) => t.scanResultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanPredictionsTableTableFilterComposer(
            $db: $db,
            $table: $db.scanPredictionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ScanResultsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ScanResultsTableTable> {
  $$ScanResultsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFishDetected => $composableBuilder(
    column: $table.isFishDetected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customUserLabel => $composableBuilder(
    column: $table.customUserLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FishesTableTableOrderingComposer get selectedFishId {
    final $$FishesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.selectedFishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableOrderingComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScanResultsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScanResultsTableTable> {
  $$ScanResultsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<bool> get isFishDetected => $composableBuilder(
    column: $table.isFishDetected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customUserLabel => $composableBuilder(
    column: $table.customUserLabel,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FishesTableTableAnnotationComposer get selectedFishId {
    final $$FishesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.selectedFishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> scanPredictionsTableRefs<T extends Object>(
    Expression<T> Function($$ScanPredictionsTableTableAnnotationComposer a) f,
  ) {
    final $$ScanPredictionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scanPredictionsTable,
          getReferencedColumn: (t) => t.scanResultId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScanPredictionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.scanPredictionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ScanResultsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScanResultsTableTable,
          ScanResultsTableData,
          $$ScanResultsTableTableFilterComposer,
          $$ScanResultsTableTableOrderingComposer,
          $$ScanResultsTableTableAnnotationComposer,
          $$ScanResultsTableTableCreateCompanionBuilder,
          $$ScanResultsTableTableUpdateCompanionBuilder,
          (ScanResultsTableData, $$ScanResultsTableTableReferences),
          ScanResultsTableData,
          PrefetchHooks Function({
            bool selectedFishId,
            bool scanPredictionsTableRefs,
          })
        > {
  $$ScanResultsTableTableTableManager(
    _$AppDatabase db,
    $ScanResultsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScanResultsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScanResultsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScanResultsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<bool> isFishDetected = const Value.absent(),
                Value<int?> selectedFishId = const Value.absent(),
                Value<String?> customUserLabel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ScanResultsTableCompanion(
                id: id,
                imagePath: imagePath,
                isFishDetected: isFishDetected,
                selectedFishId: selectedFishId,
                customUserLabel: customUserLabel,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                required bool isFishDetected,
                Value<int?> selectedFishId = const Value.absent(),
                Value<String?> customUserLabel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ScanResultsTableCompanion.insert(
                id: id,
                imagePath: imagePath,
                isFishDetected: isFishDetected,
                selectedFishId: selectedFishId,
                customUserLabel: customUserLabel,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScanResultsTableTable, ScanResultsTableData>(
                    table,
                  ),
                  $$ScanResultsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({selectedFishId = false, scanPredictionsTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (scanPredictionsTableRefs) db.scanPredictionsTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (selectedFishId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.selectedFishId,
                                    referencedTable:
                                        $$ScanResultsTableTableReferences
                                            ._selectedFishIdTable(db),
                                    referencedColumn:
                                        $$ScanResultsTableTableReferences
                                            ._selectedFishIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (scanPredictionsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          ScanResultsTableData,
                          $ScanResultsTableTable,
                          ScanPredictionsTableData,
                          $ScanPredictionsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$ScanResultsTableTableReferences
                              ._scanPredictionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ScanResultsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).scanPredictionsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'scan_result_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ScanResultsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScanResultsTableTable,
      ScanResultsTableData,
      $$ScanResultsTableTableFilterComposer,
      $$ScanResultsTableTableOrderingComposer,
      $$ScanResultsTableTableAnnotationComposer,
      $$ScanResultsTableTableCreateCompanionBuilder,
      $$ScanResultsTableTableUpdateCompanionBuilder,
      (ScanResultsTableData, $$ScanResultsTableTableReferences),
      ScanResultsTableData,
      PrefetchHooks Function({
        bool selectedFishId,
        bool scanPredictionsTableRefs,
      })
    >;
typedef $$ScanPredictionsTableTableCreateCompanionBuilder =
    ScanPredictionsTableCompanion Function({
      Value<int> id,
      required int scanResultId,
      Value<int?> fishId,
      required double confidence,
      required bool isBestMatch,
      required String code,
      required String scientificName,
      required Map<String, String> labels,
    });
typedef $$ScanPredictionsTableTableUpdateCompanionBuilder =
    ScanPredictionsTableCompanion Function({
      Value<int> id,
      Value<int> scanResultId,
      Value<int?> fishId,
      Value<double> confidence,
      Value<bool> isBestMatch,
      Value<String> code,
      Value<String> scientificName,
      Value<Map<String, String>> labels,
    });

final class $$ScanPredictionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ScanPredictionsTableTable,
          ScanPredictionsTableData
        > {
  $$ScanPredictionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ScanResultsTableTable _scanResultIdTable(_$AppDatabase db) => db
      .scanResultsTable
      .createAlias('scan_predictions__scan_result_id__scan_results__id');

  $$ScanResultsTableTableProcessedTableManager get scanResultId {
    final $_column = $_itemColumn<int>('scan_result_id')!;

    final manager = $$ScanResultsTableTableTableManager(
      $_db,
      $_db.scanResultsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scanResultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FishesTableTable _fishIdTable(_$AppDatabase db) =>
      db.fishesTable.createAlias('scan_predictions__fish_id__fish_species__id');

  $$FishesTableTableProcessedTableManager? get fishId {
    final $_column = $_itemColumn<int>('fish_id');
    if ($_column == null) return null;
    final manager = $$FishesTableTableTableManager(
      $_db,
      $_db.fishesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fishIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScanPredictionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ScanPredictionsTableTable> {
  $$ScanPredictionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBestMatch => $composableBuilder(
    column: $table.isBestMatch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, String>,
    Map<String, String>,
    String
  >
  get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ScanResultsTableTableFilterComposer get scanResultId {
    final $$ScanResultsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scanResultId,
      referencedTable: $db.scanResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanResultsTableTableFilterComposer(
            $db: $db,
            $table: $db.scanResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FishesTableTableFilterComposer get fishId {
    final $$FishesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableFilterComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScanPredictionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ScanPredictionsTableTable> {
  $$ScanPredictionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBestMatch => $composableBuilder(
    column: $table.isBestMatch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get labels => $composableBuilder(
    column: $table.labels,
    builder: (column) => ColumnOrderings(column),
  );

  $$ScanResultsTableTableOrderingComposer get scanResultId {
    final $$ScanResultsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scanResultId,
      referencedTable: $db.scanResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanResultsTableTableOrderingComposer(
            $db: $db,
            $table: $db.scanResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FishesTableTableOrderingComposer get fishId {
    final $$FishesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableOrderingComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScanPredictionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScanPredictionsTableTable> {
  $$ScanPredictionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBestMatch => $composableBuilder(
    column: $table.isBestMatch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>, String> get labels =>
      $composableBuilder(column: $table.labels, builder: (column) => column);

  $$ScanResultsTableTableAnnotationComposer get scanResultId {
    final $$ScanResultsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scanResultId,
      referencedTable: $db.scanResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScanResultsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.scanResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FishesTableTableAnnotationComposer get fishId {
    final $$FishesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fishId,
      referencedTable: $db.fishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FishesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.fishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScanPredictionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScanPredictionsTableTable,
          ScanPredictionsTableData,
          $$ScanPredictionsTableTableFilterComposer,
          $$ScanPredictionsTableTableOrderingComposer,
          $$ScanPredictionsTableTableAnnotationComposer,
          $$ScanPredictionsTableTableCreateCompanionBuilder,
          $$ScanPredictionsTableTableUpdateCompanionBuilder,
          (ScanPredictionsTableData, $$ScanPredictionsTableTableReferences),
          ScanPredictionsTableData,
          PrefetchHooks Function({bool scanResultId, bool fishId})
        > {
  $$ScanPredictionsTableTableTableManager(
    _$AppDatabase db,
    $ScanPredictionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScanPredictionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScanPredictionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ScanPredictionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> scanResultId = const Value.absent(),
                Value<int?> fishId = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<bool> isBestMatch = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> scientificName = const Value.absent(),
                Value<Map<String, String>> labels = const Value.absent(),
              }) => ScanPredictionsTableCompanion(
                id: id,
                scanResultId: scanResultId,
                fishId: fishId,
                confidence: confidence,
                isBestMatch: isBestMatch,
                code: code,
                scientificName: scientificName,
                labels: labels,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int scanResultId,
                Value<int?> fishId = const Value.absent(),
                required double confidence,
                required bool isBestMatch,
                required String code,
                required String scientificName,
                required Map<String, String> labels,
              }) => ScanPredictionsTableCompanion.insert(
                id: id,
                scanResultId: scanResultId,
                fishId: fishId,
                confidence: confidence,
                isBestMatch: isBestMatch,
                code: code,
                scientificName: scientificName,
                labels: labels,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ScanPredictionsTableTable,
                    ScanPredictionsTableData
                  >(table),
                  $$ScanPredictionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scanResultId = false, fishId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (scanResultId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scanResultId,
                                referencedTable:
                                    $$ScanPredictionsTableTableReferences
                                        ._scanResultIdTable(db),
                                referencedColumn:
                                    $$ScanPredictionsTableTableReferences
                                        ._scanResultIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (fishId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.fishId,
                                referencedTable:
                                    $$ScanPredictionsTableTableReferences
                                        ._fishIdTable(db),
                                referencedColumn:
                                    $$ScanPredictionsTableTableReferences
                                        ._fishIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ScanPredictionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScanPredictionsTableTable,
      ScanPredictionsTableData,
      $$ScanPredictionsTableTableFilterComposer,
      $$ScanPredictionsTableTableOrderingComposer,
      $$ScanPredictionsTableTableAnnotationComposer,
      $$ScanPredictionsTableTableCreateCompanionBuilder,
      $$ScanPredictionsTableTableUpdateCompanionBuilder,
      (ScanPredictionsTableData, $$ScanPredictionsTableTableReferences),
      ScanPredictionsTableData,
      PrefetchHooks Function({bool scanResultId, bool fishId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FishesTableTableTableManager get fishesTable =>
      $$FishesTableTableTableManager(_db, _db.fishesTable);
  $$FishDictionariesTableTableTableManager get fishDictionariesTable =>
      $$FishDictionariesTableTableTableManager(_db, _db.fishDictionariesTable);
  $$ScanResultsTableTableTableManager get scanResultsTable =>
      $$ScanResultsTableTableTableManager(_db, _db.scanResultsTable);
  $$ScanPredictionsTableTableTableManager get scanPredictionsTable =>
      $$ScanPredictionsTableTableTableManager(_db, _db.scanPredictionsTable);
}
