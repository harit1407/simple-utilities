import 'package:shared_core/shared_core.dart';

class FxRepo {
  Future<double> rate(String base, String to) async {
    final uri = Uri.parse(
        'https://api.exchangerate.host/latest?base=$base&symbols=$to');
    final json = await Api.getJson(uri);
    return (json['rates'][to] as num).toDouble();
  }
}
