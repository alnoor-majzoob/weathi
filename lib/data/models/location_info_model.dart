class LocationInfoModel {
  final String? name;
  final String? country;
  final String? id;
  final double? lat;
  final double? lon;

  LocationInfoModel({
    this.name,
    this.country,
    this.id,
    this.lat,
    this.lon,
  });

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};

    if (name != null) {
      result.addAll({'name': name});
    }
    if (id != null) {
      result.addAll({'id': id});
    }
    if (lat != null) {
      result.addAll({'lat': lat});
    }
    result.addAll({'lon': lon});
    if (country != null) {
      result.addAll({"country": country});
    }

    return result;
  }

  factory LocationInfoModel.fromJson(Map<String, dynamic> map,
      {bool fromApi = false}) {
    if (fromApi) {
      return LocationInfoModel(
        name: map['name'],
        id: map['id'].toString(),
        country: map['country'] ?? '',
      );
    }

    return LocationInfoModel(
      name: map['name'],
      id: map['id'].toString(),
      lat: map['lat']?.toDouble(),
      lon: map['lon']?.toDouble(),
      country: map['country'] ?? '',
    );
  }
}
