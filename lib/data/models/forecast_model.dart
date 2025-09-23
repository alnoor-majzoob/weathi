import 'forecast_day_model.dart';

class ForecastModel {
  final List<ForecastDayModel> forecastday;

  ForecastModel({required this.forecastday});

  factory ForecastModel.fromJson(Map<String, dynamic> json) => ForecastModel(
        forecastday: List<ForecastDayModel>.from(
            json["forecastday"].map((x) => ForecastDayModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "forecastday": forecastday.map((x) => x.toJson()).toList(),
      };
}
