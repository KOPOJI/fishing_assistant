// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'city_dto.dart';

class CityDtoMapper extends ClassMapperBase<CityDto> {
  CityDtoMapper._();

  static CityDtoMapper? _instance;
  static CityDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CityDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CityDto';

  static int _$id(CityDto v) => v.id;
  static const Field<CityDto, int> _f$id = Field('id', _$id);
  static String _$name(CityDto v) => v.name;
  static const Field<CityDto, String> _f$name = Field('name', _$name);
  static double _$latitude(CityDto v) => v.latitude;
  static const Field<CityDto, double> _f$latitude = Field(
    'latitude',
    _$latitude,
  );
  static double _$longitude(CityDto v) => v.longitude;
  static const Field<CityDto, double> _f$longitude = Field(
    'longitude',
    _$longitude,
  );
  static double? _$elevation(CityDto v) => v.elevation;
  static const Field<CityDto, double> _f$elevation = Field(
    'elevation',
    _$elevation,
  );
  static int? _$countryId(CityDto v) => v.countryId;
  static const Field<CityDto, int> _f$countryId = Field(
    'countryId',
    _$countryId,
    key: r'country_id',
  );
  static String _$countryCode(CityDto v) => v.countryCode;
  static const Field<CityDto, String> _f$countryCode = Field(
    'countryCode',
    _$countryCode,
    key: r'country_code',
  );
  static int? _$population(CityDto v) => v.population;
  static const Field<CityDto, int> _f$population = Field(
    'population',
    _$population,
  );
  static String _$timezone(CityDto v) => v.timezone;
  static const Field<CityDto, String> _f$timezone = Field(
    'timezone',
    _$timezone,
  );
  static String? _$admin1(CityDto v) => v.admin1;
  static const Field<CityDto, String> _f$admin1 = Field(
    'admin1',
    _$admin1,
    opt: true,
  );

  @override
  final MappableFields<CityDto> fields = const {
    #id: _f$id,
    #name: _f$name,
    #latitude: _f$latitude,
    #longitude: _f$longitude,
    #elevation: _f$elevation,
    #countryId: _f$countryId,
    #countryCode: _f$countryCode,
    #population: _f$population,
    #timezone: _f$timezone,
    #admin1: _f$admin1,
  };

  static CityDto _instantiate(DecodingData data) {
    return CityDto(
      id: data.dec(_f$id),
      name: data.dec(_f$name),
      latitude: data.dec(_f$latitude),
      longitude: data.dec(_f$longitude),
      elevation: data.dec(_f$elevation),
      countryId: data.dec(_f$countryId),
      countryCode: data.dec(_f$countryCode),
      population: data.dec(_f$population),
      timezone: data.dec(_f$timezone),
      admin1: data.dec(_f$admin1),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static CityDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CityDto>(map);
  }

  static CityDto fromJson(String json) {
    return ensureInitialized().decodeJson<CityDto>(json);
  }
}

mixin CityDtoMappable {
  String toJson() {
    return CityDtoMapper.ensureInitialized().encodeJson<CityDto>(
      this as CityDto,
    );
  }

  Map<String, dynamic> toMap() {
    return CityDtoMapper.ensureInitialized().encodeMap<CityDto>(
      this as CityDto,
    );
  }

  CityDtoCopyWith<CityDto, CityDto, CityDto> get copyWith =>
      _CityDtoCopyWithImpl<CityDto, CityDto>(
        this as CityDto,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return CityDtoMapper.ensureInitialized().stringifyValue(this as CityDto);
  }

  @override
  bool operator ==(Object other) {
    return CityDtoMapper.ensureInitialized().equalsValue(
      this as CityDto,
      other,
    );
  }

  @override
  int get hashCode {
    return CityDtoMapper.ensureInitialized().hashValue(this as CityDto);
  }
}

extension CityDtoValueCopy<$R, $Out> on ObjectCopyWith<$R, CityDto, $Out> {
  CityDtoCopyWith<$R, CityDto, $Out> get $asCityDto =>
      $base.as((v, t, t2) => _CityDtoCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CityDtoCopyWith<$R, $In extends CityDto, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? id,
    String? name,
    double? latitude,
    double? longitude,
    double? elevation,
    int? countryId,
    String? countryCode,
    int? population,
    String? timezone,
    String? admin1,
  });
  CityDtoCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CityDtoCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CityDto, $Out>
    implements CityDtoCopyWith<$R, CityDto, $Out> {
  _CityDtoCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CityDto> $mapper =
      CityDtoMapper.ensureInitialized();
  @override
  $R call({
    int? id,
    String? name,
    double? latitude,
    double? longitude,
    Object? elevation = $none,
    Object? countryId = $none,
    String? countryCode,
    Object? population = $none,
    String? timezone,
    Object? admin1 = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (name != null) #name: name,
      if (latitude != null) #latitude: latitude,
      if (longitude != null) #longitude: longitude,
      if (elevation != $none) #elevation: elevation,
      if (countryId != $none) #countryId: countryId,
      if (countryCode != null) #countryCode: countryCode,
      if (population != $none) #population: population,
      if (timezone != null) #timezone: timezone,
      if (admin1 != $none) #admin1: admin1,
    }),
  );
  @override
  CityDto $make(CopyWithData data) => CityDto(
    id: data.get(#id, or: $value.id),
    name: data.get(#name, or: $value.name),
    latitude: data.get(#latitude, or: $value.latitude),
    longitude: data.get(#longitude, or: $value.longitude),
    elevation: data.get(#elevation, or: $value.elevation),
    countryId: data.get(#countryId, or: $value.countryId),
    countryCode: data.get(#countryCode, or: $value.countryCode),
    population: data.get(#population, or: $value.population),
    timezone: data.get(#timezone, or: $value.timezone),
    admin1: data.get(#admin1, or: $value.admin1),
  );

  @override
  CityDtoCopyWith<$R2, CityDto, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _CityDtoCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

