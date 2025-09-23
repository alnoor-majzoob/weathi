class WeatherData {
  final String city;
  final double tempC;
  final Condition condition;
  final double windKph;
  final String widDir;
  final int humidity;
  final double feelslikeC;
  final double uv;

  WeatherData({
    required this.city,
    required this.tempC,
    required this.condition,
    required this.windKph,
    required this.widDir,
    required this.humidity,
    required this.feelslikeC,
    required this.uv,
  });
}

class Condition {
  final String text;
  final int code;

  Condition({
    required this.text,
    required this.code,
  });
}
