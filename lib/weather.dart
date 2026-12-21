/// Current weather information.
class Weather {
  const Weather({required this.temperature, required this.unit});

  final double temperature;
  final String unit;

  /// Creates weather information from Open-Meteo JSON.
  factory Weather.fromJson(Map<String, dynamic> json) {
    // TODO 1: Read the two values out of nested maps.
    final current = json['current'] as Map<String, dynamic>;
    final currentUnits = json['current_units'] as Map<String, dynamic>;

    return Weather(
      temperature: (current['temperature_2m'] as num).toDouble(),
      unit: currentUnits['temperature_2m'] as String,
    );
  }
}

/// Exception shown when weather cannot be loaded.
class WeatherException implements Exception {
  const WeatherException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Function that loads weather asynchronously.
typedef WeatherLoader = Future<Weather> Function();
