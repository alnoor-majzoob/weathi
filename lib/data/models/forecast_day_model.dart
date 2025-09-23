import 'day_model.dart';
import 'astro_model.dart';
import 'hour_model.dart';

class ForecastDayModel {
  final String date;
  final DayModel day;
  final AstroModel astro;
  final List<HourModel> hour;

  ForecastDayModel({
    required this.date,
    required this.day,
    required this.astro,
    required this.hour,
  });

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) => ForecastDayModel(
        date: json["date"],
        day: DayModel.fromJson(json["day"]),
        astro: AstroModel.fromJson(json["astro"]),
        hour: List<HourModel>.from(json["hour"].map((x) => HourModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "day": day.toJson(),
        "astro": astro.toJson(),
        "hour": hour.map((x) => x.toJson()).toList(),
      };
}
