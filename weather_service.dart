import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/weather.dart';

/// A weather failure with a message that is safe to show to the user.
class WeatherException implements Exception {
  WeatherException(this.message);

  final String message;

  @override
  String toString() => message;
}

class WeatherService {
  // Provide the key at run time:
  // flutter run --dart-define=OWM_KEY=your_key
  // Get a free API key at https://openweathermap.org/api
  static const String apiKey = String.fromEnvironment('OWM_KEY');
  static const String city = 'Alexandria';

  Future<Weather> fetchWeather() async {
    if (apiKey.isEmpty) {
      throw WeatherException(
        'Weather API key is missing. Run the app with --dart-define=OWM_KEY=your_key',
      );
    }
    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': city,
      'appid': apiKey,
      'units': 'metric',
    });

    final http.Response response;
    try {
      response = await http.get(uri).timeout(const Duration(seconds: 15));
    } on SocketException {
      throw WeatherException('No internet connection');
    } on http.ClientException {
      throw WeatherException('No internet connection');
    } on TimeoutException {
      throw WeatherException('The weather request timed out. Please try again.');
    }

    if (response.statusCode != 200) {
      throw WeatherException(
        'Weather service is unavailable right now (status ${response.statusCode}). Please try again later.',
      );
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw WeatherException('The weather service sent an invalid response. Please try again later.');
    }
    if (decoded is! Map<String, dynamic>) {
      throw WeatherException('The weather service sent an invalid response. Please try again later.');
    }

    return Weather.fromJson(decoded);
  }
}
