import 'package:flutter/material.dart';
import '../models/air_quality.dart';
import '../services/air_quality_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = AirQualityService();
  City _city = cities.first;
  late Future<AirQuality> _data = _service.fetch(_city);

  Future<void> _reload() async {
    final request = _service.fetch(_city);
    setState(() {
      _data = request;
    });
    try {
      await request;
    } catch (_) {
      // Pesan error ditampilkan oleh FutureBuilder.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Air Quality Monitor'),
        actions: [IconButton(onPressed: _reload, icon: const Icon(Icons.refresh), tooltip: 'Muat ulang')],
      ),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButton<City>(
              isExpanded: true,
              value: _city,
              items: [for (final c in cities) DropdownMenuItem(value: c, child: Text(c.name))],
              onChanged: (c) {
                _city = c!;
                _reload();
              },
            ),
            const SizedBox(height: 16),
            FutureBuilder<AirQuality>(
              future: _data,
              builder: (context, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) {
                  return const Text('Data gagal dimuat. Periksa koneksi internet, lalu tekan muat ulang.');
                }
                return _content(snap.data!);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(AirQuality data) {
    final level = AqiLevel.of(data.aqi);
    const white = TextStyle(color: Colors.white);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: level.color, borderRadius: BorderRadius.circular(24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${data.aqi}', style: white.copyWith(fontSize: 88, fontWeight: FontWeight.w800)),
              Text(level.label, style: white.copyWith(fontSize: 22)),
              const SizedBox(height: 8),
              Text(level.advice, style: white),
              const SizedBox(height: 8),
              Text('US AQI, ${data.time}', style: white),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('Polutan (µg/m³)'),
        for (final p in data.pollutants.entries)
          ListTile(title: Text(p.key), trailing: Text(p.value?.toStringAsFixed(1) ?? '-')),
        const SizedBox(height: 16),
        const Text('AQI per jam hari ini (00.00–23.00)'),
        const SizedBox(height: 8),
        SizedBox(
          height: 120,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < data.hourly.length; i++)
                Expanded(
                  child: Tooltip(
                    message: '$i.00: AQI ${data.hourly[i] ?? '-'}',
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      height: (data.hourly[i] ?? 0).clamp(0, 200) * 0.6,
                      color: AqiLevel.of(data.hourly[i] ?? 0).color,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Sumber data: Open-Meteo / CAMS'),
      ],
    );
  }
}
