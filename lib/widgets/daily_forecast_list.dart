import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DailyForecastList extends StatelessWidget {
  final WeatherModel weather;

  const DailyForecastList({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    // OpenWeather provides 3-hour forecasts. We group them by day.
    final Map<String, ForecastItem> dailyForecasts = {};
    for (var item in weather.forecast) {
      final dateStr = DateFormat('yyyy-MM-dd').format(item.dateTime);
      // Pick the forecast closest to 12 PM for the daily representaton
      if (!dailyForecasts.containsKey(dateStr) || item.dateTime.hour == 12) {
        dailyForecasts[dateStr] = item;
      }
    }

    final days = dailyForecasts.values.toList();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: days.length,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final day = days[index];
        final dayName = index == 0 ? 'Today' : DateFormat('EEEE').format(day.dateTime);
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isDark ? theme.colorScheme.surface : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: isDark ? null : [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  dayName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    CachedNetworkImage(
                      imageUrl: day.icon,
                      height: 35,
                      width: 35,
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        day.condition,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  '${day.temp.round()}°',
                  textAlign: TextAlign.end,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ).animate().fade(delay: (index * 50).ms, duration: 400.ms).slideX(begin: 0.05, end: 0);
      },
    );
  }
}
