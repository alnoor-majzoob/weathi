import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

extension IntExt on int {
  String toDegreeString() => '$this\u00B0';
}

extension DateTimeExt on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}

extension StringExt on String {
  String toHourFormat() {
    final now = DateTime.now();
    final date = DateTime.parse(this);

    if (now.hour == date.hour) {
      return 'Now';
    }

    return date.hour < 12 ? '${date.hour}AM' : '${date.hour}PM';
  }

  String toDayFormat() {
    final date = DateTime.parse(this);

    if (date.isToday) {
      return 'Today';
    }

    return DateFormat('EEE').format(date);
  }
}

extension CubitExt<T> on Cubit<T> {
  void tryEmit(T state) {
    if (!isClosed) {
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      emit(state);
    }
  }
}
