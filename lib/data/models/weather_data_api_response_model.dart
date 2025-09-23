import 'location_model.dart';
import 'current_model.dart';

class CurrentWeatherResponseModel {
  final LocationModel location;
  final CurrentModel current;

  CurrentWeatherResponseModel({
    required this.location,
    required this.current,
  });

  factory CurrentWeatherResponseModel.fromJson(Map<String, dynamic> json) =>
      CurrentWeatherResponseModel(
        location: LocationModel.fromJson(json["location"]),
        current: CurrentModel.fromJson(json["current"]),
      );

  Map<String, dynamic> toJson() => {
        "location": location.toJson(),
        "current": current.toJson(),
      };
}
