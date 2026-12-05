import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weather.dart';
import 'city_provider.dart';
import 'weather_repo_provider.dart';

final weatherProvider = FutureProvider<Weather>((ref) async {
  final repo = ref.watch(weatherRepoProvider);
  final selectedCity = ref.watch(selectedCityProvider);

  return repo.getWeather(
    selectedCity.latitude,
    selectedCity.longitude,
  );
});