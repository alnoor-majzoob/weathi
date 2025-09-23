import 'package:weathi/domain/entities/forecast_day.dart';
import 'package:weathi/presentation/util/exts.dart';

class ForecastData {
  final String name;
  final String lastUpdate;
  final List<ForecastDay> days;

  ForecastData({
    required this.name,
    required this.lastUpdate,
    required this.days,
  });

  List<Hourly> get hours {
    final currentDays = days.where((e) {
      final date = DateTime.parse(e.date);

      return date.isToday;
    });

    if (currentDays.isEmpty) {
      return [];
    }

    final now = DateTime.now();
    return currentDays.first.hourly.where((e) {
      final date = DateTime.parse(e.time);

      return date.hour >= now.hour;
    }).toList();
  }

  List<ForecastDay> get forecastDays {
    final now = DateTime.now();

    return days.where((e) {
      final date = DateTime.parse(e.date);

      return date.isToday || date.isAfter(now);
    }).toList();
  }
}
