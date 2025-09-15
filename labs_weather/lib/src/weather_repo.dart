import 'package:shared_core/shared_core.dart';

class WeatherRepo {
  Future<Map<String, dynamic>> fetch(double lat, double lon) async {
    final uri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=$lat&longitude=$lon'
        '&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,uv_index'
        '&hourly=temperature_2m,uv_index'
        '&daily=temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max'
        '&forecast_days=7&timezone=auto');
    return Api.getJson(uri);
  }

  static String condition(int weatherCode) {
    if ({0}.contains(weatherCode)) return 'Clear';
    if ({1, 2, 3}.contains(weatherCode)) return 'Cloudy';
    if ({51, 53, 55, 61, 63, 65}.contains(weatherCode)) return 'Rain';
    if ({71, 73, 75}.contains(weatherCode)) return 'Snow';
    return '—';
  }
}
