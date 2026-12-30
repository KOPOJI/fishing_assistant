// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Fishing Assistant';

  @override
  String get startupPreparing => 'Подготовка данных приложения...';

  @override
  String get startupErrorRetryTitle => 'Не удалось загрузить данные';

  @override
  String get startupErrorFatalTitle => 'Файлы приложения повреждены';

  @override
  String get startupErrorDetails => 'Подробности';

  @override
  String get startupRetry => 'Повторить';

  @override
  String get startupReinstall => 'Попробуйте переустановить приложение';

  @override
  String get failureModel => 'Ошибка инициализации модели распознавания';

  @override
  String get failureCatalog => 'Не удалось загрузить справочник рыб';

  @override
  String get failureImage =>
      'Не удалось обработать изображение. Попробуйте другое фото';

  @override
  String get failureValidation => 'Введены некорректные данные';

  @override
  String get failureInference => 'Ошибка при распознавании рыбы';

  @override
  String get failureCancelled => 'Действие отменено';

  @override
  String get failureNetwork => 'Нет подключения к интернету';

  @override
  String get failureExternalService =>
      'Сервис временно недоступен. Попробуйте позже';

  @override
  String get failureNotFound => 'Данные не найдены';

  @override
  String get failureDatabase => 'Ошибка локальной базы данных';

  @override
  String get failureFileWrite => 'Не удалось сохранить файл';

  @override
  String get nothingDetectedTitle => 'Не смогли обнаружить рыбу в кадре';

  @override
  String get nothingDetectedSubtitle => 'Попробуйте другое фото';

  @override
  String get selectCity => 'Выбрать город';

  @override
  String get readMore => 'Читать далее';

  @override
  String get collapse => 'Свернуть';

  @override
  String get errorNoInternet => 'Нет подключения к сети';

  @override
  String get errorWeatherLoad => 'Не удалось загрузить погоду';

  @override
  String get errorCityLoad => 'Не удалось загрузить данные о городе';

  @override
  String get errorCitySearch => 'Ошибка поиска городов';

  @override
  String get citySearchHint => 'Введите город или водоем...';

  @override
  String get citySearchEmpty => 'Ничего не найдено';

  @override
  String get citySearchInitial => 'Начните вводить название города';

  @override
  String get citySearchRecent => 'Недавние';

  @override
  String get filterFishHint => 'Найти вид рыбы';

  @override
  String get filterFishSearchInitial => 'Начните вводить название рыбы';

  @override
  String get specifyFishSpecies => 'Уточнить вид рыбы';

  @override
  String get searchFishHint => 'Поиск по названию или свой вариант...';

  @override
  String get fishSearchEmpty => 'Ничего не найдено';

  @override
  String saveCustomFish(String query) {
    return 'Сохранить как «$query»';
  }

  @override
  String get customFishSubtitle => 'Своё название (не из справочника)';

  @override
  String get repeat => 'Повторить';

  @override
  String get close => 'Закрыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get cancelRecognition => 'Отменить распознавание';

  @override
  String get backToHome => 'На главную';

  @override
  String get otherMatches => 'Другие совпадения';

  @override
  String get alternativeNames => 'Другие названия';

  @override
  String get shortDescription => 'Краткое описание';

  @override
  String get avgLength => 'Средняя длина';

  @override
  String get depth => 'Глубина';

  @override
  String get maxRecord => 'Макс. рекорд';

  @override
  String get lifetime => 'Срок жизни';

  @override
  String get information => 'Информация';

  @override
  String get quickStats => 'Краткая статистика';

  @override
  String get aboutFish => 'Информация о рыбе';

  @override
  String get habitatsTitle => 'Места обитания';

  @override
  String weightKg(double weight) {
    return '$weight кг';
  }

  @override
  String maxLifespanYears(int maxLifespanYears) {
    String _temp0 = intl.Intl.pluralLogic(
      maxLifespanYears,
      locale: localeName,
      other: '~$maxLifespanYears года',
      many: '~$maxLifespanYears лет',
      few: '~$maxLifespanYears года',
      one: '~$maxLifespanYears год',
    );
    return '$_temp0';
  }

  @override
  String get bitingActivityFactors => 'Факторы активности клёва';

  @override
  String get weatherConditionsNeutral =>
      'Погодные условия нейтральные — значительных отклонений от нормы нет';

  @override
  String get high => 'Высокий';

  @override
  String get middle => 'Средний';

  @override
  String get low => 'Низкий';

  @override
  String get fishingForecast => 'Прогноз клёва';

  @override
  String get successForecast => 'Прогноз успеха';

  @override
  String get recognizeFish => 'Распознать рыбу';

  @override
  String get recognizeFishSubtitle =>
      'Определите вид рыбы по фото с помощью ИИ';

  @override
  String get takePicture => 'Сделать фото';

  @override
  String get chooseFromGallery => 'Выбрать из галереи';

  @override
  String get recentScans => 'Недавние сканирования';

  @override
  String get showAll => 'Показать все';

  @override
  String get services => 'Сервисы';

  @override
  String get spawningRestrictionsTitle => 'Ограничения на ловлю';

  @override
  String get spawningRestrictionsSubtitle => 'Проверьте местные ограничения';

  @override
  String get weightCalculatorTitle => 'Калькулятор веса';

  @override
  String get weightCalculatorSubtitle => 'Взвесьте свой улов';

  @override
  String get fishSpeciesGuideTitle => 'Справочник видов рыб';

  @override
  String fishSpeciesGuideSubtitle(int count) {
    return '$count+ видов и привычек';
  }

  @override
  String get trophyBoardTitle => 'Доска трофеев';

  @override
  String get trophyBoardSubtitle => 'Мои лучшие уловы';

  @override
  String get weatherToday => 'Погода сегодня';

  @override
  String get calm => 'Штиль';

  @override
  String windSpeedMs(int speed) {
    return 'Ветер $speed м/с';
  }

  @override
  String pressureMmHg(num pressure) {
    return '$pressure мм рт.ст';
  }

  @override
  String get analyzingPhoto => 'Анализируем снимок...';

  @override
  String get moreDetails => 'Подробнее';

  @override
  String aiStillThinksIts(String fishName) {
    return 'ИИ всё равно думает, что это $fishName';
  }

  @override
  String get calculateSize => 'Рассчитать размер';

  @override
  String matchPercent(String percent) {
    return 'Совпадение $percent';
  }

  @override
  String notLikeFishPercent(String percent) {
    return 'Не похоже на рыбу ($percent)';
  }

  @override
  String get retake => 'Заново';

  @override
  String get saveCatch => 'Сохранить улов';

  @override
  String get hideOptions => 'Скрыть варианты';

  @override
  String get showMoreOptions => 'Показать еще варианты';

  @override
  String get selectTheme => 'Выбрать тему';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Темная';

  @override
  String get moonPhaseNewMoon => 'Новолуние';

  @override
  String get moonPhaseWaxingCrescent => 'Растущий серп';

  @override
  String get moonPhaseFirstQuarter => 'Первая четверть';

  @override
  String get moonPhaseWaxingGibbous => 'Растущая Луна';

  @override
  String get moonPhaseFullMoon => 'Полнолуние';

  @override
  String get moonPhaseWaningGibbous => 'Убывающая Луна';

  @override
  String get moonPhaseThirdQuarter => 'Третья четверть';

  @override
  String get moonPhaseWaningCrescent => 'Убывающий серп';

  @override
  String factorOptimalPressure(int pressure) {
    return 'Оптимальное давление ($pressure мм рт. ст.)';
  }

  @override
  String factorBadPressure(int pressure) {
    return 'Неблагоприятное давление ($pressure мм рт. ст.)';
  }

  @override
  String factorFavorableMoon(String phase) {
    return 'Благоприятная фаза луны ($phase)';
  }

  @override
  String get factorWaxingMoon => 'Растущая луна способствует клёву';

  @override
  String get factorFullMoon => 'Полнолуние снижает активность рыбы';

  @override
  String factorGoodWeather(String weather) {
    return '$weather — комфортно для клёва';
  }

  @override
  String factorBadWeather(String weather) {
    return '$weather ухудшает клёв';
  }

  @override
  String get factorModerateWind => 'Умеренный ветер обогащает воду кислородом';

  @override
  String get factorStrongWind => 'Сильный ветер мешает ловле';

  @override
  String get weatherClearSky => 'Ясно';

  @override
  String get weatherPartlyCloudy => 'Переменная облачность';

  @override
  String get weatherOvercast => 'Пасмурно';

  @override
  String get weatherFog => 'Туман';

  @override
  String get weatherDrizzle => 'Морось';

  @override
  String get weatherRain => 'Дождь';

  @override
  String get weatherSnow => 'Снег';

  @override
  String get weatherShowers => 'Ливень';

  @override
  String get weatherThunderstorm => 'Гроза';

  @override
  String get joke1Title => 'Неопознанный плавающий объект';

  @override
  String get joke1Subtitle => 'Neopoznannus Objectus';

  @override
  String get joke2Title => 'Сухопутный карась';

  @override
  String get joke2Subtitle =>
      'Karasus Sukhoputnus (возможно, это кот или лицо)';

  @override
  String get joke3Title => 'Трофейный башмак';

  @override
  String get joke3Subtitle => 'Botinkus Starus (на жареху не пойдет)';

  @override
  String get joke4Title => 'Редкий диванный окунь';

  @override
  String get joke4Subtitle => 'Divanus Relaxus (в Красной книге не значится)';

  @override
  String get joke5Title => 'Лох-несское чудовище';

  @override
  String get joke5Subtitle => 'Nessie Минималистикус (слишком мутное фото)';

  @override
  String get joke6Title => 'Береговой коряжник';

  @override
  String get joke6Subtitle =>
      'Koryaga Obyknovennaya (любимая добыча спиннингиста)';

  @override
  String get joke7Title => 'Малёк неизвестной породы';

  @override
  String get joke7Subtitle => 'Отпустите обратно в среду обитания';

  @override
  String get joke8Title => 'Русалка на минималках';

  @override
  String get joke8Subtitle => 'Homo Sapiens (чешуя не обнаружена)';

  @override
  String get joke9Title => 'Хитрая щука в маскировке';

  @override
  String get joke9Subtitle => 'Прикинулась предметом интерьера';

  @override
  String get joke10Title => 'Золотая рыбка в отпуске';

  @override
  String get joke10Subtitle => 'Желания временно не исполняются';

  @override
  String get joke11Title => 'Ихтиандры в замешательстве';

  @override
  String get joke11Subtitle =>
      'Наука здесь бессильна, попробуйте сфоткать рыбу';

  @override
  String get joke12Title => 'Секретный улов';

  @override
  String get joke12Subtitle => 'Neurosetus Сломалсяus (дайте ей еще один шанс)';

  @override
  String get joke13Title => 'Водяной домовой';

  @override
  String get joke13Subtitle =>
      'Kto-to Ne-Ryba (нейросеть напряглась, но не поняла)';

  @override
  String get joke14Title => 'Ошибка природы или камеры';

  @override
  String get joke14Subtitle => 'ИИ протер глаза, но плавников не нашел';

  @override
  String get joke15Title => 'Слишком сложный экземпляр';

  @override
  String get joke15Subtitle => 'Даже сабанеевский справочник нервно курит';

  @override
  String get joke16Title => 'Кот Шрёдингера в аквариуме';

  @override
  String get joke16Subtitle => 'То ли рыба, то ли нет — наука спорит';

  @override
  String get joke17Title => 'Сбой в матрице водоёма';

  @override
  String get joke17Subtitle => 'Похоже, вы сфоткали что-то не из воды';

  @override
  String get joke18Title => 'Экспонат из будущего';

  @override
  String get joke18Subtitle => 'Такой вид ещё не успели завезти в базу';

  @override
  String get joke19Title => 'Клюёт, но не то';

  @override
  String get joke19Subtitle => 'Проверьте наживку и ракурс съемки';

  @override
  String get joke20Title => 'Безрыбье во всей красе';

  @override
  String get joke20Subtitle => 'Зато на свежем воздухе побывали!';

  @override
  String get joke21Title => 'Почти улов';

  @override
  String get joke21Subtitle => 'Осталось найти водоём и закинуть удочку';

  @override
  String get joke22Title => 'Рыба моей мечты (нет)';

  @override
  String get joke22Subtitle => 'Jazzz Не Состоялсяus';

  @override
  String get waterSalinityFreshwater => 'Пресноводная';

  @override
  String get waterSalinityMarine => 'Морская';

  @override
  String get waterSalinityBrackish => 'Солоноватоводная';

  @override
  String get waterSalinityAnadromous => 'Проходная';

  @override
  String get dietTypePeaceful => 'Мирная';

  @override
  String get dietTypePredator => 'Хищник';

  @override
  String get dietTypeOmnivore => 'Всеядная';

  @override
  String get waterTypesRivers => 'Реки';

  @override
  String get waterTypesLakes => 'Озёра';

  @override
  String get waterTypesReservoirs => 'Водохранилища';

  @override
  String get waterTypesPonds => 'Пруды';

  @override
  String get waterTypesSeas => 'Моря';

  @override
  String get protectionLevelNone => 'Разрешена к вылову';

  @override
  String get protectionLevelRegional => 'Региональная Красная книга';

  @override
  String get protectionLevelFederal => 'Красная книга РФ (вылов запрещён)';

  @override
  String get iucnStatusLeastConcern => 'Вызывает наименьшие опасения';

  @override
  String get iucnStatusNearThreatened => 'Близок к уязвимому';

  @override
  String get iucnStatusVulnerable => 'Уязвимый';

  @override
  String get iucnStatusEndangered => 'Исчезающий';

  @override
  String get iucnStatusCriticallyEndangered => 'На грани исчезновения';

  @override
  String get iucnStatusDataDeficient => 'Недостаточно данных';

  @override
  String get iucnStatusNotEvaluated => 'Не оценивался';

  @override
  String get feedingBehaviorAmbushPredator => 'Засадный хищник';

  @override
  String get feedingBehaviorPursuitPredator => 'Активный преследователь';

  @override
  String get feedingBehaviorBottomFeeder => 'Донный собиратель';

  @override
  String get feedingBehaviorPelagicPlanktivore => 'Планктофаг в толще воды';

  @override
  String get feedingBehaviorFilterFeeder => 'Фильтратор';

  @override
  String get feedingBehaviorGrazer => 'Соскабливает обрастания';

  @override
  String get feedingBehaviorSurfaceFeeder => 'Кормится с поверхности';

  @override
  String get feedingBehaviorScavenger => 'Падальщик / собиратель';

  @override
  String get activityPeriodDawn => 'Рассвет';

  @override
  String get activityPeriodDay => 'День';

  @override
  String get activityPeriodDusk => 'Сумерки';

  @override
  String get activityPeriodNight => 'Ночь';

  @override
  String get socialBehaviorSolitary => 'Одиночка';

  @override
  String get socialBehaviorPairs => 'Парами';

  @override
  String get socialBehaviorSmallGroups => 'Малые группы';

  @override
  String get socialBehaviorSchooling => 'Стайная';

  @override
  String get socialBehaviorLargeSchools => 'Крупные косяки';

  @override
  String get winterBehaviorActive => 'Активна зимой';

  @override
  String get winterBehaviorSemiActive => 'Кормится эпизодически';

  @override
  String get winterBehaviorDormant => 'Впадает в оцепенение';

  @override
  String get migrationTypeResident => 'Оседлая';

  @override
  String get migrationTypePotamodromous => 'Речные миграции';

  @override
  String get migrationTypeSemiAnadromous => 'Полупроходная';

  @override
  String get migrationTypeAnadromous => 'Проходная';

  @override
  String get migrationTypeCatadromous => 'Катадромная';

  @override
  String get flowPreferenceStill => 'Стоячая вода';

  @override
  String get flowPreferenceSlow => 'Слабое течение';

  @override
  String get flowPreferenceModerate => 'Умеренное течение';

  @override
  String get flowPreferenceFast => 'Быстрое течение';

  @override
  String get flowPreferenceAny => 'Любое течение';

  @override
  String get oxygenDemandLow => 'Неприхотлива к кислороду';

  @override
  String get oxygenDemandMedium => 'Средние требования';

  @override
  String get oxygenDemandHigh => 'Требовательна к кислороду';

  @override
  String get abundanceLabel => 'Распространённость';

  @override
  String get abundanceAbundant => 'Многочисленна';

  @override
  String get abundanceCommon => 'Обычна';

  @override
  String get abundanceLocal => 'Локально';

  @override
  String get abundanceRare => 'Редка';

  @override
  String get difficultyEasy => 'Простая';

  @override
  String get difficultyMedium => 'Средняя';

  @override
  String get difficultyHard => 'Сложная';

  @override
  String get difficultyExpert => 'Трофейная';

  @override
  String get lengthTypeTL => 'Полная длина (до конца хвоста)';

  @override
  String get lengthTypeSL => 'Стандартная длина (без хвоста)';

  @override
  String get lengthTypeFL => 'До развилки хвоста';

  @override
  String monthShort(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'янв',
      '2': 'фев',
      '3': 'мар',
      '4': 'апр',
      '5': 'май',
      '6': 'июн',
      '7': 'июл',
      '8': 'авг',
      '9': 'сен',
      '10': 'окт',
      '11': 'ноя',
      '12': 'дек',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get unitCm => 'см';

  @override
  String get unitKg => 'кг';

  @override
  String get unitM => 'м';

  @override
  String get unitCelsius => '°C';

  @override
  String get unitYearsShort => 'лет';

  @override
  String get allYearRound => 'Круглый год';

  @override
  String maturityAgeYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'с $years лет',
      many: 'с $years лет',
      few: 'с $years лет',
      one: 'с $years года',
    );
    return '$_temp0';
  }

  @override
  String trophyFromKg(String weight) {
    return 'Трофей от $weight кг';
  }

  @override
  String minCatchLength(int length) {
    return 'От $length см';
  }

  @override
  String dailyBagLimitKg(String weight) {
    return 'До $weight кг/сут';
  }

  @override
  String dailyBagLimitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До $count шт./сут',
      many: 'До $count шт./сут',
      few: 'До $count шт./сут',
      one: 'До $count шт./сут',
    );
    return '$_temp0';
  }

  @override
  String releaseAboveKg(String weight) {
    return 'Отпускать крупнее $weight кг';
  }

  @override
  String get taxonomyTitle => 'Классификация';

  @override
  String get taxonomyOrder => 'Отряд';

  @override
  String get taxonomyFamily => 'Семейство';

  @override
  String get taxonomyGenus => 'Род';

  @override
  String get fullDescription => 'Подробное описание';

  @override
  String get identificationFeatures => 'Отличительные признаки';

  @override
  String get safetyNote => 'Осторожно';

  @override
  String get conservationTitle => 'Охрана и правила вылова';

  @override
  String get iucnStatusLabel => 'Статус МСОП';

  @override
  String get protectionStatusLabel => 'Охранный статус';

  @override
  String get fishingForbiddenBadge => 'Вылов запрещён';

  @override
  String get minCatchSizeLabel => 'Мин. размер вылова';

  @override
  String get dailyBagLimitLabel => 'Суточная норма';

  @override
  String get spawningBanLabel => 'Нерестовый запрет';

  @override
  String get catchAndReleaseLabel => 'Принцип «поймал — отпусти»';

  @override
  String get officialRegulations => 'Официальные правила рыболовства';

  @override
  String get waterSalinityLabel => 'Тип воды';

  @override
  String get waterBodiesLabel => 'Водоёмы';

  @override
  String get bottomTypesLabel => 'Предпочитаемое дно';

  @override
  String get flowPreferenceLabel => 'Течение';

  @override
  String get waterTempLabel => 'Температура воды';

  @override
  String get oxygenDemandLabel => 'Требовательность к кислороду';

  @override
  String get rangeTitle => 'Ареал обитания';

  @override
  String get nativeRegions => 'Естественный ареал';

  @override
  String get introducedRegions => 'Интродуцирован (завезён)';

  @override
  String get verifiedRangeBadge => 'Проверенный ареал';

  @override
  String get introducedSpeciesBadge => 'Завезённый вид';

  @override
  String get invasiveSpeciesBadge => 'Инвазивный вид';

  @override
  String get habitsTitle => 'Образ жизни и повадки';

  @override
  String get dietTypeLabel => 'Тип питания';

  @override
  String get feedingBehaviorLabel => 'Способ охоты / питания';

  @override
  String get activityPeriodLabel => 'Время активности';

  @override
  String get socialBehaviorLabel => 'Образ жизни';

  @override
  String get winterBehaviorLabel => 'Зимовка';

  @override
  String get migrationTypeLabel => 'Миграции';

  @override
  String get preyItemsLabel => 'Рацион';

  @override
  String get spawningTitle => 'Нерест';

  @override
  String get spawningMonthsLabel => 'Период нереста';

  @override
  String get spawningTempLabel => 'Температура нереста';

  @override
  String get spawningSubstrateLabel => 'Нерестовый субстрат';

  @override
  String get biologyTitle => 'Размеры и биология';

  @override
  String get avgWeightLabel => 'Средний вес';

  @override
  String get maturityAgeLabel => 'Половозрелость';

  @override
  String get trophyWeightLabel => 'Трофейный экземпляр';

  @override
  String get recordWeightLabel => 'Рекорд веса';

  @override
  String get recordLengthLabel => 'Рекорд длины';

  @override
  String get anglingTitle => 'Как ловить';

  @override
  String get fishingMethodsLabel => 'Способы ловли';

  @override
  String get naturalBaitsLabel => 'Наживки';

  @override
  String get artificialLuresLabel => 'Приманки';

  @override
  String get anglingTipsLabel => 'Советы по ловле';

  @override
  String get proTipsLabel => 'Советы опытных рыбаков';

  @override
  String moreTips(int count) {
    return 'Больше советов ($count)';
  }

  @override
  String get bestMonthsLabel => 'Лучшие месяцы для клёва';

  @override
  String get bestTimeOfDayLabel => 'Лучшее время суток';

  @override
  String get anglingDepthLabel => 'Глубина ловли';

  @override
  String get biteTempLabel => 'Температура клёва';

  @override
  String get fishingDifficultyLabel => 'Сложность ловли';

  @override
  String get biteCalendarTitle => 'Календарь клёва';

  @override
  String get biteActivityNone => 'Не клюёт';

  @override
  String get biteActivityLow => 'Слабый клёв';

  @override
  String get biteActivityMedium => 'Хороший клёв';

  @override
  String get biteActivityHigh => 'Жор';

  @override
  String weightCalculatorFormula(String source) {
    return 'Расчёт по формуле: $source';
  }
}
