import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  WeatherService({required this.apiKey});

  final String apiKey; // TODO: inject via secure storage/config

  Future<int?> fetchCelsiusByCity(String city) async {
    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': city,
      'appid': apiKey,
      'units': 'metric',
    });
    final res = await http.get(uri, headers: {'Accept': 'application/json'});
    if (res.statusCode != 200) return null;
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final temp = (data['main']?['temp']) as num?;
    return temp?.round();
  }

  Future<int?> fetchCelsiusByCoords(double lat, double lon) async {
    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'lat': lat.toString(),
      'lon': lon.toString(),
      'appid': apiKey,
      'units': 'metric',
    });
    final res = await http.get(uri, headers: {'Accept': 'application/json'});
    if (res.statusCode != 200) return null;
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final temp = (data['main']?['temp']) as num?;
    return temp?.round();
  }
}
