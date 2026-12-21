import 'package:dio/dio.dart';

import 'weather.dart';

const String cityName = 'Lahore';
const double cityLatitude = 31.558;
const double cityLongitude = 74.3507;

Dio createWeatherDio() {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.open-meteo.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}

Future<Weather> fetchCurrentWeather(Dio dio) async {
  try {
    final response = await dio.get<Map<String, dynamic>>(
      '/v1/forecast',
      queryParameters: {
        'latitude': cityLatitude,
        'longitude': cityLongitude,
        'current': 'temperature_2m',
      },
    );

    return Weather.fromJson(response.data!);
  } on DioException catch (error) {
    throw WeatherException(weatherErrorMessage(error));
  }
}

String weatherErrorMessage(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionError:
      return 'No internet connection.';

    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
      return 'The weather service is too slow.';

    case DioExceptionType.badResponse:
      return 'The weather service has a problem (${error.response?.statusCode}).';

    default:
      return 'Could not load the weather.';
  }
}
