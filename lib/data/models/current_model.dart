import 'condition_model.dart';

class CurrentModel {
  final String lastUpdated;
  final double tempC;
  final double tempF;
  final int isDay;
  final ConditionModel condition;
  final double windKph;
  final String windDir;
  final int humidity;
  final double feelslikeC;
  final double uv;

  CurrentModel({
    required this.lastUpdated,
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
    required this.windKph,
    required this.windDir,
    required this.humidity,
    required this.feelslikeC,
    required this.uv,
  });

  factory CurrentModel.fromJson(Map<String, dynamic> json) => CurrentModel(
        lastUpdated: json["last_updated"],
        tempC: (json["temp_c"] as num).toDouble(),
        tempF: (json["temp_f"] as num).toDouble(),
        isDay: json["is_day"],
        condition: ConditionModel.fromJson(json["condition"]),
        windKph: (json["wind_kph"] as num).toDouble(),
        windDir: json['wind_dir'],
        humidity: json["humidity"],
        feelslikeC: (json["feelslike_c"] as num).toDouble(),
        uv: (json["uv"] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "last_updated": lastUpdated,
        "temp_c": tempC,
        "temp_f": tempF,
        "is_day": isDay,
        "condition": condition.toJson(),
        "wind_kph": windKph,
        "wind_dir": windDir,
        "humidity": humidity,
        "feelslike_c": feelslikeC,
        "uv": uv,
      };
}
