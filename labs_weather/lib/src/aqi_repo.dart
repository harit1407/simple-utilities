import 'package:shared_core/shared_core.dart';

class AqiRepo {
  Future<int?> fetchAqi(double lat, double lon) async {
    final uri = Uri.parse(
        'https://api.openaq.org/v2/latest?coordinates=$lat,$lon&radius=10000&limit=1');
    final json = await Api.getJson(uri);
    if ((json['results'] as List).isEmpty) return null;
    final measurements = json['results'][0]['measurements'] as List;
    final pm25 = measurements.firstWhere((m) => m['parameter'] == 'pm25',
        orElse: () => null);
    if (pm25 == null) return null;
    final v = (pm25['value'] as num).toDouble();
    if (v <= 12) return 50;
    if (v <= 35) return 100;
    if (v <= 55) return 150;
    if (v <= 150) return 200;
    return 300;
  }

  static String label(int aqi) {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    if (aqi <= 150) return 'Unhealthy (SG)';
    if (aqi <= 200) return 'Unhealthy';
    return 'Very Unhealthy';
  }
}
