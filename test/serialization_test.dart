import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:weathi/data/model/weather_data_model.dart';

const mockCurrentJson = '''
{
  "location": {
    "name": "Khartoum",
    "region": "Khartoum",
    "country": "Sudan",
    "lat": 15.55,
    "lon": 32.53,
    "timezone_id": "Africa/Khartoum",
    "localtime": "2025-09-14 12:00",
    "localtime_epoch": 1757832000
  },
  "current": {
    "last_updated": "2025-09-14 12:00",
    "temp_c": 34.5,
    "temp_f": 94.1,
    "is_day": 1,
    "condition": {
      "text": "Sunny",
      "icon": "//cdn.weatherapi.com/weather/64x64/day/113.png",
      "code": 1000
    },
    "wind_mph": 8.5,
    "wind_kph": 13.7,
    "wind_degree": 120,
    "wind_dir": "SE",
    "pressure_mb": 1012,
    "pressure_in": 29.9,
    "precip_mm": 0.0,
    "precip_in": 0.0,
    "humidity": 28,
    "cloud": 5,
    "feelslike_c": 36.2,
    "feelslike_f": 97.2,
    "vis_km": 10.0,
    "vis_miles": 6.0,
    "uv": 9.0,
    "gust_mph": 12.0,
    "gust_kph": 19.3
  }
}

''';
const mockForecastJson = '''
{
  "location": {
    "name": "Khartoum",
    "region": "Khartoum",
    "country": "Sudan",
    "lat": 15.55,
    "lon": 32.53,
    "tz_id": "Africa/Khartoum",
    "localtime_epoch": 1757832000,
    "localtime": "2025-09-14 12:00"
  },
  "current": {
    "last_updated_epoch": 1757832000,
    "last_updated": "2025-09-14 12:00",
    "temp_c": 34.5,
    "condition": {
      "text": "Sunny",
      "icon": "//cdn.weatherapi.com/weather/64x64/day/113.png",
      "code": 1000
    },
    "wind_kph": 13.7,
    "humidity": 28,
    "feelslike_c": 36.2,
    "uv": 9.0
  },
  "forecast": {
    "forecastday": [
      {
        "date": "2025-09-14",
        "day": {
          "maxtemp_c": 36.0,
          "mintemp_c": 25.0,
          "avgtemp_c": 30.0,
          "daily_chance_of_rain": "0",
          "condition": {
            "text": "Sunny",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/113.png",
            "code": 1000
          }
        }
      },
      {
        "date": "2025-09-15",
        "day": {
          "maxtemp_c": 37.2,
          "mintemp_c": 26.1,
          "avgtemp_c": 31.5,
          "daily_chance_of_rain": "10",
          "condition": {
            "text": "Partly cloudy",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/116.png",
            "code": 1003
          }
        }
      },
      {
        "date": "2025-09-16",
        "day": {
          "maxtemp_c": 35.4,
          "mintemp_c": 24.7,
          "avgtemp_c": 29.8,
          "daily_chance_of_rain": "15",
          "condition": {
            "text": "Patchy rain possible",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/176.png",
            "code": 1063
          }
        }
      },
      {
        "date": "2025-09-17",
        "day": {
          "maxtemp_c": 34.8,
          "mintemp_c": 24.2,
          "avgtemp_c": 29.5,
          "daily_chance_of_rain": "20",
          "condition": {
            "text": "Cloudy",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/119.png",
            "code": 1006
          }
        }
      },
      {
        "date": "2025-09-18",
        "day": {
          "maxtemp_c": 33.5,
          "mintemp_c": 23.0,
          "avgtemp_c": 28.2,
          "daily_chance_of_rain": "30",
          "condition": {
            "text": "Light rain shower",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/353.png",
            "code": 1240
          }
        }
      },
      {
        "date": "2025-09-19",
        "day": {
          "maxtemp_c": 34.0,
          "mintemp_c": 22.8,
          "avgtemp_c": 28.4,
          "daily_chance_of_rain": "25",
          "condition": {
            "text": "Partly cloudy",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/116.png",
            "code": 1003
          }
        }
      },
      {
        "date": "2025-09-20",
        "day": {
          "maxtemp_c": 35.2,
          "mintemp_c": 23.7,
          "avgtemp_c": 29.6,
          "daily_chance_of_rain": "5",
          "condition": {
            "text": "Sunny",
            "icon": "//cdn.weatherapi.com/weather/64x64/day/113.png",
            "code": 1000
          }
        }
      }
    ]
  }
}
''';

void main() {
  group('Test josn serialization', () {
    test('Test serialize current json data', () {
      final model = WeatherDataModel.fromApi(jsonDecode(mockCurrentJson));
      expect(model.locationName, 'Khartoum');
      // convert model to map that used to cache the current data.
      final cacheMap = model.toMap();
      final cachedModel = WeatherDataModel.fromCache(cacheMap);
      expect(cachedModel.locationName, 'Khartoum');
    });
  });
}
