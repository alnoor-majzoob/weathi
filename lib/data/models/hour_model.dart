import 'condition_model.dart';

class HourModel {
  final String time;
  final double tempC;
  final String windDir;
  final double windSpeed;
  final double humidity;
  final ConditionModel condition;

  HourModel({
    required this.time,
    required this.tempC,
    required this.windDir,
    required this.windSpeed,
    required this.humidity,
    required this.condition,
  });

  factory HourModel.fromJson(Map<String, dynamic> json) => HourModel(
        time: json["time"],
        tempC: (json["temp_c"] as num).toDouble(),
        humidity: (json["humidity"] as num).toDouble(),
        windDir: (json["wind_dir"] as String),
        windSpeed: (json["wind_kph"] as num).toDouble(),
        condition: ConditionModel.fromJson(json["condition"]),
      );

  Map<String, dynamic> toJson() => {
        "time": time,
        "temp_c": tempC,
        "humidity": humidity,
        "wind_dir": windDir,
        "wind_kph": windSpeed,
        "condition": condition.toJson(),
      };
}
