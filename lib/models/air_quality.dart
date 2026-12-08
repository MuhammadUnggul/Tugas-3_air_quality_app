import 'package:flutter/material.dart';

class AirQuality {
  final int aqi;
  final String time;
  final Map<String, double?> pollutants;
  final List<int?> hourly;

  const AirQuality({required this.aqi, required this.time, required this.pollutants, required this.hourly});

  static const _labels = {
    'pm2_5': 'PM2.5',
    'pm10': 'PM10',
    'ozone': 'Ozon (O₃)',
    'nitrogen_dioxide': 'NO₂',
    'sulphur_dioxide': 'SO₂',
    'carbon_monoxide': 'CO',
  };

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final aqi = current['us_aqi'] as num?;
    if (aqi == null) throw const FormatException('Data AQI tidak tersedia');
    final hourly = (json['hourly']?['us_aqi'] as List?) ?? [];
    return AirQuality(
      aqi: aqi.round(),
      time: (current['time'] as String).replaceFirst('T', ' '),
      pollutants: {
        for (final e in _labels.entries) e.value: (current[e.key] as num?)?.toDouble(),
      },
      hourly: hourly.map((v) => (v as num?)?.round()).toList(),
    );
  }
}

class AqiLevel {
  final String label;
  final String advice;
  final Color color;
  const AqiLevel(this.label, this.advice, this.color);

  static AqiLevel of(int aqi) {
    if (aqi <= 50) return const AqiLevel('Baik', 'Aman untuk beraktivitas di luar.', Color(0xFF2E7D4F));
    if (aqi <= 100) return const AqiLevel('Sedang', 'Kelompok sensitif perlu memperhatikan gejala.', Color(0xFF8A6D00));
    if (aqi <= 150) return const AqiLevel('Tidak sehat bagi kelompok sensitif', 'Kelompok sensitif kurangi aktivitas luar.', Color(0xFFB85C00));
    if (aqi <= 200) return const AqiLevel('Tidak sehat', 'Kurangi aktivitas luar dan gunakan masker.', Color(0xFFC62828));
    if (aqi <= 300) return const AqiLevel('Sangat tidak sehat', 'Hindari aktivitas di luar.', Color(0xFF6A1B7A));
    return const AqiLevel('Berbahaya', 'Tetap di dalam ruangan dan tutup jendela.', Color(0xFF6D1B1B));
  }
}
