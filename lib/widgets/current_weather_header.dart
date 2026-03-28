import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CurrentWeatherHeader extends StatelessWidget {
  final WeatherModel weather;

  const CurrentWeatherHeader({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurface;

    return Column(
      children: [
        const SizedBox(height: 20),
        Center(
          child: Column(
            children: [
              // Weather Icon
              CachedNetworkImage(
                imageUrl: weather.icon,
                height: 180,
                width: 180,
                placeholder: (context, url) => const CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.wb_sunny_rounded, size: 100, color: theme.primaryColor),
              ),
              
              const SizedBox(height: 10),
              
              // Temperature
              Text(
                '${weather.temp.round()}°',
                style: theme.textTheme.displayLarge?.copyWith(
                  fontSize: 100,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              
              // Condition Text
              Text(
                weather.description.toUpperCase(),
                style: theme.textTheme.titleLarge?.copyWith(
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                  color: color.withValues(alpha: 0.7),
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Feels Like
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'FEELS LIKE ${weather.feelsLike.round()}°',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
