import 'package:flutter/material.dart';

IconData getWeatherIcon(int conditionCode) {
  switch (conditionCode) {
    // ☀️ Clear / Sunny
    case 1000:
      return Icons.wb_sunny_rounded;

    // ☁️ Cloudy
    case 1003: // Partly cloudy
    case 1006: // Cloudy
    case 1009: // Overcast
      return Icons.wb_cloudy_rounded;

    // 🌫️ Fog / Mist
    case 1030: // Mist
    case 1135: // Fog
    case 1147: // Freezing fog
      return Icons.foggy;

    // 🌧️ Rain
    case 1063: // Patchy rain
    case 1150: // Light drizzle
    case 1153:
    case 1180: // Light rain shower
    case 1183:
    case 1186:
    case 1189:
    case 1192:
    case 1195:
    case 1240: // Light showers
    case 1243:
    case 1246:
      return Icons.cloudy_snowing;

    // 🌩️ Thunderstorm
    case 1087: // Thundery outbreaks
    case 1273: // Thundery shower (patchy)
    case 1276:
    case 1279:
    case 1282:
      return Icons.thunderstorm_rounded;

    // ❄️ Snow
    case 1066: // Patchy snow
    case 1069: // Sleet
    case 1072: // Freezing drizzle
    case 1114: // Blowing snow
    case 1117: // Blizzard
    case 1210: // Light snow
    case 1213:
    case 1216:
    case 1219:
    case 1222:
    case 1225:
    case 1255: // Snow showers
    case 1258:
      return Icons.snowing;

    // 🌨️ Sleet / Ice
    case 1168: // Freezing drizzle
    case 1171: // Heavy freezing drizzle
    case 1198: // Light freezing rain
    case 1201: // Moderate / heavy freezing rain
    case 1204: // Light sleet
    case 1207: // Moderate / heavy sleet
    case 1237: // Ice pellets
    case 1261: // Light showers of ice pellets
    case 1264: // Heavy showers of ice pellets
      return Icons.ac_unit;

    default:
      return Icons.help_rounded; // fallback
  }
}

String getWeatherConditionIcon(int code) {
  switch (code) {
    case 1000:
      return 'lib/assets/icons/clear-day.svg';
    case 1003:
      return 'lib/assets/icons/partly-cloudy-day.svg';
    case 1006:
      return 'lib/assets/icons/cloudy.svg';
    case 1009:
      return 'lib/assets/icons/overcast.svg';
    case 1030:
      return 'lib/assets/icons/fog-day.svg';
    case 1063:
      return 'lib/assets/icons/partly-cloudy-day-rain.svg';
    case 1066:
      return 'lib/assets/icons/partly-cloudy-day-snow.svg';
    case 1069:
      return 'lib/assets/icons/partly-cloudy-day-sleet.svg';
    case 1072:
      return 'lib/assets/icons/partly-cloudy-day-drizzle.svg';
    case 1087:
      return 'lib/assets/icons/lightning-bolt.svg';
    case 1114:
      return 'lib/assets/icons/snow.svg';
    case 1117:
      return 'lib/assets/icons/snow.svg';
    case 1135:
      return 'lib/assets/icons/fog.svg';
    case 1147:
      return 'lib/assets/icons/fog-day.svg';
    case 1150:
      return 'lib/assets/icons/partly-cloudy-day-drizzle.svg';
    case 1153:
      return 'lib/assets/icons/drizzle.svg';
    case 1168:
      return 'lib/assets/icons/sleet.svg';
    case 1171:
      return 'lib/assets/icons/sleet.svg';
    case 1180:
      return 'lib/assets/icons/partly-cloudy-day-rain.svg';
    case 1183:
      return 'lib/assets/icons/rain.svg';
    case 1186:
      return 'lib/assets/icons/rain.svg';
    case 1189:
      return 'lib/assets/icons/rain.svg';
    case 1192:
      return 'lib/assets/icons/rain.svg';
    case 1195:
      return 'lib/assets/icons/rain.svg';
    case 1198:
      return 'lib/assets/icons/sleet.svg';
    case 1201:
      return 'lib/assets/icons/sleet.svg';
    case 1204:
      return 'lib/assets/icons/sleet.svg';
    case 1207:
      return 'lib/assets/icons/sleet.svg';
    case 1210:
      return 'lib/assets/icons/partly-cloudy-day-snow.svg';
    case 1213:
      return 'lib/assets/icons/snow.svg';
    case 1216:
      return 'lib/assets/icons/snow.svg';
    case 1219:
      return 'lib/assets/icons/snow.svg';
    case 1222:
      return 'lib/assets/icons/snow.svg';
    case 1225:
      return 'lib/assets/icons/snow.svg';
    case 1237:
      return 'lib/assets/icons/hail.svg';
    case 1240:
      return 'lib/assets/icons/rain.svg';
    case 1243:
      return 'lib/assets/icons/rain.svg';
    case 1246:
      return 'lib/assets/icons/rain.svg';
    case 1249:
      return 'lib/assets/icons/sleet.svg';
    case 1252:
      return 'lib/assets/icons/sleet.svg';
    case 1255:
      return 'lib/assets/icons/snow.svg';
    case 1258:
      return 'lib/assets/icons/snow.svg';
    case 1261:
      return 'lib/assets/icons/hail.svg';
    case 1264:
      return 'lib/assets/icons/hail.svg';
    case 1273:
      return 'lib/assets/icons/lightning-bolt.svg';
    case 1276:
      return 'lib/assets/icons/lightning-bolt.svg';
    case 1279:
      return 'lib/assets/icons/snow.svg';
    case 1282:
      return 'lib/assets/icons/snow.svg';
    default:
      return 'lib/assets/icons/cloudy.svg';
  }
}
