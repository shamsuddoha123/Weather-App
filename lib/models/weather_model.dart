class WeatherModel {
  final String cityName;
  final double temp;
  final String condition;
  final String description;
  final String icon;
  final double tempMax;
  final double tempMin;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final double pressure;
  final List<ForecastItem> forecast;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.condition,
    required this.description,
    required this.icon,
    required this.tempMax,
    required this.tempMin,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.forecast,
  });

  factory WeatherModel.fromOpenWeather(Map<String, dynamic> currentJson, Map<String, dynamic> forecastJson) {
    final current = currentJson['main'];
    final weather = currentJson['weather'][0];
    final wind = currentJson['wind'];

    return WeatherModel(
      cityName: currentJson['name'],
      temp: current.containsKey('temp') ? current['temp'].toDouble() : 0.0,
      condition: weather['main'],
      description: weather['description'],
      icon: 'https://openweathermap.org/img/wn/${weather['icon']}@4x.png',
      tempMax: current['temp_max'].toDouble(),
      tempMin: current['temp_min'].toDouble(),
      feelsLike: current['feels_like'].toDouble(),
      humidity: current['humidity'],
      windSpeed: wind['speed'].toDouble(),
      pressure: current['pressure'].toDouble(),
      forecast: (forecastJson['list'] as List)
          .map((item) => ForecastItem.fromJson(item))
          .toList(),
    );
  }
}

class ForecastItem {
  final DateTime dateTime;
  final double temp;
  final String condition;
  final String icon;

  ForecastItem({
    required this.dateTime,
    required this.temp,
    required this.condition,
    required this.icon,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dateTime: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      temp: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['main'],
      icon: 'https://openweathermap.org/img/wn/${json['weather'][0]['icon']}@2x.png',
    );
  }
}
