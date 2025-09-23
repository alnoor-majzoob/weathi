import 'package:weathi/core/result.dart';
import 'package:weathi/domain/entities/location_info.dart';

abstract interface class LocationRepository {
  Stream<List<LocationInfo>> getSavedLocations();
  Future<Result<void, String>> saveLocation(LocationInfo info);
  Future<Result<void, String>> deleteLocation(LocationInfo info);
  Future<Result<LocationInfo, String>> getCurrentLocation();
  Future<Result<List<LocationInfo>, String>> searchCity(String q);
}
