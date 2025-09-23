import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/reoositores/weather_repository.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';
import 'package:weathi/service_locator.dart';
import 'package:weathi/weathi_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initAppModules();

  final weatherRepo = serviceLocator<WeatherRepository>();
  weatherRepo.getCurrentData(LocationInfo.ip()).then((v) {
    v.fold(
      onSuccess: (vv) {
        print(vv.tempC);
      },
      onError: (e) {
        print(e);
      },
    );
  });
  runApp(
    DevicePreview(
      builder: (context) => BlocProvider(
        create: (context) => ThemeCubit(),
        child: const WeathiApp(),
      ),
    ),
  );
}
