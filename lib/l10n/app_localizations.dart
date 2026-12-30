import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Fishing Assistant'**
  String get appName;

  /// No description provided for @startupPreparing.
  ///
  /// In en, this message translates to:
  /// **'App data preparing...'**
  String get startupPreparing;

  /// No description provided for @startupErrorRetryTitle.
  ///
  /// In en, this message translates to:
  /// **'Cannot load the app data'**
  String get startupErrorRetryTitle;

  /// No description provided for @startupErrorFatalTitle.
  ///
  /// In en, this message translates to:
  /// **'App files are corrupt'**
  String get startupErrorFatalTitle;

  /// No description provided for @startupErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get startupErrorDetails;

  /// No description provided for @startupRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get startupRetry;

  /// No description provided for @startupReinstall.
  ///
  /// In en, this message translates to:
  /// **'Try to reinstall the application'**
  String get startupReinstall;

  /// No description provided for @failureModel.
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize recognition model'**
  String get failureModel;

  /// No description provided for @failureCatalog.
  ///
  /// In en, this message translates to:
  /// **'Failed to load fish catalog'**
  String get failureCatalog;

  /// No description provided for @failureImage.
  ///
  /// In en, this message translates to:
  /// **'Could not process image. Please try another photo'**
  String get failureImage;

  /// No description provided for @failureValidation.
  ///
  /// In en, this message translates to:
  /// **'Invalid input data'**
  String get failureValidation;

  /// No description provided for @failureInference.
  ///
  /// In en, this message translates to:
  /// **'Error during fish recognition'**
  String get failureInference;

  /// No description provided for @failureCancelled.
  ///
  /// In en, this message translates to:
  /// **'Action cancelled'**
  String get failureCancelled;

  /// No description provided for @failureNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get failureNetwork;

  /// No description provided for @failureExternalService.
  ///
  /// In en, this message translates to:
  /// **'Service temporarily unavailable. Try again later'**
  String get failureExternalService;

  /// No description provided for @failureNotFound.
  ///
  /// In en, this message translates to:
  /// **'Data not found'**
  String get failureNotFound;

  /// No description provided for @failureDatabase.
  ///
  /// In en, this message translates to:
  /// **'Local database error'**
  String get failureDatabase;

  /// No description provided for @failureFileWrite.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file'**
  String get failureFileWrite;

  /// No description provided for @nothingDetectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Cannot detect any fish'**
  String get nothingDetectedTitle;

  /// No description provided for @nothingDetectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please try another photo'**
  String get nothingDetectedSubtitle;

  /// No description provided for @selectCity.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get selectCity;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @collapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get collapse;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get errorNoInternet;

  /// No description provided for @errorWeatherLoad.
  ///
  /// In en, this message translates to:
  /// **'Cannot load weather'**
  String get errorWeatherLoad;

  /// No description provided for @errorCityLoad.
  ///
  /// In en, this message translates to:
  /// **'Cannot load city data'**
  String get errorCityLoad;

  /// No description provided for @errorCitySearch.
  ///
  /// In en, this message translates to:
  /// **'Error searching cities'**
  String get errorCitySearch;

  /// No description provided for @citySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a city or water body...'**
  String get citySearchHint;

  /// No description provided for @citySearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get citySearchEmpty;

  /// No description provided for @citySearchInitial.
  ///
  /// In en, this message translates to:
  /// **'Start typing a city name'**
  String get citySearchInitial;

  /// No description provided for @citySearchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get citySearchRecent;

  /// No description provided for @filterFishHint.
  ///
  /// In en, this message translates to:
  /// **'Search fish species'**
  String get filterFishHint;

  /// No description provided for @filterFishSearchInitial.
  ///
  /// In en, this message translates to:
  /// **'Start typing a fish name'**
  String get filterFishSearchInitial;

  /// No description provided for @specifyFishSpecies.
  ///
  /// In en, this message translates to:
  /// **'Specify fish species'**
  String get specifyFishSpecies;

  /// No description provided for @searchFishHint.
  ///
  /// In en, this message translates to:
  /// **'Search species or type custom name...'**
  String get searchFishHint;

  /// No description provided for @fishSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get fishSearchEmpty;

  /// No description provided for @saveCustomFish.
  ///
  /// In en, this message translates to:
  /// **'Save as \"{query}\"'**
  String saveCustomFish(String query);

  /// No description provided for @customFishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Custom label'**
  String get customFishSubtitle;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelRecognition.
  ///
  /// In en, this message translates to:
  /// **'Cancel recognition'**
  String get cancelRecognition;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @otherMatches.
  ///
  /// In en, this message translates to:
  /// **'Other matches'**
  String get otherMatches;

  /// No description provided for @alternativeNames.
  ///
  /// In en, this message translates to:
  /// **'Alternative names'**
  String get alternativeNames;

  /// No description provided for @shortDescription.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get shortDescription;

  /// No description provided for @avgLength.
  ///
  /// In en, this message translates to:
  /// **'Avg length'**
  String get avgLength;

  /// No description provided for @depth.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get depth;

  /// No description provided for @maxRecord.
  ///
  /// In en, this message translates to:
  /// **'Max record'**
  String get maxRecord;

  /// No description provided for @lifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get lifetime;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @quickStats.
  ///
  /// In en, this message translates to:
  /// **'Quick stats'**
  String get quickStats;

  /// No description provided for @aboutFish.
  ///
  /// In en, this message translates to:
  /// **'About the fish'**
  String get aboutFish;

  /// No description provided for @habitatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Habitats'**
  String get habitatsTitle;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg'**
  String weightKg(double weight);

  /// No description provided for @maxLifespanYears.
  ///
  /// In en, this message translates to:
  /// **'{maxLifespanYears, plural, one{~{maxLifespanYears} year} other{~{maxLifespanYears} years}}'**
  String maxLifespanYears(int maxLifespanYears);

  /// No description provided for @bitingActivityFactors.
  ///
  /// In en, this message translates to:
  /// **'Biting activity factors'**
  String get bitingActivityFactors;

  /// No description provided for @weatherConditionsNeutral.
  ///
  /// In en, this message translates to:
  /// **'Weather conditions are neutral — there are no significant deviations from the norm'**
  String get weatherConditionsNeutral;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @middle.
  ///
  /// In en, this message translates to:
  /// **'Middle'**
  String get middle;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @fishingForecast.
  ///
  /// In en, this message translates to:
  /// **'Fishing forecast'**
  String get fishingForecast;

  /// No description provided for @successForecast.
  ///
  /// In en, this message translates to:
  /// **'Success forecast'**
  String get successForecast;

  /// No description provided for @recognizeFish.
  ///
  /// In en, this message translates to:
  /// **'Recognize fish'**
  String get recognizeFish;

  /// No description provided for @recognizeFishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Identify the fish species from a photo using AI'**
  String get recognizeFishSubtitle;

  /// No description provided for @takePicture.
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get takePicture;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @recentScans.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get recentScans;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @spawningRestrictionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Fishing restrictions'**
  String get spawningRestrictionsTitle;

  /// No description provided for @spawningRestrictionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check local restrictions'**
  String get spawningRestrictionsSubtitle;

  /// No description provided for @weightCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight calculator'**
  String get weightCalculatorTitle;

  /// No description provided for @weightCalculatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weigh your catch'**
  String get weightCalculatorSubtitle;

  /// No description provided for @fishSpeciesGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Fish guide'**
  String get fishSpeciesGuideTitle;

  /// No description provided for @fishSpeciesGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count}+ species and habits'**
  String fishSpeciesGuideSubtitle(int count);

  /// No description provided for @trophyBoardTitle.
  ///
  /// In en, this message translates to:
  /// **'Trophy board'**
  String get trophyBoardTitle;

  /// No description provided for @trophyBoardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'My best catches'**
  String get trophyBoardSubtitle;

  /// No description provided for @weatherToday.
  ///
  /// In en, this message translates to:
  /// **'Weather today'**
  String get weatherToday;

  /// No description provided for @calm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get calm;

  /// No description provided for @windSpeedMs.
  ///
  /// In en, this message translates to:
  /// **'Wind {speed} m/s'**
  String windSpeedMs(int speed);

  /// No description provided for @pressureMmHg.
  ///
  /// In en, this message translates to:
  /// **'{pressure} mmHg'**
  String pressureMmHg(num pressure);

  /// No description provided for @analyzingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Analyzing photo...'**
  String get analyzingPhoto;

  /// No description provided for @moreDetails.
  ///
  /// In en, this message translates to:
  /// **'More details'**
  String get moreDetails;

  /// No description provided for @aiStillThinksIts.
  ///
  /// In en, this message translates to:
  /// **'AI still thinks it\'s {fishName}'**
  String aiStillThinksIts(String fishName);

  /// No description provided for @calculateSize.
  ///
  /// In en, this message translates to:
  /// **'Calculate size'**
  String get calculateSize;

  /// No description provided for @matchPercent.
  ///
  /// In en, this message translates to:
  /// **'Match {percent}'**
  String matchPercent(String percent);

  /// No description provided for @notLikeFishPercent.
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t look like a fish ({percent})'**
  String notLikeFishPercent(String percent);

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @saveCatch.
  ///
  /// In en, this message translates to:
  /// **'Save catch'**
  String get saveCatch;

  /// No description provided for @hideOptions.
  ///
  /// In en, this message translates to:
  /// **'Hide options'**
  String get hideOptions;

  /// No description provided for @showMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'Show more options'**
  String get showMoreOptions;

  /// No description provided for @selectTheme.
  ///
  /// In en, this message translates to:
  /// **'Select theme'**
  String get selectTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @moonPhaseNewMoon.
  ///
  /// In en, this message translates to:
  /// **'New Moon'**
  String get moonPhaseNewMoon;

  /// No description provided for @moonPhaseWaxingCrescent.
  ///
  /// In en, this message translates to:
  /// **'Waxing Crescent'**
  String get moonPhaseWaxingCrescent;

  /// No description provided for @moonPhaseFirstQuarter.
  ///
  /// In en, this message translates to:
  /// **'First Quarter'**
  String get moonPhaseFirstQuarter;

  /// No description provided for @moonPhaseWaxingGibbous.
  ///
  /// In en, this message translates to:
  /// **'Waxing Gibbous'**
  String get moonPhaseWaxingGibbous;

  /// No description provided for @moonPhaseFullMoon.
  ///
  /// In en, this message translates to:
  /// **'Full Moon'**
  String get moonPhaseFullMoon;

  /// No description provided for @moonPhaseWaningGibbous.
  ///
  /// In en, this message translates to:
  /// **'Waning Gibbous'**
  String get moonPhaseWaningGibbous;

  /// No description provided for @moonPhaseThirdQuarter.
  ///
  /// In en, this message translates to:
  /// **'Third Quarter'**
  String get moonPhaseThirdQuarter;

  /// No description provided for @moonPhaseWaningCrescent.
  ///
  /// In en, this message translates to:
  /// **'Waning Crescent'**
  String get moonPhaseWaningCrescent;

  /// No description provided for @factorOptimalPressure.
  ///
  /// In en, this message translates to:
  /// **'Optimal pressure ({pressure} mmHg)'**
  String factorOptimalPressure(int pressure);

  /// No description provided for @factorBadPressure.
  ///
  /// In en, this message translates to:
  /// **'Unfavorable pressure ({pressure} mmHg)'**
  String factorBadPressure(int pressure);

  /// No description provided for @factorFavorableMoon.
  ///
  /// In en, this message translates to:
  /// **'Favorable moon phase ({phase})'**
  String factorFavorableMoon(String phase);

  /// No description provided for @factorWaxingMoon.
  ///
  /// In en, this message translates to:
  /// **'Waxing moon boosts bite activity'**
  String get factorWaxingMoon;

  /// No description provided for @factorFullMoon.
  ///
  /// In en, this message translates to:
  /// **'Full moon reduces fish activity'**
  String get factorFullMoon;

  /// No description provided for @factorGoodWeather.
  ///
  /// In en, this message translates to:
  /// **'{weather} — comfortable for fishing'**
  String factorGoodWeather(String weather);

  /// No description provided for @factorBadWeather.
  ///
  /// In en, this message translates to:
  /// **'{weather} worsens the bite'**
  String factorBadWeather(String weather);

  /// No description provided for @factorModerateWind.
  ///
  /// In en, this message translates to:
  /// **'Moderate wind enriches water with oxygen'**
  String get factorModerateWind;

  /// No description provided for @factorStrongWind.
  ///
  /// In en, this message translates to:
  /// **'Strong wind makes fishing difficult'**
  String get factorStrongWind;

  /// No description provided for @weatherClearSky.
  ///
  /// In en, this message translates to:
  /// **'Clear sky'**
  String get weatherClearSky;

  /// No description provided for @weatherPartlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherPartlyCloudy;

  /// No description provided for @weatherOvercast.
  ///
  /// In en, this message translates to:
  /// **'Overcast'**
  String get weatherOvercast;

  /// No description provided for @weatherFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get weatherFog;

  /// No description provided for @weatherDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get weatherDrizzle;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSnow;

  /// No description provided for @weatherShowers.
  ///
  /// In en, this message translates to:
  /// **'Showers'**
  String get weatherShowers;

  /// No description provided for @weatherThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherThunderstorm;

  /// No description provided for @joke1Title.
  ///
  /// In en, this message translates to:
  /// **'Unidentified floating object'**
  String get joke1Title;

  /// No description provided for @joke1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Unidentificus Objectus'**
  String get joke1Subtitle;

  /// No description provided for @joke2Title.
  ///
  /// In en, this message translates to:
  /// **'Land crucian carp'**
  String get joke2Title;

  /// No description provided for @joke2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Carassius Terrestris (possibly a cat or a face)'**
  String get joke2Subtitle;

  /// No description provided for @joke3Title.
  ///
  /// In en, this message translates to:
  /// **'Trophy boot'**
  String get joke3Title;

  /// No description provided for @joke3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Bootus Oldus (not good for frying)'**
  String get joke3Subtitle;

  /// No description provided for @joke4Title.
  ///
  /// In en, this message translates to:
  /// **'Rare couch perch'**
  String get joke4Title;

  /// No description provided for @joke4Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sofa Relaxus (not listed in the Red Book)'**
  String get joke4Subtitle;

  /// No description provided for @joke5Title.
  ///
  /// In en, this message translates to:
  /// **'Loch Ness monster'**
  String get joke5Title;

  /// No description provided for @joke5Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Nessie Minimalisticus (photo is too blurry)'**
  String get joke5Subtitle;

  /// No description provided for @joke6Title.
  ///
  /// In en, this message translates to:
  /// **'Shoreline snag'**
  String get joke6Title;

  /// No description provided for @joke6Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Snagus Commonus (every spinner\'s favorite catch)'**
  String get joke6Subtitle;

  /// No description provided for @joke7Title.
  ///
  /// In en, this message translates to:
  /// **'Fry of unknown breed'**
  String get joke7Title;

  /// No description provided for @joke7Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Release it back into its natural habitat'**
  String get joke7Subtitle;

  /// No description provided for @joke8Title.
  ///
  /// In en, this message translates to:
  /// **'Budget mermaid'**
  String get joke8Title;

  /// No description provided for @joke8Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Homo Sapiens (no scales detected)'**
  String get joke8Subtitle;

  /// No description provided for @joke9Title.
  ///
  /// In en, this message translates to:
  /// **'Cunning pike in disguise'**
  String get joke9Title;

  /// No description provided for @joke9Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Pretending to be a piece of furniture'**
  String get joke9Subtitle;

  /// No description provided for @joke10Title.
  ///
  /// In en, this message translates to:
  /// **'Goldfish on vacation'**
  String get joke10Title;

  /// No description provided for @joke10Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Wishes are temporarily out of service'**
  String get joke10Subtitle;

  /// No description provided for @joke11Title.
  ///
  /// In en, this message translates to:
  /// **'Ichthyologists are puzzled'**
  String get joke11Title;

  /// No description provided for @joke11Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Science is helpless here, try snapping an actual fish'**
  String get joke11Subtitle;

  /// No description provided for @joke12Title.
  ///
  /// In en, this message translates to:
  /// **'Secret catch'**
  String get joke12Title;

  /// No description provided for @joke12Subtitle.
  ///
  /// In en, this message translates to:
  /// **'NeuralNetus Brokenus (give it another shot)'**
  String get joke12Subtitle;

  /// No description provided for @joke13Title.
  ///
  /// In en, this message translates to:
  /// **'Water brownie'**
  String get joke13Title;

  /// No description provided for @joke13Subtitle.
  ///
  /// In en, this message translates to:
  /// **'NotAFishus (the AI tried hard, but failed to understand)'**
  String get joke13Subtitle;

  /// No description provided for @joke14Title.
  ///
  /// In en, this message translates to:
  /// **'Glitch of nature or camera'**
  String get joke14Title;

  /// No description provided for @joke14Subtitle.
  ///
  /// In en, this message translates to:
  /// **'AI rubbed its eyes, but found no fins'**
  String get joke14Subtitle;

  /// No description provided for @joke15Title.
  ///
  /// In en, this message translates to:
  /// **'Specimen too complex'**
  String get joke15Title;

  /// No description provided for @joke15Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Even fishing encyclopedias are nervously sweating'**
  String get joke15Subtitle;

  /// No description provided for @joke16Title.
  ///
  /// In en, this message translates to:
  /// **'Schrödinger\'s aquarium cat'**
  String get joke16Title;

  /// No description provided for @joke16Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Either a fish or not — science is still debating'**
  String get joke16Subtitle;

  /// No description provided for @joke17Title.
  ///
  /// In en, this message translates to:
  /// **'Glitch in the pond matrix'**
  String get joke17Title;

  /// No description provided for @joke17Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Looks like you photographed something not from the water'**
  String get joke17Subtitle;

  /// No description provided for @joke18Title.
  ///
  /// In en, this message translates to:
  /// **'Exhibit from the future'**
  String get joke18Title;

  /// No description provided for @joke18Subtitle.
  ///
  /// In en, this message translates to:
  /// **'This species hasn\'t been added to the database yet'**
  String get joke18Subtitle;

  /// No description provided for @joke19Title.
  ///
  /// In en, this message translates to:
  /// **'Biting, but the wrong thing'**
  String get joke19Title;

  /// No description provided for @joke19Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Check your bait and camera angle'**
  String get joke19Subtitle;

  /// No description provided for @joke20Title.
  ///
  /// In en, this message translates to:
  /// **'No-fish day in all its glory'**
  String get joke20Title;

  /// No description provided for @joke20Subtitle.
  ///
  /// In en, this message translates to:
  /// **'At least you got some fresh air!'**
  String get joke20Subtitle;

  /// No description provided for @joke21Title.
  ///
  /// In en, this message translates to:
  /// **'Almost a catch'**
  String get joke21Title;

  /// No description provided for @joke21Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Now just find a pond and cast a line'**
  String get joke21Subtitle;

  /// No description provided for @joke22Title.
  ///
  /// In en, this message translates to:
  /// **'Fish of my dreams (not)'**
  String get joke22Title;

  /// No description provided for @joke22Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Jazzz DidNotHappenus'**
  String get joke22Subtitle;

  /// No description provided for @waterSalinityFreshwater.
  ///
  /// In en, this message translates to:
  /// **'Freshwater'**
  String get waterSalinityFreshwater;

  /// No description provided for @waterSalinityMarine.
  ///
  /// In en, this message translates to:
  /// **'Marine'**
  String get waterSalinityMarine;

  /// No description provided for @waterSalinityBrackish.
  ///
  /// In en, this message translates to:
  /// **'Brackish'**
  String get waterSalinityBrackish;

  /// No description provided for @waterSalinityAnadromous.
  ///
  /// In en, this message translates to:
  /// **'Anadromous'**
  String get waterSalinityAnadromous;

  /// No description provided for @dietTypePeaceful.
  ///
  /// In en, this message translates to:
  /// **'Peaceful'**
  String get dietTypePeaceful;

  /// No description provided for @dietTypePredator.
  ///
  /// In en, this message translates to:
  /// **'Predator'**
  String get dietTypePredator;

  /// No description provided for @dietTypeOmnivore.
  ///
  /// In en, this message translates to:
  /// **'Omnivore'**
  String get dietTypeOmnivore;

  /// No description provided for @waterTypesRivers.
  ///
  /// In en, this message translates to:
  /// **'Rivers'**
  String get waterTypesRivers;

  /// No description provided for @waterTypesLakes.
  ///
  /// In en, this message translates to:
  /// **'Lakes'**
  String get waterTypesLakes;

  /// No description provided for @waterTypesReservoirs.
  ///
  /// In en, this message translates to:
  /// **'Reservoirs'**
  String get waterTypesReservoirs;

  /// No description provided for @waterTypesPonds.
  ///
  /// In en, this message translates to:
  /// **'Ponds'**
  String get waterTypesPonds;

  /// No description provided for @waterTypesSeas.
  ///
  /// In en, this message translates to:
  /// **'Seas'**
  String get waterTypesSeas;

  /// No description provided for @protectionLevelNone.
  ///
  /// In en, this message translates to:
  /// **'Fishing allowed'**
  String get protectionLevelNone;

  /// No description provided for @protectionLevelRegional.
  ///
  /// In en, this message translates to:
  /// **'Regional Red Book'**
  String get protectionLevelRegional;

  /// No description provided for @protectionLevelFederal.
  ///
  /// In en, this message translates to:
  /// **'Federal Red Book (fishing prohibited)'**
  String get protectionLevelFederal;

  /// No description provided for @iucnStatusLeastConcern.
  ///
  /// In en, this message translates to:
  /// **'Least Concern'**
  String get iucnStatusLeastConcern;

  /// No description provided for @iucnStatusNearThreatened.
  ///
  /// In en, this message translates to:
  /// **'Near Threatened'**
  String get iucnStatusNearThreatened;

  /// No description provided for @iucnStatusVulnerable.
  ///
  /// In en, this message translates to:
  /// **'Vulnerable'**
  String get iucnStatusVulnerable;

  /// No description provided for @iucnStatusEndangered.
  ///
  /// In en, this message translates to:
  /// **'Endangered'**
  String get iucnStatusEndangered;

  /// No description provided for @iucnStatusCriticallyEndangered.
  ///
  /// In en, this message translates to:
  /// **'Critically Endangered'**
  String get iucnStatusCriticallyEndangered;

  /// No description provided for @iucnStatusDataDeficient.
  ///
  /// In en, this message translates to:
  /// **'Data Deficient'**
  String get iucnStatusDataDeficient;

  /// No description provided for @iucnStatusNotEvaluated.
  ///
  /// In en, this message translates to:
  /// **'Not Evaluated'**
  String get iucnStatusNotEvaluated;

  /// No description provided for @feedingBehaviorAmbushPredator.
  ///
  /// In en, this message translates to:
  /// **'Ambush predator'**
  String get feedingBehaviorAmbushPredator;

  /// No description provided for @feedingBehaviorPursuitPredator.
  ///
  /// In en, this message translates to:
  /// **'Pursuit predator'**
  String get feedingBehaviorPursuitPredator;

  /// No description provided for @feedingBehaviorBottomFeeder.
  ///
  /// In en, this message translates to:
  /// **'Bottom feeder'**
  String get feedingBehaviorBottomFeeder;

  /// No description provided for @feedingBehaviorPelagicPlanktivore.
  ///
  /// In en, this message translates to:
  /// **'Pelagic planktivore'**
  String get feedingBehaviorPelagicPlanktivore;

  /// No description provided for @feedingBehaviorFilterFeeder.
  ///
  /// In en, this message translates to:
  /// **'Filter feeder'**
  String get feedingBehaviorFilterFeeder;

  /// No description provided for @feedingBehaviorGrazer.
  ///
  /// In en, this message translates to:
  /// **'Grazer'**
  String get feedingBehaviorGrazer;

  /// No description provided for @feedingBehaviorSurfaceFeeder.
  ///
  /// In en, this message translates to:
  /// **'Surface feeder'**
  String get feedingBehaviorSurfaceFeeder;

  /// No description provided for @feedingBehaviorScavenger.
  ///
  /// In en, this message translates to:
  /// **'Scavenger'**
  String get feedingBehaviorScavenger;

  /// No description provided for @activityPeriodDawn.
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get activityPeriodDawn;

  /// No description provided for @activityPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get activityPeriodDay;

  /// No description provided for @activityPeriodDusk.
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get activityPeriodDusk;

  /// No description provided for @activityPeriodNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get activityPeriodNight;

  /// No description provided for @socialBehaviorSolitary.
  ///
  /// In en, this message translates to:
  /// **'Solitary'**
  String get socialBehaviorSolitary;

  /// No description provided for @socialBehaviorPairs.
  ///
  /// In en, this message translates to:
  /// **'In pairs'**
  String get socialBehaviorPairs;

  /// No description provided for @socialBehaviorSmallGroups.
  ///
  /// In en, this message translates to:
  /// **'Small groups'**
  String get socialBehaviorSmallGroups;

  /// No description provided for @socialBehaviorSchooling.
  ///
  /// In en, this message translates to:
  /// **'Schooling'**
  String get socialBehaviorSchooling;

  /// No description provided for @socialBehaviorLargeSchools.
  ///
  /// In en, this message translates to:
  /// **'Large schools'**
  String get socialBehaviorLargeSchools;

  /// No description provided for @winterBehaviorActive.
  ///
  /// In en, this message translates to:
  /// **'Active in winter'**
  String get winterBehaviorActive;

  /// No description provided for @winterBehaviorSemiActive.
  ///
  /// In en, this message translates to:
  /// **'Semi-active (feeds occasionally)'**
  String get winterBehaviorSemiActive;

  /// No description provided for @winterBehaviorDormant.
  ///
  /// In en, this message translates to:
  /// **'Dormant'**
  String get winterBehaviorDormant;

  /// No description provided for @migrationTypeResident.
  ///
  /// In en, this message translates to:
  /// **'Resident'**
  String get migrationTypeResident;

  /// No description provided for @migrationTypePotamodromous.
  ///
  /// In en, this message translates to:
  /// **'Potamodromous'**
  String get migrationTypePotamodromous;

  /// No description provided for @migrationTypeSemiAnadromous.
  ///
  /// In en, this message translates to:
  /// **'Semi-anadromous'**
  String get migrationTypeSemiAnadromous;

  /// No description provided for @migrationTypeAnadromous.
  ///
  /// In en, this message translates to:
  /// **'Anadromous'**
  String get migrationTypeAnadromous;

  /// No description provided for @migrationTypeCatadromous.
  ///
  /// In en, this message translates to:
  /// **'Catadromous'**
  String get migrationTypeCatadromous;

  /// No description provided for @flowPreferenceStill.
  ///
  /// In en, this message translates to:
  /// **'Still water'**
  String get flowPreferenceStill;

  /// No description provided for @flowPreferenceSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow current'**
  String get flowPreferenceSlow;

  /// No description provided for @flowPreferenceModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate current'**
  String get flowPreferenceModerate;

  /// No description provided for @flowPreferenceFast.
  ///
  /// In en, this message translates to:
  /// **'Fast current'**
  String get flowPreferenceFast;

  /// No description provided for @flowPreferenceAny.
  ///
  /// In en, this message translates to:
  /// **'Any current'**
  String get flowPreferenceAny;

  /// No description provided for @oxygenDemandLow.
  ///
  /// In en, this message translates to:
  /// **'Low oxygen demand'**
  String get oxygenDemandLow;

  /// No description provided for @oxygenDemandMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium oxygen demand'**
  String get oxygenDemandMedium;

  /// No description provided for @oxygenDemandHigh.
  ///
  /// In en, this message translates to:
  /// **'High oxygen demand'**
  String get oxygenDemandHigh;

  /// No description provided for @abundanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Abundance'**
  String get abundanceLabel;

  /// No description provided for @abundanceAbundant.
  ///
  /// In en, this message translates to:
  /// **'Abundant'**
  String get abundanceAbundant;

  /// No description provided for @abundanceCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get abundanceCommon;

  /// No description provided for @abundanceLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get abundanceLocal;

  /// No description provided for @abundanceRare.
  ///
  /// In en, this message translates to:
  /// **'Rare'**
  String get abundanceRare;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyExpert.
  ///
  /// In en, this message translates to:
  /// **'Trophy / Expert'**
  String get difficultyExpert;

  /// No description provided for @lengthTypeTL.
  ///
  /// In en, this message translates to:
  /// **'Total length (TL)'**
  String get lengthTypeTL;

  /// No description provided for @lengthTypeSL.
  ///
  /// In en, this message translates to:
  /// **'Standard length (SL)'**
  String get lengthTypeSL;

  /// No description provided for @lengthTypeFL.
  ///
  /// In en, this message translates to:
  /// **'Fork length (FL)'**
  String get lengthTypeFL;

  /// Сокращённое название месяца по его номеру (1-12)
  ///
  /// In en, this message translates to:
  /// **'{month, select, 1{Jan} 2{Feb} 3{Mar} 4{Apr} 5{May} 6{Jun} 7{Jul} 8{Aug} 9{Sep} 10{Oct} 11{Nov} 12{Dec} other{}}'**
  String monthShort(String month);

  /// No description provided for @unitCm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get unitCm;

  /// No description provided for @unitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get unitKg;

  /// No description provided for @unitM.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get unitM;

  /// No description provided for @unitCelsius.
  ///
  /// In en, this message translates to:
  /// **'°C'**
  String get unitCelsius;

  /// No description provided for @unitYearsShort.
  ///
  /// In en, this message translates to:
  /// **'yrs'**
  String get unitYearsShort;

  /// No description provided for @allYearRound.
  ///
  /// In en, this message translates to:
  /// **'Year-round'**
  String get allYearRound;

  /// No description provided for @maturityAgeYears.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, one{from {years} year} other{from {years} years}}'**
  String maturityAgeYears(int years);

  /// No description provided for @trophyFromKg.
  ///
  /// In en, this message translates to:
  /// **'Trophy from {weight} kg'**
  String trophyFromKg(String weight);

  /// No description provided for @minCatchLength.
  ///
  /// In en, this message translates to:
  /// **'Min {length} cm'**
  String minCatchLength(int length);

  /// No description provided for @dailyBagLimitKg.
  ///
  /// In en, this message translates to:
  /// **'Up to {weight} kg/day'**
  String dailyBagLimitKg(String weight);

  /// No description provided for @dailyBagLimitCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Up to {count} fish/day} other{Up to {count} fish/day}}'**
  String dailyBagLimitCount(int count);

  /// No description provided for @releaseAboveKg.
  ///
  /// In en, this message translates to:
  /// **'Release over {weight} kg'**
  String releaseAboveKg(String weight);

  /// No description provided for @taxonomyTitle.
  ///
  /// In en, this message translates to:
  /// **'Taxonomy'**
  String get taxonomyTitle;

  /// No description provided for @taxonomyOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get taxonomyOrder;

  /// No description provided for @taxonomyFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get taxonomyFamily;

  /// No description provided for @taxonomyGenus.
  ///
  /// In en, this message translates to:
  /// **'Genus'**
  String get taxonomyGenus;

  /// No description provided for @fullDescription.
  ///
  /// In en, this message translates to:
  /// **'Detailed description'**
  String get fullDescription;

  /// No description provided for @identificationFeatures.
  ///
  /// In en, this message translates to:
  /// **'Key identification features'**
  String get identificationFeatures;

  /// No description provided for @safetyNote.
  ///
  /// In en, this message translates to:
  /// **'Safety warning'**
  String get safetyNote;

  /// No description provided for @conservationTitle.
  ///
  /// In en, this message translates to:
  /// **'Conservation & regulations'**
  String get conservationTitle;

  /// No description provided for @iucnStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'IUCN status'**
  String get iucnStatusLabel;

  /// No description provided for @protectionStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Protection status'**
  String get protectionStatusLabel;

  /// No description provided for @fishingForbiddenBadge.
  ///
  /// In en, this message translates to:
  /// **'Fishing prohibited'**
  String get fishingForbiddenBadge;

  /// No description provided for @minCatchSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum catch size'**
  String get minCatchSizeLabel;

  /// No description provided for @dailyBagLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily bag limit'**
  String get dailyBagLimitLabel;

  /// No description provided for @spawningBanLabel.
  ///
  /// In en, this message translates to:
  /// **'Spawning ban'**
  String get spawningBanLabel;

  /// No description provided for @catchAndReleaseLabel.
  ///
  /// In en, this message translates to:
  /// **'Catch & release'**
  String get catchAndReleaseLabel;

  /// No description provided for @officialRegulations.
  ///
  /// In en, this message translates to:
  /// **'Official fishing regulations'**
  String get officialRegulations;

  /// No description provided for @waterSalinityLabel.
  ///
  /// In en, this message translates to:
  /// **'Water salinity'**
  String get waterSalinityLabel;

  /// No description provided for @waterBodiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Water bodies'**
  String get waterBodiesLabel;

  /// No description provided for @bottomTypesLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferred bottom'**
  String get bottomTypesLabel;

  /// No description provided for @flowPreferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Current preference'**
  String get flowPreferenceLabel;

  /// No description provided for @waterTempLabel.
  ///
  /// In en, this message translates to:
  /// **'Water temperature'**
  String get waterTempLabel;

  /// No description provided for @oxygenDemandLabel.
  ///
  /// In en, this message translates to:
  /// **'Oxygen demand'**
  String get oxygenDemandLabel;

  /// No description provided for @rangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Distribution & range'**
  String get rangeTitle;

  /// No description provided for @nativeRegions.
  ///
  /// In en, this message translates to:
  /// **'Native range'**
  String get nativeRegions;

  /// No description provided for @introducedRegions.
  ///
  /// In en, this message translates to:
  /// **'Introduced range'**
  String get introducedRegions;

  /// No description provided for @verifiedRangeBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified range'**
  String get verifiedRangeBadge;

  /// No description provided for @introducedSpeciesBadge.
  ///
  /// In en, this message translates to:
  /// **'Introduced species'**
  String get introducedSpeciesBadge;

  /// No description provided for @invasiveSpeciesBadge.
  ///
  /// In en, this message translates to:
  /// **'Invasive species'**
  String get invasiveSpeciesBadge;

  /// No description provided for @habitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Behavior & habits'**
  String get habitsTitle;

  /// No description provided for @dietTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Diet type'**
  String get dietTypeLabel;

  /// No description provided for @feedingBehaviorLabel.
  ///
  /// In en, this message translates to:
  /// **'Feeding behavior'**
  String get feedingBehaviorLabel;

  /// No description provided for @activityPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Activity period'**
  String get activityPeriodLabel;

  /// No description provided for @socialBehaviorLabel.
  ///
  /// In en, this message translates to:
  /// **'Social behavior'**
  String get socialBehaviorLabel;

  /// No description provided for @winterBehaviorLabel.
  ///
  /// In en, this message translates to:
  /// **'Winter behavior'**
  String get winterBehaviorLabel;

  /// No description provided for @migrationTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Migration'**
  String get migrationTypeLabel;

  /// No description provided for @preyItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Diet / Prey'**
  String get preyItemsLabel;

  /// No description provided for @spawningTitle.
  ///
  /// In en, this message translates to:
  /// **'Spawning'**
  String get spawningTitle;

  /// No description provided for @spawningMonthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Spawning season'**
  String get spawningMonthsLabel;

  /// No description provided for @spawningTempLabel.
  ///
  /// In en, this message translates to:
  /// **'Spawning temperature'**
  String get spawningTempLabel;

  /// No description provided for @spawningSubstrateLabel.
  ///
  /// In en, this message translates to:
  /// **'Spawning substrate'**
  String get spawningSubstrateLabel;

  /// No description provided for @biologyTitle.
  ///
  /// In en, this message translates to:
  /// **'Size & biology'**
  String get biologyTitle;

  /// No description provided for @avgWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Average weight'**
  String get avgWeightLabel;

  /// No description provided for @maturityAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Maturity age'**
  String get maturityAgeLabel;

  /// No description provided for @trophyWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Trophy size'**
  String get trophyWeightLabel;

  /// No description provided for @recordWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Record weight'**
  String get recordWeightLabel;

  /// No description provided for @recordLengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Record length'**
  String get recordLengthLabel;

  /// No description provided for @anglingTitle.
  ///
  /// In en, this message translates to:
  /// **'How to catch'**
  String get anglingTitle;

  /// No description provided for @fishingMethodsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fishing methods'**
  String get fishingMethodsLabel;

  /// No description provided for @naturalBaitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Natural baits'**
  String get naturalBaitsLabel;

  /// No description provided for @artificialLuresLabel.
  ///
  /// In en, this message translates to:
  /// **'Lures'**
  String get artificialLuresLabel;

  /// No description provided for @anglingTipsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fishing tips'**
  String get anglingTipsLabel;

  /// No description provided for @proTipsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pro angler tips'**
  String get proTipsLabel;

  /// No description provided for @moreTips.
  ///
  /// In en, this message translates to:
  /// **'More tips ({count})'**
  String moreTips(int count);

  /// No description provided for @bestMonthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Best fishing months'**
  String get bestMonthsLabel;

  /// No description provided for @bestTimeOfDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Best time of day'**
  String get bestTimeOfDayLabel;

  /// No description provided for @anglingDepthLabel.
  ///
  /// In en, this message translates to:
  /// **'Fishing depth'**
  String get anglingDepthLabel;

  /// No description provided for @biteTempLabel.
  ///
  /// In en, this message translates to:
  /// **'Bite temperature'**
  String get biteTempLabel;

  /// No description provided for @fishingDifficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get fishingDifficultyLabel;

  /// No description provided for @biteCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Bite calendar'**
  String get biteCalendarTitle;

  /// No description provided for @biteActivityNone.
  ///
  /// In en, this message translates to:
  /// **'No bite'**
  String get biteActivityNone;

  /// No description provided for @biteActivityLow.
  ///
  /// In en, this message translates to:
  /// **'Slow bite'**
  String get biteActivityLow;

  /// No description provided for @biteActivityMedium.
  ///
  /// In en, this message translates to:
  /// **'Good bite'**
  String get biteActivityMedium;

  /// No description provided for @biteActivityHigh.
  ///
  /// In en, this message translates to:
  /// **'Feeding frenzy'**
  String get biteActivityHigh;

  /// No description provided for @weightCalculatorFormula.
  ///
  /// In en, this message translates to:
  /// **'Calculated using formula: {source}'**
  String weightCalculatorFormula(String source);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
