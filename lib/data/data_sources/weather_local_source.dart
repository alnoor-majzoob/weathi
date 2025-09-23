import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:weathi/core/constants.dart';
import 'package:weathi/data/util/location_query.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/data/models/models.dart';
import 'package:weathi/data/models/weather_data_api_response_model.dart';

abstract interface class WeatherLocalSource {
  Future<CurrentWeatherResponseModel?> getCurrentCache(LocationInfo info);
  Future<ForecastWeatherApiResponseModel?> getForecastCache(LocationInfo info);
  Future<void> setCurrentCache(
      LocationInfo info, CurrentWeatherResponseModel data);
  Future<void> setForecastCache(
      LocationInfo info, ForecastWeatherApiResponseModel data);
  Future<void> deleteCurrentCache(LocationInfo info);
  Future<void> deleteForecastCache(LocationInfo info);
}

class WeatherLocalSourceImpl implements WeatherLocalSource {
  final Box<String> cacheBox;

  WeatherLocalSourceImpl({
    required this.cacheBox,
  });

  String _initCacheKey(LocationInfo info, {bool current = true}) =>
      (current ? ApiConstants.currentData : ApiConstants.forecast) +
      locationQuery(info);

  @override
  Future<void> deleteCurrentCache(LocationInfo info) async =>
      await cacheBox.delete(_initCacheKey(info));

  @override
  Future<void> deleteForecastCache(LocationInfo info) async =>
      await cacheBox.delete(_initCacheKey(info, current: false));

  @override
  Future<CurrentWeatherResponseModel?> getCurrentCache(
      LocationInfo info) async {
    final currentDataStr = cacheBox.get(_initCacheKey(info));

    if (currentDataStr == null) {
      return null;
    }

    final data = jsonDecode(currentDataStr);

    return CurrentWeatherResponseModel.fromJson(data);
  }

  @override
  Future<ForecastWeatherApiResponseModel?> getForecastCache(
      LocationInfo info) async {
    final currentDataStr = cacheBox.get(_initCacheKey(info, current: false));

    if (currentDataStr == null) {
      return null;
    }

    final data = jsonDecode(currentDataStr);

    return ForecastWeatherApiResponseModel.fromJson(data);
  }

  @override
  Future<void> setCurrentCache(
      LocationInfo info, CurrentWeatherResponseModel data) async {
    final dataStr = jsonEncode(data.toJson());

    await cacheBox.put(_initCacheKey(info), dataStr);
  }

  @override
  Future<void> setForecastCache(
      LocationInfo info, ForecastWeatherApiResponseModel data) async {
    final dataStr = jsonEncode(data.toJson());

    await cacheBox.put(_initCacheKey(info, current: false), dataStr);
  }
}
