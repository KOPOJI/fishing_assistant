import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/city.dart';

part 'city_dto.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
final class CityDto with CityDtoMappable {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final double? elevation;
  final int? countryId;
  final String countryCode;
  final int? population;
  final String timezone;
  final String? admin1;

  const CityDto({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.elevation,
    required this.countryId,
    required this.countryCode,
    required this.population,
    required this.timezone,
    this.admin1,
  });

  factory CityDto.fromEntity(City entity) => CityDto(
    id: entity.id,
    name: entity.name,
    latitude: entity.latitude,
    longitude: entity.longitude,
    elevation: entity.elevation,
    countryId: entity.countryId,
    countryCode: entity.countryCode,
    population: entity.population,
    timezone: entity.timezone,
    admin1: entity.admin1,
  );

  factory CityDto.fromJson(String json) => CityDtoMapper.fromJson(json);
  factory CityDto.fromMap(Map<String, dynamic> map) =>
      CityDtoMapper.fromMap(map);

  City toEntity() => City(
    id: id,
    name: name,
    latitude: latitude,
    longitude: longitude,
    elevation: elevation ?? 0,
    countryId: countryId ?? 0,
    countryCode: countryCode,
    population: population ?? 0,
    timezone: timezone,
    admin1: admin1,
  );
}
