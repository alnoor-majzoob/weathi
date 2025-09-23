import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';
import 'package:weathi/presentation/screens/onboarding_screen.dart';

class WeathiApp extends StatelessWidget {
  const WeathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(builder: (context, state) {
      return MaterialApp(
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: ThemeData.light().copyWith(
          scaffoldBackgroundColor: Colors.blueAccent,
        ),
        darkTheme: ThemeData.dark(),
        themeMode: state,
        debugShowCheckedModeBanner: false,
        home: const OnboardingScreen(),
      );
    });
  }
}
