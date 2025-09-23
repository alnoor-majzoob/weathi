import 'package:flutter/material.dart';

extension ThemeExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
}

extension MediaExt on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  bool get isDarkTheme => mediaQuery.platformBrightness == Brightness.dark;
  void goTo(Widget page) {
    Navigator.of(this).push(
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );
  }
}
