
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/city_provider.dart';
import '../providers/weather_provider.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  static const cities = [
    City(name: 'Cairo', latitude: 30.04, longitude: 31.24),
    City(name: 'Amman', latitude: 31.95, longitude: 35.93),
    City(name: 'Riyadh', latitude: 24.71, longitude: 46.68),
    City(name: 'Dubai', latitude: 25.20, longitude: 55.27),
    City(name: 'London', latitude: 51.51, longitude: -0.13),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);
    final selectedCity = ref.watch(selectedCityProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ref.invalidate(weatherProvider);
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: cities.map((city) {
                final isSelected = selectedCity.name == city.name;

                return ElevatedButton(
                  onPressed: () {
                    ref
                        .read(selectedCityProvider.notifier)
                        .selectCity(city);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    isSelected ? Colors.blue : Colors.grey.shade200,
                    foregroundColor:
                    isSelected ? Colors.white : Colors.black,
                  ),
                  child: Text(city.name),
                );
              }).toList(),
            ),

            const SizedBox(height: 40),

            Expanded(
              child: Center(
                child: weatherAsync.when(
                  loading: () => const CircularProgressIndicator(),

                  data: (weather) {
                    final temperature = weather.temperature;

                    final IconData weatherIcon;
                    final Color iconColor;

                    if (temperature >= 30) {
                      weatherIcon = Icons.wb_sunny;
                      iconColor = Colors.orange;
                    } else if (temperature >= 15) {
                      weatherIcon = Icons.cloud;
                      iconColor = Colors.blueGrey;
                    } else {
                      weatherIcon = Icons.ac_unit;
                      iconColor = Colors.lightBlue;
                    }

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          selectedCity.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Icon(
                          weatherIcon,
                          size: 85,
                          color: iconColor,
                        ),

                        const SizedBox(height: 20),

                        Text(
                          '$temperature °C',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Wind Speed: ${weather.windSpeed} km/h',
                          style: const TextStyle(fontSize: 20),
                        ),
                      ],
                    );
                  },

                  error: (error, stackTrace) => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.cloud_off,
                        size: 70,
                        color: Colors.red,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Something went wrong!',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Please check your internet connection.',
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: () {
                          ref.invalidate(weatherProvider);
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
