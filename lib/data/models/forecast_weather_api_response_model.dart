import 'location_model.dart';
import 'current_model.dart';
import 'forecast_model.dart';

class ForecastWeatherApiResponseModel {
  final LocationModel location;
  final CurrentModel current;
  final ForecastModel forecast;

  ForecastWeatherApiResponseModel({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory ForecastWeatherApiResponseModel.fromJson(Map<String, dynamic> json) =>
      ForecastWeatherApiResponseModel(
        location: LocationModel.fromJson(json["location"]),
        current: CurrentModel.fromJson(json["current"]),
        forecast: ForecastModel.fromJson(json["forecast"]),
      );

  Map<String, dynamic> toJson() => {
        "location": location.toJson(),
        "current": current.toJson(),
        "forecast": forecast.toJson(),
      };
}
