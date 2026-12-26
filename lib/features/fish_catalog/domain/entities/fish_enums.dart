import 'coded_enum.dart';

enum WaterSalinity implements CodedEnum {
  freshwater('freshwater'),
  marine('marine'),
  brackish('brackish'),
  anadromous('anadromous');

  const WaterSalinity(this.code);
  @override
  final String code;
}

enum DietType implements CodedEnum {
  peaceful('peaceful'),
  predator('predator'),
  omnivore('omnivore');

  const DietType(this.code);
  @override
  final String code;
}

enum WaterType implements CodedEnum {
  rivers('rivers'),
  lakes('lakes'),
  reservoirs('reservoirs'),
  ponds('ponds'),
  seas('seas');

  const WaterType(this.code);
  @override
  final String code;
}

enum ProtectionLevel implements CodedEnum {
  none('none'),
  regional('regional'),
  federal('federal');

  const ProtectionLevel(this.code);
  @override
  final String code;

  bool get isRedBook => this != ProtectionLevel.none;
  bool get forbidsFishing => this == ProtectionLevel.federal;
}

/// Статус МСОП — бейдж «Least Concern» на макете.
enum IucnStatus implements CodedEnum {
  leastConcern('LC'),
  nearThreatened('NT'),
  vulnerable('VU'),
  endangered('EN'),
  criticallyEndangered('CR'),
  dataDeficient('DD'),
  notEvaluated('NE');

  const IucnStatus(this.code);
  @override
  final String code;

  /// Для окраски бейджа: красная зона начинается с VU.
  bool get isThreatened =>
      index >= IucnStatus.vulnerable.index &&
      index <= IucnStatus.criticallyEndangered.index;
}

enum FeedingBehavior implements CodedEnum {
  ambushPredator('ambush_predator'),
  pursuitPredator('pursuit_predator'),
  bottomFeeder('bottom_feeder'),
  pelagicPlanktivore('pelagic_planktivore'),
  filterFeeder('filter_feeder'),
  grazer('grazer'),
  surfaceFeeder('surface_feeder'),
  scavenger('scavenger');

  const FeedingBehavior(this.code);
  @override
  final String code;
}

enum ActivityPeriod implements CodedEnum {
  dawn('dawn'),
  day('day'),
  dusk('dusk'),
  night('night');

  const ActivityPeriod(this.code);
  @override
  final String code;
}

enum SocialBehavior implements CodedEnum {
  solitary('solitary'),
  pairs('pairs'),
  smallGroups('small_groups'),
  schooling('schooling'),
  largeSchools('large_schools');

  const SocialBehavior(this.code);
  @override
  final String code;
}

enum WinterBehavior implements CodedEnum {
  active('active'),
  semiActive('semi_active'),
  dormant('dormant');

  const WinterBehavior(this.code);
  @override
  final String code;
}

enum MigrationType implements CodedEnum {
  resident('resident'),
  potamodromous('potamodromous'),
  semiAnadromous('semi_anadromous'),
  anadromous('anadromous'),
  catadromous('catadromous');

  const MigrationType(this.code);
  @override
  final String code;
}

enum FlowPreference implements CodedEnum {
  still('still'),
  slow('slow'),
  moderate('moderate'),
  fast('fast'),
  any('any');

  const FlowPreference(this.code);
  @override
  final String code;
}

enum OxygenDemand implements CodedEnum {
  low('low'),
  medium('medium'),
  high('high');

  const OxygenDemand(this.code);
  @override
  final String code;
}

/// Бейдж в списке регионов («Common», «Abundant», «Local»).
enum Abundance implements CodedEnum {
  abundant('abundant'),
  common('common'),
  local('local'),
  rare('rare');

  const Abundance(this.code);
  @override
  final String code;
}

enum FishingDifficulty implements CodedEnum {
  easy('easy'),
  medium('medium'),
  hard('hard'),
  expert('expert');

  const FishingDifficulty(this.code);
  @override
  final String code;
}

/// Как измерена длина в модели «длина → вес».
enum LengthMeasureType implements CodedEnum {
  total('TL'),
  standard('SL'),
  fork('FL');

  const LengthMeasureType(this.code);
  @override
  final String code;
}
