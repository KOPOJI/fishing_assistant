// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Fishing Assistant';

  @override
  String get startupPreparing => 'App data preparing...';

  @override
  String get startupErrorRetryTitle => 'Cannot load the app data';

  @override
  String get startupErrorFatalTitle => 'App files are corrupt';

  @override
  String get startupErrorDetails => 'Details';

  @override
  String get startupRetry => 'Retry';

  @override
  String get startupReinstall => 'Try to reinstall the application';

  @override
  String get failureModel => 'Failed to initialize recognition model';

  @override
  String get failureCatalog => 'Failed to load fish catalog';

  @override
  String get failureImage =>
      'Could not process image. Please try another photo';

  @override
  String get failureValidation => 'Invalid input data';

  @override
  String get failureInference => 'Error during fish recognition';

  @override
  String get failureCancelled => 'Action cancelled';

  @override
  String get failureNetwork => 'No internet connection';

  @override
  String get failureExternalService =>
      'Service temporarily unavailable. Try again later';

  @override
  String get failureNotFound => 'Data not found';

  @override
  String get failureDatabase => 'Local database error';

  @override
  String get failureFileWrite => 'Failed to save file';

  @override
  String get nothingDetectedTitle => 'Cannot detect any fish';

  @override
  String get nothingDetectedSubtitle => 'Please try another photo';

  @override
  String get selectCity => 'Select city';

  @override
  String get readMore => 'Read more';

  @override
  String get collapse => 'Collapse';

  @override
  String get errorNoInternet => 'No internet connection';

  @override
  String get errorWeatherLoad => 'Cannot load weather';

  @override
  String get errorCityLoad => 'Cannot load city data';

  @override
  String get errorCitySearch => 'Error searching cities';

  @override
  String get citySearchHint => 'Enter a city or water body...';

  @override
  String get citySearchEmpty => 'Nothing found';

  @override
  String get citySearchInitial => 'Start typing a city name';

  @override
  String get citySearchRecent => 'Recent';

  @override
  String get filterFishHint => 'Search fish species';

  @override
  String get filterFishSearchInitial => 'Start typing a fish name';

  @override
  String get specifyFishSpecies => 'Specify fish species';

  @override
  String get searchFishHint => 'Search species or type custom name...';

  @override
  String get fishSearchEmpty => 'Nothing found';

  @override
  String saveCustomFish(String query) {
    return 'Save as \"$query\"';
  }

  @override
  String get customFishSubtitle => 'Custom label';

  @override
  String get repeat => 'Repeat';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelRecognition => 'Cancel recognition';

  @override
  String get backToHome => 'Back to home';

  @override
  String get otherMatches => 'Other matches';

  @override
  String get alternativeNames => 'Alternative names';

  @override
  String get shortDescription => 'Short description';

  @override
  String get avgLength => 'Avg length';

  @override
  String get depth => 'Depth';

  @override
  String get maxRecord => 'Max record';

  @override
  String get lifetime => 'Lifetime';

  @override
  String get information => 'Information';

  @override
  String get quickStats => 'Quick stats';

  @override
  String get aboutFish => 'About the fish';

  @override
  String get habitatsTitle => 'Habitats';

  @override
  String weightKg(double weight) {
    return '$weight kg';
  }

  @override
  String maxLifespanYears(int maxLifespanYears) {
    String _temp0 = intl.Intl.pluralLogic(
      maxLifespanYears,
      locale: localeName,
      other: '~$maxLifespanYears years',
      one: '~$maxLifespanYears year',
    );
    return '$_temp0';
  }

  @override
  String get bitingActivityFactors => 'Biting activity factors';

  @override
  String get weatherConditionsNeutral =>
      'Weather conditions are neutral — there are no significant deviations from the norm';

  @override
  String get high => 'High';

  @override
  String get middle => 'Middle';

  @override
  String get low => 'Low';

  @override
  String get fishingForecast => 'Fishing forecast';

  @override
  String get successForecast => 'Success forecast';

  @override
  String get recognizeFish => 'Recognize fish';

  @override
  String get recognizeFishSubtitle =>
      'Identify the fish species from a photo using AI';

  @override
  String get takePicture => 'Take a picture';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get recentScans => 'Recent scans';

  @override
  String get showAll => 'Show all';

  @override
  String get services => 'Services';

  @override
  String get spawningRestrictionsTitle => 'Fishing restrictions';

  @override
  String get spawningRestrictionsSubtitle => 'Check local restrictions';

  @override
  String get weightCalculatorTitle => 'Weight calculator';

  @override
  String get weightCalculatorSubtitle => 'Weigh your catch';

  @override
  String get fishSpeciesGuideTitle => 'Fish guide';

  @override
  String fishSpeciesGuideSubtitle(int count) {
    return '$count+ species and habits';
  }

  @override
  String get trophyBoardTitle => 'Trophy board';

  @override
  String get trophyBoardSubtitle => 'My best catches';

  @override
  String get weatherToday => 'Weather today';

  @override
  String get calm => 'Calm';

  @override
  String windSpeedMs(int speed) {
    return 'Wind $speed m/s';
  }

  @override
  String pressureMmHg(num pressure) {
    return '$pressure mmHg';
  }

  @override
  String get analyzingPhoto => 'Analyzing photo...';

  @override
  String get moreDetails => 'More details';

  @override
  String aiStillThinksIts(String fishName) {
    return 'AI still thinks it\'s $fishName';
  }

  @override
  String get calculateSize => 'Calculate size';

  @override
  String matchPercent(String percent) {
    return 'Match $percent';
  }

  @override
  String notLikeFishPercent(String percent) {
    return 'Doesn\'t look like a fish ($percent)';
  }

  @override
  String get retake => 'Retake';

  @override
  String get saveCatch => 'Save catch';

  @override
  String get hideOptions => 'Hide options';

  @override
  String get showMoreOptions => 'Show more options';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get moonPhaseNewMoon => 'New Moon';

  @override
  String get moonPhaseWaxingCrescent => 'Waxing Crescent';

  @override
  String get moonPhaseFirstQuarter => 'First Quarter';

  @override
  String get moonPhaseWaxingGibbous => 'Waxing Gibbous';

  @override
  String get moonPhaseFullMoon => 'Full Moon';

  @override
  String get moonPhaseWaningGibbous => 'Waning Gibbous';

  @override
  String get moonPhaseThirdQuarter => 'Third Quarter';

  @override
  String get moonPhaseWaningCrescent => 'Waning Crescent';

  @override
  String factorOptimalPressure(int pressure) {
    return 'Optimal pressure ($pressure mmHg)';
  }

  @override
  String factorBadPressure(int pressure) {
    return 'Unfavorable pressure ($pressure mmHg)';
  }

  @override
  String factorFavorableMoon(String phase) {
    return 'Favorable moon phase ($phase)';
  }

  @override
  String get factorWaxingMoon => 'Waxing moon boosts bite activity';

  @override
  String get factorFullMoon => 'Full moon reduces fish activity';

  @override
  String factorGoodWeather(String weather) {
    return '$weather — comfortable for fishing';
  }

  @override
  String factorBadWeather(String weather) {
    return '$weather worsens the bite';
  }

  @override
  String get factorModerateWind => 'Moderate wind enriches water with oxygen';

  @override
  String get factorStrongWind => 'Strong wind makes fishing difficult';

  @override
  String get weatherClearSky => 'Clear sky';

  @override
  String get weatherPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherOvercast => 'Overcast';

  @override
  String get weatherFog => 'Fog';

  @override
  String get weatherDrizzle => 'Drizzle';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow';

  @override
  String get weatherShowers => 'Showers';

  @override
  String get weatherThunderstorm => 'Thunderstorm';

  @override
  String get joke1Title => 'Unidentified floating object';

  @override
  String get joke1Subtitle => 'Unidentificus Objectus';

  @override
  String get joke2Title => 'Land crucian carp';

  @override
  String get joke2Subtitle => 'Carassius Terrestris (possibly a cat or a face)';

  @override
  String get joke3Title => 'Trophy boot';

  @override
  String get joke3Subtitle => 'Bootus Oldus (not good for frying)';

  @override
  String get joke4Title => 'Rare couch perch';

  @override
  String get joke4Subtitle => 'Sofa Relaxus (not listed in the Red Book)';

  @override
  String get joke5Title => 'Loch Ness monster';

  @override
  String get joke5Subtitle => 'Nessie Minimalisticus (photo is too blurry)';

  @override
  String get joke6Title => 'Shoreline snag';

  @override
  String get joke6Subtitle =>
      'Snagus Commonus (every spinner\'s favorite catch)';

  @override
  String get joke7Title => 'Fry of unknown breed';

  @override
  String get joke7Subtitle => 'Release it back into its natural habitat';

  @override
  String get joke8Title => 'Budget mermaid';

  @override
  String get joke8Subtitle => 'Homo Sapiens (no scales detected)';

  @override
  String get joke9Title => 'Cunning pike in disguise';

  @override
  String get joke9Subtitle => 'Pretending to be a piece of furniture';

  @override
  String get joke10Title => 'Goldfish on vacation';

  @override
  String get joke10Subtitle => 'Wishes are temporarily out of service';

  @override
  String get joke11Title => 'Ichthyologists are puzzled';

  @override
  String get joke11Subtitle =>
      'Science is helpless here, try snapping an actual fish';

  @override
  String get joke12Title => 'Secret catch';

  @override
  String get joke12Subtitle => 'NeuralNetus Brokenus (give it another shot)';

  @override
  String get joke13Title => 'Water brownie';

  @override
  String get joke13Subtitle =>
      'NotAFishus (the AI tried hard, but failed to understand)';

  @override
  String get joke14Title => 'Glitch of nature or camera';

  @override
  String get joke14Subtitle => 'AI rubbed its eyes, but found no fins';

  @override
  String get joke15Title => 'Specimen too complex';

  @override
  String get joke15Subtitle =>
      'Even fishing encyclopedias are nervously sweating';

  @override
  String get joke16Title => 'Schrödinger\'s aquarium cat';

  @override
  String get joke16Subtitle =>
      'Either a fish or not — science is still debating';

  @override
  String get joke17Title => 'Glitch in the pond matrix';

  @override
  String get joke17Subtitle =>
      'Looks like you photographed something not from the water';

  @override
  String get joke18Title => 'Exhibit from the future';

  @override
  String get joke18Subtitle =>
      'This species hasn\'t been added to the database yet';

  @override
  String get joke19Title => 'Biting, but the wrong thing';

  @override
  String get joke19Subtitle => 'Check your bait and camera angle';

  @override
  String get joke20Title => 'No-fish day in all its glory';

  @override
  String get joke20Subtitle => 'At least you got some fresh air!';

  @override
  String get joke21Title => 'Almost a catch';

  @override
  String get joke21Subtitle => 'Now just find a pond and cast a line';

  @override
  String get joke22Title => 'Fish of my dreams (not)';

  @override
  String get joke22Subtitle => 'Jazzz DidNotHappenus';

  @override
  String get waterSalinityFreshwater => 'Freshwater';

  @override
  String get waterSalinityMarine => 'Marine';

  @override
  String get waterSalinityBrackish => 'Brackish';

  @override
  String get waterSalinityAnadromous => 'Anadromous';

  @override
  String get dietTypePeaceful => 'Peaceful';

  @override
  String get dietTypePredator => 'Predator';

  @override
  String get dietTypeOmnivore => 'Omnivore';

  @override
  String get waterTypesRivers => 'Rivers';

  @override
  String get waterTypesLakes => 'Lakes';

  @override
  String get waterTypesReservoirs => 'Reservoirs';

  @override
  String get waterTypesPonds => 'Ponds';

  @override
  String get waterTypesSeas => 'Seas';

  @override
  String get protectionLevelNone => 'Fishing allowed';

  @override
  String get protectionLevelRegional => 'Regional Red Book';

  @override
  String get protectionLevelFederal => 'Federal Red Book (fishing prohibited)';

  @override
  String get iucnStatusLeastConcern => 'Least Concern';

  @override
  String get iucnStatusNearThreatened => 'Near Threatened';

  @override
  String get iucnStatusVulnerable => 'Vulnerable';

  @override
  String get iucnStatusEndangered => 'Endangered';

  @override
  String get iucnStatusCriticallyEndangered => 'Critically Endangered';

  @override
  String get iucnStatusDataDeficient => 'Data Deficient';

  @override
  String get iucnStatusNotEvaluated => 'Not Evaluated';

  @override
  String get feedingBehaviorAmbushPredator => 'Ambush predator';

  @override
  String get feedingBehaviorPursuitPredator => 'Pursuit predator';

  @override
  String get feedingBehaviorBottomFeeder => 'Bottom feeder';

  @override
  String get feedingBehaviorPelagicPlanktivore => 'Pelagic planktivore';

  @override
  String get feedingBehaviorFilterFeeder => 'Filter feeder';

  @override
  String get feedingBehaviorGrazer => 'Grazer';

  @override
  String get feedingBehaviorSurfaceFeeder => 'Surface feeder';

  @override
  String get feedingBehaviorScavenger => 'Scavenger';

  @override
  String get activityPeriodDawn => 'Dawn';

  @override
  String get activityPeriodDay => 'Day';

  @override
  String get activityPeriodDusk => 'Dusk';

  @override
  String get activityPeriodNight => 'Night';

  @override
  String get socialBehaviorSolitary => 'Solitary';

  @override
  String get socialBehaviorPairs => 'In pairs';

  @override
  String get socialBehaviorSmallGroups => 'Small groups';

  @override
  String get socialBehaviorSchooling => 'Schooling';

  @override
  String get socialBehaviorLargeSchools => 'Large schools';

  @override
  String get winterBehaviorActive => 'Active in winter';

  @override
  String get winterBehaviorSemiActive => 'Semi-active (feeds occasionally)';

  @override
  String get winterBehaviorDormant => 'Dormant';

  @override
  String get migrationTypeResident => 'Resident';

  @override
  String get migrationTypePotamodromous => 'Potamodromous';

  @override
  String get migrationTypeSemiAnadromous => 'Semi-anadromous';

  @override
  String get migrationTypeAnadromous => 'Anadromous';

  @override
  String get migrationTypeCatadromous => 'Catadromous';

  @override
  String get flowPreferenceStill => 'Still water';

  @override
  String get flowPreferenceSlow => 'Slow current';

  @override
  String get flowPreferenceModerate => 'Moderate current';

  @override
  String get flowPreferenceFast => 'Fast current';

  @override
  String get flowPreferenceAny => 'Any current';

  @override
  String get oxygenDemandLow => 'Low oxygen demand';

  @override
  String get oxygenDemandMedium => 'Medium oxygen demand';

  @override
  String get oxygenDemandHigh => 'High oxygen demand';

  @override
  String get abundanceLabel => 'Abundance';

  @override
  String get abundanceAbundant => 'Abundant';

  @override
  String get abundanceCommon => 'Common';

  @override
  String get abundanceLocal => 'Local';

  @override
  String get abundanceRare => 'Rare';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get difficultyExpert => 'Trophy / Expert';

  @override
  String get lengthTypeTL => 'Total length (TL)';

  @override
  String get lengthTypeSL => 'Standard length (SL)';

  @override
  String get lengthTypeFL => 'Fork length (FL)';

  @override
  String monthShort(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'May',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Aug',
      '9': 'Sep',
      '10': 'Oct',
      '11': 'Nov',
      '12': 'Dec',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get unitCm => 'cm';

  @override
  String get unitKg => 'kg';

  @override
  String get unitM => 'm';

  @override
  String get unitCelsius => '°C';

  @override
  String get unitYearsShort => 'yrs';

  @override
  String get allYearRound => 'Year-round';

  @override
  String maturityAgeYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'from $years years',
      one: 'from $years year',
    );
    return '$_temp0';
  }

  @override
  String trophyFromKg(String weight) {
    return 'Trophy from $weight kg';
  }

  @override
  String minCatchLength(int length) {
    return 'Min $length cm';
  }

  @override
  String dailyBagLimitKg(String weight) {
    return 'Up to $weight kg/day';
  }

  @override
  String dailyBagLimitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Up to $count fish/day',
      one: 'Up to $count fish/day',
    );
    return '$_temp0';
  }

  @override
  String releaseAboveKg(String weight) {
    return 'Release over $weight kg';
  }

  @override
  String get taxonomyTitle => 'Taxonomy';

  @override
  String get taxonomyOrder => 'Order';

  @override
  String get taxonomyFamily => 'Family';

  @override
  String get taxonomyGenus => 'Genus';

  @override
  String get fullDescription => 'Detailed description';

  @override
  String get identificationFeatures => 'Key identification features';

  @override
  String get safetyNote => 'Safety warning';

  @override
  String get conservationTitle => 'Conservation & regulations';

  @override
  String get iucnStatusLabel => 'IUCN status';

  @override
  String get protectionStatusLabel => 'Protection status';

  @override
  String get fishingForbiddenBadge => 'Fishing prohibited';

  @override
  String get minCatchSizeLabel => 'Minimum catch size';

  @override
  String get dailyBagLimitLabel => 'Daily bag limit';

  @override
  String get spawningBanLabel => 'Spawning ban';

  @override
  String get catchAndReleaseLabel => 'Catch & release';

  @override
  String get officialRegulations => 'Official fishing regulations';

  @override
  String get waterSalinityLabel => 'Water salinity';

  @override
  String get waterBodiesLabel => 'Water bodies';

  @override
  String get bottomTypesLabel => 'Preferred bottom';

  @override
  String get flowPreferenceLabel => 'Current preference';

  @override
  String get waterTempLabel => 'Water temperature';

  @override
  String get oxygenDemandLabel => 'Oxygen demand';

  @override
  String get rangeTitle => 'Distribution & range';

  @override
  String get nativeRegions => 'Native range';

  @override
  String get introducedRegions => 'Introduced range';

  @override
  String get verifiedRangeBadge => 'Verified range';

  @override
  String get introducedSpeciesBadge => 'Introduced species';

  @override
  String get invasiveSpeciesBadge => 'Invasive species';

  @override
  String get habitsTitle => 'Behavior & habits';

  @override
  String get dietTypeLabel => 'Diet type';

  @override
  String get feedingBehaviorLabel => 'Feeding behavior';

  @override
  String get activityPeriodLabel => 'Activity period';

  @override
  String get socialBehaviorLabel => 'Social behavior';

  @override
  String get winterBehaviorLabel => 'Winter behavior';

  @override
  String get migrationTypeLabel => 'Migration';

  @override
  String get preyItemsLabel => 'Diet / Prey';

  @override
  String get spawningTitle => 'Spawning';

  @override
  String get spawningMonthsLabel => 'Spawning season';

  @override
  String get spawningTempLabel => 'Spawning temperature';

  @override
  String get spawningSubstrateLabel => 'Spawning substrate';

  @override
  String get biologyTitle => 'Size & biology';

  @override
  String get avgWeightLabel => 'Average weight';

  @override
  String get maturityAgeLabel => 'Maturity age';

  @override
  String get trophyWeightLabel => 'Trophy size';

  @override
  String get recordWeightLabel => 'Record weight';

  @override
  String get recordLengthLabel => 'Record length';

  @override
  String get anglingTitle => 'How to catch';

  @override
  String get fishingMethodsLabel => 'Fishing methods';

  @override
  String get naturalBaitsLabel => 'Natural baits';

  @override
  String get artificialLuresLabel => 'Lures';

  @override
  String get anglingTipsLabel => 'Fishing tips';

  @override
  String get proTipsLabel => 'Pro angler tips';

  @override
  String moreTips(int count) {
    return 'More tips ($count)';
  }

  @override
  String get bestMonthsLabel => 'Best fishing months';

  @override
  String get bestTimeOfDayLabel => 'Best time of day';

  @override
  String get anglingDepthLabel => 'Fishing depth';

  @override
  String get biteTempLabel => 'Bite temperature';

  @override
  String get fishingDifficultyLabel => 'Difficulty';

  @override
  String get biteCalendarTitle => 'Bite calendar';

  @override
  String get biteActivityNone => 'No bite';

  @override
  String get biteActivityLow => 'Slow bite';

  @override
  String get biteActivityMedium => 'Good bite';

  @override
  String get biteActivityHigh => 'Feeding frenzy';

  @override
  String weightCalculatorFormula(String source) {
    return 'Calculated using formula: $source';
  }
}
