import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';
import '../utils/constants.dart';

// Service Providers
final weatherServiceProvider = Provider((ref) => WeatherService());
final locationServiceProvider = Provider((ref) => LocationService());

// Weather Notifier Provider
final weatherProvider = AsyncNotifierProvider<WeatherNotifier, WeatherModel?>(() {
  return WeatherNotifier();
});

class WeatherNotifier extends AsyncNotifier<WeatherModel?> {
  @override
  Future<WeatherModel?> build() async {
    // Initialization: Try location, then fallback
    try {
      return await _fetchWeatherByLocation();
    } catch (e) {
      // If location fails, try London as default
      return await _fetchWeatherByCity('London');
    }
  }

  Future<void> refreshWeather() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchWeatherByLocation());
  }

  Future<void> getWeatherByCity(String city) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final weather = await ref.read(weatherServiceProvider).getForecast(query: city);
      
      // Save last searched city
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.lastCityKey, city);
      
      return weather;
    });
  }

  Future<WeatherModel?> _fetchWeatherByLocation() async {
    final locationService = ref.read(locationServiceProvider);
    final position = await locationService.getCurrentLocation();
    
    if (position != null) {
      return await ref.read(weatherServiceProvider).getForecast(
        lat: position.latitude,
        lon: position.longitude,
      );
    } else {
      throw Exception('Location permission denied or service disabled');
    }
  }

  Future<WeatherModel?> _fetchWeatherByCity(String city) async {
    return await ref.read(weatherServiceProvider).getForecast(query: city);
  }
}

// Search Suggestions Provider
final searchSuggestionsProvider = FutureProvider.family<List<dynamic>, String>((ref, query) async {
  if (query.length < 3) return [];
  return await ref.read(weatherServiceProvider).searchCity(query);
});

// Theme Provider
final themeProvider = NotifierProvider<ThemeNotifier, bool>(() {
  return ThemeNotifier();
});

class ThemeNotifier extends Notifier<bool> {
  @override
  bool build() {
    _loadTheme();
    return false;
  }

  void toggleTheme() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.themeKey, state);
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(AppConstants.themeKey) ?? false;
  }
}
