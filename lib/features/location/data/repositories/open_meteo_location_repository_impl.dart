import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/core/settings/app_settings_controller.dart';
import 'package:fishing_assistant/features/location/data/dto/city_dto.dart';
import 'package:fishing_assistant/features/location/domain/entities/city.dart';
import 'package:fishing_assistant/features/location/domain/repositories/location_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class OpenMeteoLocationRepositoryImpl implements LocationRepository {
  final Dio _dio;
  final SharedPreferencesWithCache _prefs;
  final AppSettingsController _settings;

  OpenMeteoLocationRepositoryImpl(this._dio, this._prefs, this._settings);

  String get _lang => _settings.locale.languageCode;

  static const _recentCitiesKey = 'recent_cities_list';
  static const _maxRecentCities = 10;

  /// Кэш поисковой выдачи в оперативной памяти на время сессии
  final Map<String, List<City>> _memorySearchCache = {};

  @override
  Future<Result<City>> loadCityInfo(int id) async {
    final lang = _lang;
    final cacheKey = 'city_cache_${lang}_$id';
    final cachedJson = _prefs.getString(cacheKey);

    if (cachedJson != null) {
      try {
        return SuccessResult(CityDto.fromJson(cachedJson).toEntity());
      } catch (_) {
        await _prefs.remove(cacheKey);
      }
    }

    try {
      final response = await _dio.get(
        'https://geocoding-api.open-meteo.com/v1/get',
        queryParameters: {'id': id, 'language': lang},
      );

      final rawData = response.data is String
          ? jsonDecode(response.data as String) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      final dto = CityDto.fromMap({...rawData, 'id': id});
      await _prefs.setString(cacheKey, dto.toJson());

      return SuccessResult(dto.toEntity());
    } on DioException {
      return const FailureResult(NetworkError('Network is unreachable'));
    } catch (_) {
      return const FailureResult(ExternalServiceError('Cannot load city data'));
    }
  }

  @override
  Future<Result<List<City>>> searchCities(String search) async {
    final lang = _lang;
    final normalizedQuery = search.trim().toLowerCase();
    if (normalizedQuery.length < 2) {
      return const SuccessResult([]);
    }

    final memoryKey = '${lang}_$normalizedQuery';

    // 1. Проверяем быстрый кэш в оперативной памяти
    final memoryHit = _memorySearchCache[memoryKey];
    if (memoryHit != null) {
      return SuccessResult(memoryHit);
    }

    try {
      final response = await _dio.get(
        'https://geocoding-api.open-meteo.com/v1/search',
        queryParameters: {
          'name': search.trim(),
          'count': 10,
          'language': lang,
          'format': 'json',
        },
      );

      final rawData = response.data is String
          ? jsonDecode(response.data as String) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      final results = rawData['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) {
        _memorySearchCache[memoryKey] = const [];
        return const SuccessResult([]);
      }

      final cities = <City>[];
      for (final item in results) {
        final dto = CityDto.fromMap(item as Map<String, dynamic>);
        // Прогреваем кэш конкретного города: при клике loadCityInfo(id) не пойдет в сеть
        await _prefs.setString('city_cache_${lang}_${dto.id}', dto.toJson());
        cities.add(dto.toEntity());
      }

      _memorySearchCache[memoryKey] = cities;
      return SuccessResult(cities);
    } on DioException {
      return const FailureResult(NetworkError('Network is unreachable'));
    } catch (_) {
      return const FailureResult(
        ExternalServiceError('Cannot load the cities'),
      );
    }
  }

  @override
  List<City> getRecentCities() {
    final rawList = _prefs.getStringList(_recentCitiesKey);
    if (rawList == null || rawList.isEmpty) return const [];

    final cities = <City>[];
    for (final jsonStr in rawList) {
      try {
        cities.add(CityDto.fromJson(jsonStr).toEntity());
      } catch (_) {
        // Пропускаем поврежденную запись, если модель менялась
      }
    }
    return cities;
  }

  @override
  Future<void> saveRecentCity(City city) async {
    final lang = _lang;
    final current = getRecentCities();

    // Убираем дубликат, если город уже был в списке, и ставим его на первое место
    final updated = [
      city,
      ...current.where((item) => item.id != city.id),
    ].take(_maxRecentCities).toList();

    await _persistRecentList(updated);

    // Заодно гарантируем, что город лежит в одиночном кэше
    final dto = CityDto.fromEntity(city);
    await _prefs.setString('city_cache_${lang}_${city.id}', dto.toJson());
  }

  @override
  Future<void> removeRecentCity(int id) async {
    final updated = getRecentCities().where((item) => item.id != id).toList();
    await _persistRecentList(updated);
  }

  Future<void> _persistRecentList(List<City> cities) async {
    final encoded = cities.map((c) => CityDto.fromEntity(c).toJson()).toList();
    await _prefs.setStringList(_recentCitiesKey, encoded);
  }
}
