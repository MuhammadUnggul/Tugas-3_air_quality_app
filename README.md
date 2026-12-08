# Air Quality Monitor

Aplikasi Flutter untuk memantau kualitas udara di beberapa kota di Indonesia.

## Fitur
- Nilai US AQI terkini dengan warna, kategori, dan saran kesehatan
- Konsentrasi PM2.5, PM10, O₃, NO₂, SO₂, dan CO
- Grafik AQI per jam untuk hari ini (termasuk prakiraan)
- Pilihan kota: Makassar, Jakarta, Surabaya, Bandung, Medan
- Tarik untuk memuat ulang

## Teknologi
- Flutter dan Dart, editor Visual Studio Code
- Package `http`
- [Open-Meteo Air Quality API](https://open-meteo.com/en/docs/air-quality-api), tanpa API key (data CAMS, lisensi CC BY 4.0)

## Menjalankan
1. Pasang Flutter SDK serta ekstensi Flutter di VS Code.
2. Buka folder proyek di VS Code, lalu di terminal:

```bash
flutter create .
flutter pub get
flutter run
```

`flutter create .` membuat folder platform (android, ios, web, dll).

Untuk APK rilis, tambahkan baris ini di `android/app/src/main/AndroidManifest.xml`, di atas `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Pengujian
```bash
flutter test
```

## Struktur
```
lib/
  main.dart       titik masuk dan tema
  models/         data AQI dan kategorinya
  services/       pemanggilan API dan daftar kota
  screens/        tampilan utama
test/             unit test
docs/             rencana pengembangan
```

## Keterbatasan
Data berasal dari model atmosfer, bukan sensor di lokasi, sehingga bisa berbeda dengan stasiun pemantau resmi.
