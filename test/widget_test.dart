import 'package:air_quality_monitor/models/air_quality.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('kategori AQI sesuai batas', () {
    expect(AqiLevel.of(50).label, 'Baik');
    expect(AqiLevel.of(51).label, 'Sedang');
    expect(AqiLevel.of(301).label, 'Berbahaya');
  });

  test('parsing JSON', () {
    final data = AirQuality.fromJson({
      'current': {'us_aqi': 42, 'time': '2026-01-01T10:00', 'pm2_5': 8},
      'hourly': {'us_aqi': [40, null]},
    });
    expect(data.aqi, 42);
    expect(data.pollutants['PM2.5'], 8.0);
    expect(data.hourly, [40, null]);
  });
}
