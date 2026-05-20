# bekasi_explore

A Flutter travel guide app for Bekasi with destination browsing, maps, favorites, and quiz features.

## Fitur Utama

- Home page dengan pencarian dan kategori destinasi
- Daftar favorit yang disimpan secara lokal
- Detail wisata lengkap dengan fasilitas, jam buka, dan tips
- Halaman peta (dengan Google Maps API key tersimpan di `local.properties`)
- Quiz Bekasi dengan soal acak dan feedback jawaban

## Perbaikan yang sudah diterapkan

- Quiz menggunakan model `QuizQuestion` typed, sehingga lebih mudah dikembangkan
- Gambar kuis dimuat dari asset lokal (`assets/images/`), mengurangi ketergantungan koneksi internet
- Home page menampilkan indikator loading dan fallback image saat `Image.network` gagal
- Result page menampilkan skor dan poin yang didapat secara jelas
- Asset folder `assets/images/` telah diregistrasi di `pubspec.yaml`

## Cara Menjalankan

1. Pastikan Flutter SDK sudah terpasang
2. Buka folder project
3. Jalankan:
   ```bash
   flutter pub get
   flutter run
   ```

## Catatan

- Pastikan `local.properties` berisi `GOOGLE_MAPS_API_KEY` untuk fitur peta Android.
- Jika ingin menambahkan gambar baru, taruh ke `assets/images/` dan jalankan ulang `flutter pub get`.
