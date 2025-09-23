import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system);

  setThemeMode(ThemeMode mode) {
    emit(mode);
  }

  bool get isDarkMode => state == ThemeMode.dark;
}
