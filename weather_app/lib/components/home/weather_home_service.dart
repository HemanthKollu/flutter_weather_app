import 'dart:convert' as convert;

import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';

import 'weather_home_modal.dart';

class WeatherService extends ChangeNotifier {
  String _errorMsg = "";
  String get errorMsg => _errorMsg;

  bool _showSearch = false;
  bool get showSearch => _showSearch;

  void toggleSearchField() {
    _showSearch = !_showSearch;
    notifyListeners();
  }

  LoadingStatus _loadingStatus = LoadingStatus.none;
  LoadingStatus get loadingStatus => _loadingStatus;

  TextEditingController _searchcontroller = TextEditingController();
  TextEditingController get searchController => _searchcontroller;

  WeatherModel? _weatherData;
  WeatherModel? get weatherData => _weatherData;

  Future<void> fetchWeather(String city) async {
    _loadingStatus = LoadingStatus.progress;
    notifyListeners();

    final apiKey = '9456493d5e739f5c2c5dad11ea4131a5';
    final weatherUrl = Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric');

    try {
      final response = await http.get(weatherUrl);
      if (response.statusCode == 200) {
        final jsonResponse = convert.jsonDecode(response.body);

        _weatherData = WeatherModel(
          locationName: jsonResponse["name"] ?? "Unknown",
          weatherStatus: jsonResponse["weather"][0]["description"] ?? "",
          temperature: double.tryParse(jsonResponse["main"]["temp"].toString()),
          windSpeed: double.tryParse(jsonResponse["wind"]["speed"].toString()),
          humidity: int.tryParse(jsonResponse["main"]["humidity"].toString()),
        );

        _searchcontroller.text = "";
        _errorMsg = "";
        _loadingStatus = LoadingStatus.completed;
      } else {
        _errorMsg = "City not found or API error.";
        _loadingStatus = LoadingStatus.failed;
      }
    } catch (e) {
      _errorMsg = "Failed to fetch weather data.";
      _loadingStatus = LoadingStatus.failed;
    }
    notifyListeners();
  }
}
