// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'today_weather_dto.dart';

class TodayWeatherDtoMapper extends ClassMapperBase<TodayWeatherDto> {
  TodayWeatherDtoMapper._();

  static TodayWeatherDtoMapper? _instance;
  static TodayWeatherDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TodayWeatherDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TodayWeatherDto';

  static DateTime _$time(TodayWeatherDto v) => v.time;
  static const Field<TodayWeatherDto, DateTime> _f$time = Field('time', _$time);
  static double _$temperature(TodayWeatherDto v) => v.temperature;
  static const Field<TodayWeatherDto, double> _f$temperature = Field(
    'temperature',
    _$temperature,
    key: r'temperature_2m',
  );
  static int _$humidity(TodayWeatherDto v) => v.humidity;
  static const Field<TodayWeatherDto, int> _f$humidity = Field(
    'humidity',
    _$humidity,
    key: r'relative_humidity_2m',
  );
  static String _$sunrise(TodayWeatherDto v) => v.sunrise;
  static const Field<TodayWeatherDto, String> _f$sunrise = Field(
    'sunrise',
    _$sunrise,
  );
  static String _$sunset(TodayWeatherDto v) => v.sunset;
  static const Field<TodayWeatherDto, String> _f$sunset = Field(
    'sunset',
    _$sunset,
  );
  static double _$surfacePressure(TodayWeatherDto v) => v.surfacePressure;
  static const Field<TodayWeatherDto, double> _f$surfacePressure = Field(
    'surfacePressure',
    _$surfacePressure,
    key: r'surface_pressure',
  );
  static int _$weatherCode(TodayWeatherDto v) => v.weatherCode;
  static const Field<TodayWeatherDto, int> _f$weatherCode = Field(
    'weatherCode',
    _$weatherCode,
    key: r'weather_code',
  );
  static double _$windSpeed(TodayWeatherDto v) => v.windSpeed;
  static const Field<TodayWeatherDto, double> _f$windSpeed = Field(
    'windSpeed',
    _$windSpeed,
    key: r'wind_speed_10m',
  );

  @override
  final MappableFields<TodayWeatherDto> fields = const {
    #time: _f$time,
    #temperature: _f$temperature,
    #humidity: _f$humidity,
    #sunrise: _f$sunrise,
    #sunset: _f$sunset,
    #surfacePressure: _f$surfacePressure,
    #weatherCode: _f$weatherCode,
    #windSpeed: _f$windSpeed,
  };

  static TodayWeatherDto _instantiate(DecodingData data) {
    return TodayWeatherDto(
      time: data.dec(_f$time),
      temperature: data.dec(_f$temperature),
      humidity: data.dec(_f$humidity),
      sunrise: data.dec(_f$sunrise),
      sunset: data.dec(_f$sunset),
      surfacePressure: data.dec(_f$surfacePressure),
      weatherCode: data.dec(_f$weatherCode),
      windSpeed: data.dec(_f$windSpeed),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TodayWeatherDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TodayWeatherDto>(map);
  }

  static TodayWeatherDto fromJson(String json) {
    return ensureInitialized().decodeJson<TodayWeatherDto>(json);
  }
}

mixin TodayWeatherDtoMappable {
  String toJson() {
    return TodayWeatherDtoMapper.ensureInitialized()
        .encodeJson<TodayWeatherDto>(this as TodayWeatherDto);
  }

  Map<String, dynamic> toMap() {
    return TodayWeatherDtoMapper.ensureInitialized().encodeMap<TodayWeatherDto>(
      this as TodayWeatherDto,
    );
  }

  TodayWeatherDtoCopyWith<TodayWeatherDto, TodayWeatherDto, TodayWeatherDto>
  get copyWith =>
      _TodayWeatherDtoCopyWithImpl<TodayWeatherDto, TodayWeatherDto>(
        this as TodayWeatherDto,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TodayWeatherDtoMapper.ensureInitialized().stringifyValue(
      this as TodayWeatherDto,
    );
  }

  @override
  bool operator ==(Object other) {
    return TodayWeatherDtoMapper.ensureInitialized().equalsValue(
      this as TodayWeatherDto,
      other,
    );
  }

  @override
  int get hashCode {
    return TodayWeatherDtoMapper.ensureInitialized().hashValue(
      this as TodayWeatherDto,
    );
  }
}

extension TodayWeatherDtoValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TodayWeatherDto, $Out> {
  TodayWeatherDtoCopyWith<$R, TodayWeatherDto, $Out> get $asTodayWeatherDto =>
      $base.as((v, t, t2) => _TodayWeatherDtoCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TodayWeatherDtoCopyWith<$R, $In extends TodayWeatherDto, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? time,
    double? temperature,
    int? humidity,
    String? sunrise,
    String? sunset,
    double? surfacePressure,
    int? weatherCode,
    double? windSpeed,
  });
  TodayWeatherDtoCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TodayWeatherDtoCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TodayWeatherDto, $Out>
    implements TodayWeatherDtoCopyWith<$R, TodayWeatherDto, $Out> {
  _TodayWeatherDtoCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TodayWeatherDto> $mapper =
      TodayWeatherDtoMapper.ensureInitialized();
  @override
  $R call({
    DateTime? time,
    double? temperature,
    int? humidity,
    String? sunrise,
    String? sunset,
    double? surfacePressure,
    int? weatherCode,
    double? windSpeed,
  }) => $apply(
    FieldCopyWithData({
      if (time != null) #time: time,
      if (temperature != null) #temperature: temperature,
      if (humidity != null) #humidity: humidity,
      if (sunrise != null) #sunrise: sunrise,
      if (sunset != null) #sunset: sunset,
      if (surfacePressure != null) #surfacePressure: surfacePressure,
      if (weatherCode != null) #weatherCode: weatherCode,
      if (windSpeed != null) #windSpeed: windSpeed,
    }),
  );
  @override
  TodayWeatherDto $make(CopyWithData data) => TodayWeatherDto(
    time: data.get(#time, or: $value.time),
    temperature: data.get(#temperature, or: $value.temperature),
    humidity: data.get(#humidity, or: $value.humidity),
    sunrise: data.get(#sunrise, or: $value.sunrise),
    sunset: data.get(#sunset, or: $value.sunset),
    surfacePressure: data.get(#surfacePressure, or: $value.surfacePressure),
    weatherCode: data.get(#weatherCode, or: $value.weatherCode),
    windSpeed: data.get(#windSpeed, or: $value.windSpeed),
  );

  @override
  TodayWeatherDtoCopyWith<$R2, TodayWeatherDto, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TodayWeatherDtoCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

