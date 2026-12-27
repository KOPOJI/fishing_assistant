import '../../domain/entities/fish_enums.dart';
import 'package:fishing_assistant/l10n/app_localizations.dart';

/// Перевод доменных кодов в подписи UI.
///
/// Раньше это был словарь русских строк в data-слое: он делал локализацию
/// невозможной и заставлял слой данных знать, как выглядит экран.
final class FishEnumLabels {
  const FishEnumLabels(this._l10n);

  final AppLocalizations _l10n;

  String salinity(WaterSalinity value) => switch (value) {
    WaterSalinity.freshwater => _l10n.waterSalinityFreshwater,
    WaterSalinity.marine => _l10n.waterSalinityMarine,
    WaterSalinity.brackish => _l10n.waterSalinityBrackish,
    WaterSalinity.anadromous => _l10n.waterSalinityAnadromous,
  };

  String diet(DietType value) => switch (value) {
    DietType.peaceful => _l10n.dietTypePeaceful,
    DietType.predator => _l10n.dietTypePredator,
    DietType.omnivore => _l10n.dietTypeOmnivore,
  };

  String waterType(WaterType value) => switch (value) {
    WaterType.rivers => _l10n.waterTypesRivers,
    WaterType.lakes => _l10n.waterTypesLakes,
    WaterType.reservoirs => _l10n.waterTypesReservoirs,
    WaterType.ponds => _l10n.waterTypesPonds,
    WaterType.seas => _l10n.waterTypesSeas,
  };

  String protection(ProtectionLevel value) => switch (value) {
    ProtectionLevel.none => _l10n.protectionLevelNone,
    ProtectionLevel.regional => _l10n.protectionLevelRegional,
    ProtectionLevel.federal => _l10n.protectionLevelFederal,
  };

  String iucn(IucnStatus value) => switch (value) {
    IucnStatus.leastConcern => _l10n.iucnStatusLeastConcern,
    IucnStatus.nearThreatened => _l10n.iucnStatusNearThreatened,
    IucnStatus.vulnerable => _l10n.iucnStatusVulnerable,
    IucnStatus.endangered => _l10n.iucnStatusEndangered,
    IucnStatus.criticallyEndangered => _l10n.iucnStatusCriticallyEndangered,
    IucnStatus.dataDeficient => _l10n.iucnStatusDataDeficient,
    IucnStatus.notEvaluated => _l10n.iucnStatusNotEvaluated,
  };

  String feeding(FeedingBehavior value) => switch (value) {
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

  String activity(ActivityPeriod value) => switch (value) {
    ActivityPeriod.dawn => _l10n.activityPeriodDawn,
    ActivityPeriod.day => _l10n.activityPeriodDay,
    ActivityPeriod.dusk => _l10n.activityPeriodDusk,
    ActivityPeriod.night => _l10n.activityPeriodNight,
  };

  /// «Dawn & dusk» в карточке Habits.
  String activities(List<ActivityPeriod> values) =>
      values.map(activity).join(' · ');

  String social(SocialBehavior value) => switch (value) {
    SocialBehavior.solitary => _l10n.socialBehaviorSolitary,
    SocialBehavior.pairs => _l10n.socialBehaviorPairs,
    SocialBehavior.smallGroups => _l10n.socialBehaviorSmallGroups,
    SocialBehavior.schooling => _l10n.socialBehaviorSchooling,
    SocialBehavior.largeSchools => _l10n.socialBehaviorLargeSchools,
  };

  String winter(WinterBehavior value) => switch (value) {
    WinterBehavior.active => _l10n.winterBehaviorActive,
    WinterBehavior.semiActive => _l10n.winterBehaviorSemiActive,
    WinterBehavior.dormant => _l10n.winterBehaviorDormant,
  };

  String migration(MigrationType value) => switch (value) {
    MigrationType.resident => _l10n.migrationTypeResident,
    MigrationType.potamodromous => _l10n.migrationTypePotamodromous,
    MigrationType.semiAnadromous => _l10n.migrationTypeSemiAnadromous,
    MigrationType.anadromous => _l10n.migrationTypeAnadromous,
    MigrationType.catadromous => _l10n.migrationTypeCatadromous,
  };

  String flow(FlowPreference value) => switch (value) {
    FlowPreference.still => _l10n.flowPreferenceStill,
    FlowPreference.slow => _l10n.flowPreferenceSlow,
    FlowPreference.moderate => _l10n.flowPreferenceModerate,
    FlowPreference.fast => _l10n.flowPreferenceFast,
    FlowPreference.any => _l10n.flowPreferenceAny,
  };

  String oxygen(OxygenDemand value) => switch (value) {
    OxygenDemand.low => _l10n.oxygenDemandLow,
    OxygenDemand.medium => _l10n.oxygenDemandMedium,
    OxygenDemand.high => _l10n.oxygenDemandHigh,
  };

  String abundance(Abundance value) => switch (value) {
    Abundance.abundant => _l10n.abundanceAbundant,
    Abundance.common => _l10n.abundanceCommon,
    Abundance.local => _l10n.abundanceLocal,
    Abundance.rare => _l10n.abundanceRare,
  };

  String difficulty(FishingDifficulty value) => switch (value) {
    FishingDifficulty.easy => _l10n.difficultyEasy,
    FishingDifficulty.medium => _l10n.difficultyMedium,
    FishingDifficulty.hard => _l10n.difficultyHard,
    FishingDifficulty.expert => _l10n.difficultyExpert,
  };
}

extension FishEnumLabelsX on AppLocalizations {
  FishEnumLabels get fishLabels => FishEnumLabels(this);
}
