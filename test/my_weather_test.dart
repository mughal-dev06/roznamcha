import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:roznamcha/data/weather.dart';

void main() {
  test('Example: a cold morning in Murree', () {
    const text = '''
    {
      "current_units": {"temperature_2m": "°C"},
      "current": {"temperature_2m": -2.4}
    }
    ''';

    final json = jsonDecode(text) as Map<String, dynamic>;
    final weather = Weather.fromJson(json);

    expect(weather.temperature, -2.4);
    expect(weather.unit, '°C');
  });

  test('Lahore real weather response', () {
    const text = '''
    {
      "latitude": 31.599297,
      "longitude": 74.371254,
      "generationtime_ms": 0.022172927856445312,
      "utc_offset_seconds": 0,
      "timezone": "GMT",
      "timezone_abbreviation": "GMT",
      "elevation": 219.0,
      "current_units": {
        "time": "iso8601",
        "interval": "seconds",
        "temperature_2m": "°C"
      },
      "current": {
        "time": "2026-12-21T08:15",
        "interval": 900,
        "temperature_2m": 19.8
      }
    }
    ''';

    final json = jsonDecode(text) as Map<String, dynamic>;
    final weather = Weather.fromJson(json);

    expect(weather.temperature, 19.8);
    expect(weather.unit, '°C');
  });
}
