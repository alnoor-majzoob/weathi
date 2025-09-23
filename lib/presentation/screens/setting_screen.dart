import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';
import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/screens/city_management_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: context.colorScheme.surface,
      body: ListView(
        children: [
          ListTile(
            title: const Text('Dark mode'),
            trailing:
                BlocBuilder<ThemeCubit, ThemeMode>(builder: (context, state) {
              return Switch.adaptive(
                value: state == ThemeMode.dark,
                onChanged: (isDark) => context.read<ThemeCubit>().setThemeMode(
                      isDark ? ThemeMode.dark : ThemeMode.system,
                    ),
              );
            }),
          ),
          ListTile(
            title: const Text('Edit city list'),
            onTap: () => context.goTo(
              BlocProvider<WeatherLocationCubit>.value(
                value: context.read(),
                child: const CityManagementScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
