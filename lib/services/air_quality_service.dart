import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/air_quality.dart';

class City {
  final String name;
  final double lat, lon;
  const City(this.name, this.lat, this.lon);
}

const cities = [
  City('Makassar', -5.1477, 119.4327),
  City('Jakarta', -6.2088, 106.8456),
  City('Surabaya', -7.2575, 112.7521),
  City('Bandung', -6.9175, 107.6191),
  City('Medan', 3.5952, 98.6722),
];

class AirQualityService {
  Future<AirQuality> fetch(City city) async {
    final uri = Uri.https('air-quality-api.open-meteo.com', '/v1/air-quality', {
      'latitude': '${city.lat}',
      'longitude': '${city.lon}',
      'current': 'us_aqi,pm2_5,pm10,ozone,nitrogen_dioxide,sulphur_dioxide,carbon_monoxide',
      'hourly': 'us_aqi',
      'forecast_days': '1',
      'timezone': 'auto',
    });
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) throw Exception('Server error ${res.statusCode}');
    return AirQuality.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
