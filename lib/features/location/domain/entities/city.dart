final class City {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final double elevation;
  final int countryId;
  final String countryCode;
  final int population;
  final String timezone;
  final String? admin1;

  const City({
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
}
