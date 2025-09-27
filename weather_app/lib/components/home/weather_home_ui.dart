import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'weather_home_service.dart';
import 'weather_home_modal.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFB878), Color(0xFF87CEEB)]),
        ),
        child: SafeArea(
          child: Consumer<WeatherService>(
            builder: (context, service, child) {
              final weather = service.weatherData;

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0, right: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.search, color: Colors.white),
                          onPressed: () {
                            service.toggleSearchField();
                          },
                        ),
                      ],
                    ),
                  ),
                  if (service.showSearch)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: service.searchController,
                              decoration: InputDecoration(
                                hintText: "Search city",
                                fillColor: Colors.white.withOpacity(0.7),
                                filled: true,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onSubmitted: (value) {
                                service.fetchWeather(value);
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.send, color: Colors.white),
                            onPressed: () {
                              service.fetchWeather(service.searchController.text);
                            },
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    weather?.locationName ?? "City",
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(weather?.weatherStatus ?? "Condition", style: const TextStyle(fontSize: 18, color: Colors.white70)),
                  const SizedBox(height: 20),
                  const Icon(Icons.wb_cloudy, size: 100, color: Colors.white),
                  const SizedBox(height: 20),
                  Text(
                    weather?.temperature != null ? "${weather!.temperature}°C" : "--°C",
                    style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        WeatherInfo(icon: Icons.air, label: "Wind", value: weather?.windSpeed != null ? "${weather!.windSpeed} km/h" : "--"),
                        WeatherInfo(icon: Icons.water_drop, label: "Humidity", value: weather?.humidity != null ? "${weather!.humidity}%" : "--"),
                        WeatherInfo(icon: Icons.wb_sunny, label: "UV Index", value: weather?.uvIndex != null ? "${weather!.uvIndex}" : "--"),
                      ],
                    ),
                  ),
                  if (service.loadingStatus == LoadingStatus.progress) const Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()),
                  if (service.errorMsg.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(service.errorMsg, style: const TextStyle(color: Colors.red, fontSize: 16)),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const WeatherInfo({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }
}
