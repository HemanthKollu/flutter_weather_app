
enum LoadingStatus { none, start, progress, completed, failed }

class WeatherModel {
  String? locationName;
  String? weatherStatus;
  double? temperature;
  double? windSpeed;
  int? humidity;
  int? uvIndex;

  WeatherModel({this.locationName, this.weatherStatus, this.temperature, this.windSpeed, this.humidity, this.uvIndex});
}
