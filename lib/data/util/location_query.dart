import 'package:weathi/domain/entities/location_info.dart';

String locationQuery(LocationInfo info) {
  if (info.city != null) {
    return 'id:${info.city!.id}';
  }

  if (info.coordinate != null) {
    return '${info.coordinate!.dx}, ${info.coordinate!.dy}';
  }

  return 'auto:ip';
}
