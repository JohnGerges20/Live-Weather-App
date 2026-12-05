
import 'package:dio/dio.dart';

import '../models/weather.dart';

class WeatherRepo {
  final Dio dio;

  WeatherRepo(this.dio);

  Future<Weather> getWeather(
      double latitude,
      double longitude,
      ) async {
    try {
      final response = await dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'current': 'temperature_2m,wind_speed_10m',
        },
      ).timeout(const Duration(seconds: 8));

      return Weather.fromJson(response.data);
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
