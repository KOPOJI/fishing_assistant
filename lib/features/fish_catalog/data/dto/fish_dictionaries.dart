/// Справочники для расшифровки кодов из БД в UI-подписи.
class FishDictionaries {
  const FishDictionaries._();

  static const waterSalinity = <String, String>{
    'freshwater': 'Пресноводная',
    'marine': 'Морская',
    'brackish': 'Солоноватоводная',
    'anadromous': 'Проходная',
  };

  static const dietType = <String, String>{
    'peaceful': 'Мирная',
    'predator': 'Хищник',
    'omnivore': 'Всеядная',
  };

  static const waterTypes = <String, String>{
    'rivers': 'Реки',
    'lakes': 'Озёра',
    'reservoirs': 'Водохранилища',
    'ponds': 'Пруды',
    'seas': 'Моря',
  };

  static const protectionLevel = <String, String>{
    'none': 'Разрешена к вылову',
    'regional': 'Региональная Красная книга',
    'federal': 'Красная книга РФ (вылов запрещён)',
  };

  /// Статус МСОП (бейдж «Least Concern» на макете)
  static const iucnStatus = <String, String>{
    'LC': 'Вызывает наименьшие опасения',
    'NT': 'Близок к уязвимому',
    'VU': 'Уязвимый',
    'EN': 'Исчезающий',
    'CR': 'На грани исчезновения',
    'DD': 'Недостаточно данных',
    'NE': 'Не оценивался',
  };

  /// Habits → Feeding
  static const feedingBehavior = <String, String>{
    'ambush_predator': 'Засадный хищник',
    'pursuit_predator': 'Активный преследователь',
    'bottom_feeder': 'Донный собиратель',
    'pelagic_planktivore': 'Планктофаг в толще воды',
    'filter_feeder': 'Фильтратор',
    'grazer': 'Соскабливает обрастания',
    'surface_feeder': 'Кормится с поверхности',
    'scavenger': 'Падальщик / собиратель',
  };

  /// Habits → Active
  static const activityPeriod = <String, String>{
    'dawn': 'Рассвет',
    'day': 'День',
    'dusk': 'Сумерки',
    'night': 'Ночь',
  };

  /// Habits → Behavior
  static const socialBehavior = <String, String>{
    'solitary': 'Одиночка',
    'pairs': 'Парами',
    'small_groups': 'Малые группы',
    'schooling': 'Стайная',
    'large_schools': 'Крупные косяки',
  };

  static const winterBehavior = <String, String>{
    'active': 'Активна зимой',
    'semi_active': 'Кормится эпизодически',
    'dormant': 'Впадает в оцепенение',
  };

  static const migrationType = <String, String>{
    'resident': 'Оседлая',
    'potamodromous': 'Речные миграции',
    'semi_anadromous': 'Полупроходная',
    'anadromous': 'Проходная',
    'catadromous': 'Катадромная',
  };

  static const flowPreference = <String, String>{
    'still': 'Стоячая вода',
    'slow': 'Слабое течение',
    'moderate': 'Умеренное течение',
    'fast': 'Быстрое течение',
    'any': 'Любое течение',
  };

  static const oxygenDemand = <String, String>{
    'low': 'Неприхотлива к кислороду',
    'medium': 'Средние требования',
    'high': 'Требовательна к кислороду',
  };

  /// Бейджи в списке регионов
  static const abundance = <String, String>{
    'abundant': 'Многочисленна',
    'common': 'Обычна',
    'local': 'Локально',
    'rare': 'Редка',
  };

  static const difficulty = <String, String>{
    'easy': 'Простая',
    'medium': 'Средняя',
    'hard': 'Сложная',
    'expert': 'Трофейная',
  };
}