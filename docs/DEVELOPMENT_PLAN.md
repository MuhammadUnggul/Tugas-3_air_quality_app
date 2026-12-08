# Development Plan: Air Quality Monitor

## Latar belakang
Saya ingin membuat aplikasi sederhana agar kondisi udara di suatu kota mudah dipahami, bukan hanya berupa angka.

## Tujuan
- Menampilkan AQI dan polutan utama dengan jelas
- Memberi saran singkat sesuai kategori
- Belajar konsumsi REST API dan pengelolaan state di Flutter

## Tahapan
| Tahap | Pekerjaan | Hasil |
|---|---|---|
| 1. Analisis | Menentukan fitur dan sumber data | Daftar fitur, Open-Meteo dipilih |
| 2. Desain | Merancang satu layar utama | Susunan: kota, AQI, polutan, grafik |
| 3. Setup | Menyiapkan Flutter dan VS Code | Proyek kosong berjalan |
| 4. Model | Parsing JSON dan kategori AQI | `air_quality.dart` |
| 5. Service | Request HTTP dan timeout | `air_quality_service.dart` |
| 6. UI | Layar utama, loading, error, grafik | `home_screen.dart` |
| 7. Pengujian | Unit test dan uji manual | Daftar bug dan perbaikan |

## Keputusan teknis
- `setState` dan `FutureBuilder` cukup untuk satu layar.
- Grafik dibuat dari widget bawaan agar dependensi sedikit.
- Open-Meteo dipilih karena tidak memerlukan API key.

## Pengembangan lanjutan
- Lokasi otomatis lewat GPS
- Pencarian kota
- Notifikasi saat AQI tinggi
- Penyimpanan data terakhir untuk mode offline
