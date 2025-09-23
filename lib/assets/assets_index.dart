import 'package:flutter/material.dart';

class AssetsIndex {
  AssetsIndex._();

  static String background(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;

    if (brightness == Brightness.dark) {
      return 'lib/assets/images/dark_bg.png';
    }

    return 'lib/assets/images/light_bg.png';
  }
}
