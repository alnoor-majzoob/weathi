import 'dart:ui';

import 'package:weathi/data/models/location_info_model.dart';
import 'package:weathi/data/models/models.dart';
import 'package:weathi/data/models/weather_data_api_response_model.dart';
import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/domain/entities/forecast_day.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/entities/weather_data.dart';

extension CurrentModelExt on CurrentWeatherResponseModel {
  WeatherData toEntity() {
    return WeatherData(
      city: location.name,
      tempC: current.tempC,
      condition: Condition(
        text: current.condition.text,
        code: current.condition.code,
      ),
      windKph: current.windKph,
      widDir: current.windDir,
      humidity: current.humidity,
      feelslikeC: current.feelslikeC,
      uv: current.uv,
    );
  }
}

extension ForecastModelExt on ForecastWeatherApiResponseModel {
  ForecastData toEntity() {
    return ForecastData(
      name: location.name,
      lastUpdate: current.lastUpdated,
      days: forecast.forecastday.map((e) {
        return ForecastDay(
          date: e.date,
          maxTemp: e.day.maxtempC,
          minTemp: e.day.mintempC,
          condition: Condition(
            text: e.day.condition.text,
            code: e.day.condition.code,
          ),
          sunrise: e.astro.sunrise,
          sunset: e.astro.sunset,
          moonrise: e.astro.moonrise,
          moonset: e.astro.moonset,
          uv: e.day.uv,
          hourly: e.hour.map((e) {
            return Hourly(
              time: e.time,
              temp: e.tempC,
              humidity: e.humidity,
              windDir: e.windDir,
              windSpeed: e.windSpeed,
              condition: Condition(
                text: e.condition.text,
                code: e.condition.code,
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}

extension LocationModelExt on LocationInfoModel {
  LocationInfo toEntity() {
    if (name != null) {
      return LocationInfo.city(
        City(id: id!, name: name!, country: country!),
      );
    }

    if (lat != null) {
      return LocationInfo.coordinate(
        Offset(lat!, lon!),
      );
    }

    return LocationInfo.ip();
  }
}

extension LocationInfoExt on LocationInfo {
  LocationInfoModel toModel() => LocationInfoModel(
      id: city?.id,
      name: city?.name,
      lat: coordinate?.dx,
      lon: coordinate?.dy,
      country: city?.country);
}
