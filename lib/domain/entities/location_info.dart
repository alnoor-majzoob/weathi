import 'dart:ui';

class LocationInfo {
  final City? city;
  final Offset? coordinate;

  LocationInfo._(this.city, this.coordinate);

  LocationInfo.city(this.city) : coordinate = null;
  LocationInfo.coordinate(this.coordinate) : city = null;
  LocationInfo.ip()
      : city = null,
        coordinate = null;
}

class City {
  final String id;
  final String name;
  final String country;

  City({
    required this.id,
    required this.name,
    required this.country,
  });
}
