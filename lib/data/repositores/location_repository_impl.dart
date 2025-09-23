import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:rxdart/rxdart.dart';

import 'package:weathi/core/result.dart';
import 'package:weathi/data/data_sources/weather_remote_datasource.dart';
import 'package:weathi/data/mapper/mapper_ext.dart';
import 'package:weathi/data/models/location_info_model.dart';
import 'package:weathi/data/util/handle_dio_error.dart';
import 'package:weathi/data/util/location_query.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  final Geolocator geolocator;
  final Box<String> cacheBox;
  final WeatherRemoteDatasource weatherRemoteDatasource;
  final BehaviorSubject<List<LocationInfo>> controller = BehaviorSubject();

  LocationRepositoryImpl({
    required this.geolocator,
    required this.cacheBox,
    required this.weatherRemoteDatasource,
  }) {
    final locations = _getAllLocations();
    controller.add(locations);

    cacheBox.watch().listen(
      (_) {
        final locations = _getAllLocations();
        controller.add(locations);
      },
    );
  }

  List<LocationInfo> _getAllLocations() {
    return cacheBox.values.map((e) {
      final locationMap = jsonDecode(e);
      final locationModel = LocationInfoModel.fromJson(locationMap);

      return locationModel.toEntity();
    }).toList();
  }

  @override
  Future<Result<void, String>> deleteLocation(LocationInfo info) async {
    try {
      await cacheBox.delete(locationQuery(info));
      controller.add(_getAllLocations());

      return Result.success(null);
    } catch (e) {
      return Result.error('Something went wrong: $e');
    }
  }

  @override
  Future<Result<LocationInfo, String>> getCurrentLocation() async {
    if (Platform.isLinux) {
      return Result.success(LocationInfo.ip());
    }

    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return Result.error('The location service is not enabled');
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Result.error('The location premission is not allwoed');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return Result.error(
            'The location premission is denied forever, please check the app setting');
      }

      final position = await Geolocator.getCurrentPosition();

      final offset = Offset(position.latitude, position.longitude);

      return Result.success(LocationInfo.coordinate(offset));
    } on UnimplementedError {
      // Happens on Linux (not supported yet)
      return Result.error(
          "Geolocator is not implemented on this platform (Linux).");
    } on PermissionDeniedException {
      return Result.error("Location permission denied.");
    } on LocationServiceDisabledException {
      return Result.error("Location services are disabled.");
    } catch (e) {
      return Result.error("Unexpected error: $e");
    }
  }

  @override
  Stream<List<LocationInfo>> getSavedLocations() => controller.stream;

  @override
  Future<Result<void, String>> saveLocation(LocationInfo info) async {
    try {
      final infoStr = jsonEncode(info.toModel().toJson());

      await cacheBox.put(
        locationQuery(info),
        infoStr,
      );
      controller.add(_getAllLocations());

      return Result.success(null);
    } catch (e) {
      return Result.error('Something went wrong: $e');
    }
  }

  @override
  Future<Result<List<LocationInfo>, String>> searchCity(String q) async {
    if (q.isEmpty) {
      return Result.success([]);
    }

    try {
      final locations = await weatherRemoteDatasource.searchCity(q);

      return Result.success(locations.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Result.error(handleDioError(e));
    } catch (e) {
      return Result.error('Something went wrong: $e');
    }
  }
}
