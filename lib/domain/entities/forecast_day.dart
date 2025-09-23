import 'package:weathi/domain/entities/weather_data.dart';

class ForecastDay {
  final String date;
  final double maxTemp;
  final double minTemp;
  final Condition condition;
  final String sunrise;
  final String sunset;
  final String moonrise;
  final String moonset;
  final int uv;
  final List<Hourly> hourly;

  ForecastDay({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.sunrise,
    required this.sunset,
    required this.moonrise,
    required this.moonset,
    required this.uv,
    required this.hourly,
  });

  Hourly get currentHour => hourly.where((e) {
        return DateTime.parse(e.time).hour == DateTime.now().hour;
      }).first;
}

class Hourly {
  final String time;
  final double temp;
  final String windDir;
  final double windSpeed;
  final double humidity;
  final Condition condition;

  Hourly({
    required this.time,
    required this.temp,
    required this.windDir,
    required this.windSpeed,
    required this.humidity,
    required this.condition,
  });
}
