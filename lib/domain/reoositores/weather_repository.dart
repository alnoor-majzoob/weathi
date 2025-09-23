import 'package:weathi/core/result.dart';
import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/entities/weather_data.dart';

abstract interface class WeatherRepository {
  Future<Result<WeatherData, String>> getCurrentData(LocationInfo info);
  Future<Result<ForecastData, String>> getForecastData(LocationInfo info);
}
