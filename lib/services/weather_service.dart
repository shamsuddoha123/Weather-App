import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../utils/constants.dart';

class WeatherService {
  final http.Client _client = http.Client();

  Future<WeatherModel> getForecast({String? query, double? lat, double? lon}) async {
    String currentUrl;
    String forecastUrl;

    if (lat != null && lon != null) {
      currentUrl = '${AppConstants.baseUrl}/weather?lat=$lat&lon=$lon&appid=${AppConstants.apiKey}&units=metric';
      forecastUrl = '${AppConstants.baseUrl}/forecast?lat=$lat&lon=$lon&appid=${AppConstants.apiKey}&units=metric';
    } else {
      currentUrl = '${AppConstants.baseUrl}/weather?q=$query&appid=${AppConstants.apiKey}&units=metric';
      forecastUrl = '${AppConstants.baseUrl}/forecast?q=$query&appid=${AppConstants.apiKey}&units=metric';
    }

    final responses = await Future.wait([
      _client.get(Uri.parse(currentUrl)),
      _client.get(Uri.parse(forecastUrl)),
    ]);

    if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
      final currentData = json.decode(responses[0].body);
      final forecastData = json.decode(responses[1].body);
      return WeatherModel.fromOpenWeather(currentData, forecastData);
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  Future<List<dynamic>> searchCity(String query) async {
    // OpenWeatherMap doesn't have a direct search suggestion API in the free tier
    // but we can use the geocoding API
    final url = Uri.parse(
      'https://api.openweathermap.org/geo/1.0/direct?q=$query&limit=5&appid=${AppConstants.apiKey}',
    );

    final response = await _client.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return [];
    }
  }
}
