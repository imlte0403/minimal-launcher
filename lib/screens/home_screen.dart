import 'package:flutter/material.dart';
import '../constants/style.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _celsius;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    setState(() => _loading = true);
    // TODO: replace with location-based; requires permission handling
    const apiKey = 'YOUR_OPENWEATHERMAP_API_KEY';
    final service = WeatherService(apiKey: apiKey);
    final temp = await service.fetchCelsiusByCity('Seoul');
    setState(() {
      _celsius = temp;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = const ['phone', 'photos', 'notes', 'maps', 'mail'];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppStyles.deepGreyStart, AppStyles.deepGreyEnd],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            // Center vertical list
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Weather inline with list area (top item area)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.wb_sunny_outlined,
                          color: Colors.white,
                          size: 42,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          _celsius != null
                              ? '${_celsius}°C'
                              : (_loading ? '…' : '—°C'),
                          style: AppStyles.weatherTempText,
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),
                    for (final label in items)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          label[0].toUpperCase() + label.substring(1),
                          style: AppStyles.launcherItemText,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Bottom small search text
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: const Center(
                child: Text(
                  '⌕ Search',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
