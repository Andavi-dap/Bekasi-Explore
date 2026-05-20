# DOKUMEN DESKRIPSI APLIKASI
**Mata Kuliah: Media Digital Interaktif (Project Flutter)**

---

## 1. Identitas Mahasiswa
*   **Nama:** [Isi Nama Anda di Sini]
*   **NIM:** [Isi NIM Anda di Sini]
*   **Kelas:** [Isi Kelas Anda di Sini]
*   **Program Studi:** [Isi Program Studi Anda di Sini]

---

## 2. Nama Aplikasi
Aplikasi yang dikembangkan diberi nama: **Bekasi Explore**

---

## 3. Latar Belakang
Kabupaten dan Kota Bekasi memiliki berbagai potensi pariwisata yang menarik, mulai dari keindahan alam tersembunyi (seperti Curug Parigi, Pantai Muara Beting), wisata sejarah dan budaya (seperti Gedung Juang 45, Saung Ranggon), tempat rekreasi modern keluarga (seperti Go! Wet Waterpark, Waterboom Lippo Cikarang), hingga kuliner khas lokal yang legendaris (seperti Gabus Pucung dan Sate Sapi Tambun). Namun, di kalangan masyarakat luas, Bekasi sering kali kurang dikenal sebagai destinasi wisata dan terkadang mengalami bias informasi atau stereotipe negatif.

Kurangnya media informasi yang interaktif, menarik, dan mudah diakses di perangkat mobile membuat potensi wisata ini belum tereksplorasi secara maksimal. Oleh karena itu, aplikasi **Bekasi Explore** dikembangkan sebagai solusi media digital interaktif berbasis mobile. Aplikasi ini hadir untuk mengubah cara pengguna mencari, mempelajari, menyimpan destinasi favorit, hingga menyimulasikan perjalanan wisata di Bekasi secara praktis, menyenangkan, dan informatif.

---

## 4. Tujuan Aplikasi
Aplikasi ini dirancang dengan beberapa tujuan utama:
1.  **Aspek Edukasi dan Informasi Interaktif:** Menyajikan informasi lengkap mengenai destinasi wisata Bekasi secara dinamis, menarik, dan edukatif bagi masyarakat umum serta wisatawan.
2.  **Promosi Pariwisata Lokal:** Mempromosikan keanekaragaman wisata alam, budaya, rekreasi, dan kuliner khas Bekasi agar lebih dikenal luas.
3.  **Gamifikasi Interaktif:** Meningkatkan keterlibatan (engagement) pengguna melalui fitur kuis interaktif berhadiah poin guna menguji dan memperluas wawasan mereka seputar Bekasi.
4.  **Simulasi Perjalanan:** Memudahkan pengguna dalam menyimulasikan pemesanan tiket wisata dan melacak rute perjalanan secara langsung melalui integrasi navigasi eksternal.

---

## 5. Deskripsi Umum Aplikasi
**Bekasi Explore** adalah aplikasi mobile berbasis Flutter yang bertindak sebagai pemandu wisata digital interaktif untuk wilayah Bekasi dan sekitarnya. Target pengguna aplikasi ini adalah pelajar, wisatawan lokal, masyarakat Bekasi, serta publik umum yang ingin mengenal potensi daerah Bekasi.

Aplikasi ini mengelompokkan destinasi ke dalam 4 kategori utama: **Alam, Rekreasi, Budaya, dan Kuliner**. Pengguna dapat menjelajahi daftar destinasi rekomendasi, mencari tempat tertentu, menandai destinasi favorit, menyimulasikan pemesanan tiket masuk, melihat lokasi sebaran destinasi pada peta, serta menguji pengetahuan mereka melalui kuis interaktif bernama *"Bekasi Challenge"*. Aplikasi ini dirancang responsif, mengutamakan estetika modern yang premium (bersih, dinamis, dan terstruktur), serta menggunakan penyimpanan lokal persisten agar data pengguna tetap tersimpan dengan aman.

---

## 6. Fitur Utama
Aplikasi **Bekasi Explore** dilengkapi dengan fitur-fitur interaktif berikut:

1.  **Halaman Home (Dashboard Utama):**
    *   *Search Bar:* Membantu pengguna mencari lokasi wisata berdasarkan nama atau lokasi secara *real-time*.
    *   *Category Chips:* Tab kategori interaktif (Alam, Kuliner, Budaya) dengan efek transisi mikro-animasi (*hover/scale effect*) untuk memfilter destinasi secara cepat.
    *   *Destinasi Rekomendasi:* Slider horizontal kartu destinasi yang dilengkapi dengan tombol penanda favorit langsung.
    *   *Quiz Banner:* Akses cepat menuju kuis interaktif *"Quiz of Bekasi"*.
    *   *Menu Navigasi Cepat:* Shortcut khusus untuk mengakses menu "Maps" dan "Ticket Saya".
    *   *Side Drawer (App Drawer):* Menu navigasi samping untuk berpindah antar halaman secara terstruktur.

2.  **Halaman Kategori (Category Page):**
    *   Menampilkan seluruh daftar destinasi wisata secara spesifik berdasarkan kategori yang dipilih pengguna (misal: hanya kuliner atau hanya alam) dalam bentuk list kartu yang rapi.

3.  **Halaman Detail Wisata (Detail Page):**
    *   *Draggable Scrollable Sheet:* Desain lembar informasi bawah yang dapat ditarik ke atas/bawah secara mulus untuk membaca informasi detail.
    *   *Informasi Destinasi:* Menampilkan foto cover beresolusi tinggi, nama lokasi, alamat, nilai rating bintang, serta penjelasan deskriptif lengkap.
    *   *Simulasi Pemesanan Tiket:* Tombol interaktif untuk memesan tiket dengan dialog konfirmasi, yang setelah dipesan akan disimpan ke memori penyimpanan lokal aplikasi.

4.  **Halaman Maps (Map Discovery):**
    *   *Section Top Pick:* Menyorot destinasi unggulan dengan gambar latar belakang besar dan tombol "Rute Sekarang".
    *   *Penyaring Kategori:* Memfilter lokasi peta berdasarkan kategori (Semua, Alam, Kuliner, Budaya, Rekreasi).
    *   *Discovery Grid:* Grid card interaktif yang menampilkan rating dan tombol navigasi langsung.
    *   *Integrasi Rute Nyata:* Menggunakan paket `url_launcher` untuk membuka koordinat koordinat riil destinasi langsung di aplikasi Google Maps eksternal pada smartphone pengguna.

5.  **Halaman Favorit (Favorites Page):**
    *   Menampilkan daftar destinasi yang telah ditandai suka oleh pengguna. Didukung oleh `FavoriteService` berbasis penyimpanan lokal persisten.

6.  **Halaman Ticket Saya (My Tickets Page):**
    *   Menampilkan semua tiket yang berhasil disimulasikan pembelinya dari halaman detail wisata. Tiket dikelompokkan dengan rapi lengkap dengan status dan detail tempat.

7.  **Halaman Profil (Profile Page):**
    *   Menampilkan avatar pengguna, info nama, email, kelas, serta total perolehan poin yang dikumpulkan dari hasil kuis. Dilengkapi tombol untuk edit profil.

---

## 7. Deskripsi Fitur Kuis (Bekasi Challenge)
Fitur kuis dirancang sebagai elemen gamifikasi utama untuk mengedukasi sekaligus menghibur pengguna:
*   **Jenis Soal:** Pilihan ganda (*Multiple Choice*) yang terdiri dari 5 butir pertanyaan menantang seputar geografi, budaya, dan pariwisata Bekasi (seperti sebutan Mini Niagara untuk Curug Parigi, lokasi ekosistem mangrove di Pantai Muara Beting, dan lainnya). Setiap pertanyaan dilengkapi gambar latar belakang yang relevan dan imersif.
*   **Mekanisme Penilaian:**
    *   Setiap jawaban yang benar akan diakumulasi ke dalam variabel skor.
    *   Setiap jawaban yang benar bernilai 100 poin (Maksimal 500 poin jika semua benar).
    *   Poin yang diperoleh di akhir kuis akan ditambahkan ke akumulasi poin profil pengguna secara persisten menggunakan `SharedPreferences`.
*   **Feedback kepada Pengguna:**
    *   *Feedback Visual Instan:* Ketika pengguna memilih salah satu opsi jawaban, sistem akan langsung memberikan warna: hijau dengan ikon centang ($\checkmark$) untuk jawaban benar, dan merah dengan ikon silang ($\times$) untuk jawaban salah yang dipilih pengguna.
    *   *Predikat Dinamis:* Di halaman hasil (*Result Page*), pengguna disapa dengan predikat unik berdasarkan persentase jawaban benar:
        *   **Skor 100%:** *"Lo Anak Bekasi Banget! 🔥"* (Pengetahuan lo soal Bekasi ngeri bener bos!)
        *   **Skor $\ge$ 70%:** *"Lumayan Bekasi 👏"* (Dikit lagi jadi warga teladan nih!)
        *   **Skor < 70%:** *"Kurang Bekasi Nih 💪"* (Mainnya kurang jauh, pulangnya kurang malem!)
    *   *Informasi Poin:* Muncul Snackbar di bagian bawah layar menginformasikan keberhasilan mendapatkan poin baru (Contoh: *"Selamat! Kamu dapat +500 Points 🎉"*).
*   **Navigasi Soal:**
    *   *Progress Bar:* Garis indikator linear (`LinearProgressIndicator`) di bagian atas menunjukkan persentase kemajuan kuis pengguna secara dinamis (misal: 20%, 40%, dst).
    *   *State Control:* Tombol "LANJUT" baru akan aktif setelah pengguna memilih salah satu opsi, mencegah pengguna melewati soal tanpa menjawab.
    *   Pada pertanyaan terakhir, tombol otomatis berubah menjadi "LIHAT HASIL" untuk mengarahkan pengguna ke halaman ringkasan skor.

---

## 8. Teknologi yang Digunakan
1.  **Framework Utama:** Flutter (Software Development Kit dari Google untuk pengembangan aplikasi multiplatform secara cepat dan responsif).
2.  **Bahasa Pemrograman:** Dart (Mendukung pemrograman berorientasi objek yang optimal untuk performa UI yang mulus).
3.  **State Management & Widget Lifecycle:** `StatefulWidget` & `StatelessWidget` bawaan Flutter dengan manipulasi `setState()` untuk pembaruan UI yang responsif dan ringan.
4.  **Local Storage (Penyimpanan Lokal):** `shared_preferences` (Digunakan untuk menyimpan data profil, daftar wisata favorit, simulasi tiket pesanan, dan akumulasi poin kuis pengguna secara offline dan persisten).
5.  **External Library / Package:** `url_launcher` (Digunakan untuk memicu pembukaan rute Google Maps secara eksternal lewat tautan web/deep link).
6.  **Assets & Network Media:** Integrasi gambar melalui `Image.network` untuk memuat visualisasi tempat wisata secara dinamis.

---

## 9. Desain dan UI/UX
*   **Warna (Color Palette):**
    *   *Primary Color:* Hijau Tua Premium (`#0F6E4F`), merepresentasikan kesegaran alam, kenyamanan, serta identitas pariwisata yang ramah lingkungan.
    *   *Accent Colors:* Hijau Mint Gradasi (`#6DD5A3` ke `#4CAF82`) untuk banner kuis, Kuning Emas (`#FACC15`) untuk badge penanda rating, dan Biru Cerah (`#2196F3`) sebagai elemen filter aksen.
    *   *Background:* Putih Abu-abu Bersih (`#F5F6FA`) untuk memberikan kontras yang nyaman bagi mata.
*   **Layout:**
    *   Mengadopsi pendekatan *Card-based Design* dengan sudut melengkung halus (*rounded corners* beradius 15–30 piksel) guna memberikan kesan premium dan modern.
    *   Struktur hierarki visual yang jelas menggunakan Grid, horizontal List, dan Draggable Sheets untuk memaksimalkan area pandang pada layar smartphone.
*   **Kemudahan Penggunaan (Usability):**
    *   Sistem navigasi terpadu melalui *Bottom Navigation Bar* untuk akses cepat ke 4 pilar utama aplikasi: Home, Map, Quiz, dan Profile.
    *   Tombol aksi yang kontras dan berukuran ergonomis untuk kenyamanan ketukan jari pengguna.
    *   *Micro-interactions:* Efek pembesaran skala (*scaling animation*) saat kategori wisata ditekan untuk memberikan feedback sensoris yang memuaskan bagi pengguna.

---

## 10. Alur Penggunaan Aplikasi (User Flow)
Secara runut, berikut adalah langkah penggunaan aplikasi oleh pengguna:
```
[User Membuka Aplikasi] 
          │
          ▼
[Halaman Utama / Home Dashboard]
   ├──► Melakukan Pencarian Wisata via Search Bar
   ├──► Memilih Chip Kategori (Alam, Budaya, Kuliner) -> Membuka Halaman Kategori
   ├──► Menandai Wisata sebagai Favorit (Disimpan di Halaman Favorites)
   ├──► Mengklik Shortcut "Maps" atau "Ticket Saya"
   │
   ▼ (Mengklik Salah Satu Wisata)
[Halaman Detail Destinasi] 
   ├──► Membaca Deskripsi, Rating, dan Lokasi
   └──► Menentan "Pesan Tiket Sekarang" -> Dialog Konfirmasi -> Masuk ke "Ticket Saya"
   
   ▼ (Pindah ke Tab Map)
[Map Discovery Page] 
   ├──► Memilih Kategori Lokasi Wisata
   └──► Menekan "Rute Sekarang" -> Membuka Google Maps Eksternal via URL Launcher
   
   ▼ (Pindah ke Tab Quiz)
[Kuis Bekasi Challenge]
   ├──► Menjawab 5 Soal Pilihan Ganda secara Berurutan (Melihat Feedback Instan)
   └──► Menyelesaikan Kuis -> Halaman Result -> Mendapat Poin -> Poin bertambah di Profil
```

---

## 11. Kelebihan Aplikasi
1.  **Pengalaman Gamifikasi yang Imersif:** Fitur kuis tidak hanya sekadar teks biasa, melainkan memiliki feedback visual instan (hijau/merah), progress bar dinamis, dan perolehan poin nyata yang memotivasi pengguna untuk terus belajar tentang Bekasi.
2.  **Navigasi Peta yang Fungsional:** Integrasi langsung dengan Google Maps riil menggunakan koordinat lintang-bujur (*latitude-longitude*) asli lewat `url_launcher` memastikan aplikasi ini benar-benar dapat diandalkan untuk bepergian.
3.  **Simulasi Alur Tiket yang Lengkap:** Membantu meniru ekosistem aplikasi pemesanan tiket asli dari tahap pemilihan wisata, konfirmasi pemesanan, dialog sukses, hingga penyimpanan tiket di halaman khusus.
4.  **Penyimpanan Data Handal:** Penggunaan SharedPreferences menjaga preferensi favorit pengguna, koleksi tiket, akumulasi poin, dan data profil tetap utuh meskipun aplikasi ditutup paksa atau perangkat dinyalakan ulang.
5.  **Desain UI Estetis Premium:** Menggunakan skema warna hijau eksklusif yang harmonis, animasi mikro, transisi yang halus, serta tata letak modern yang jauh dari kesan kaku.

---

## 12. Kekurangan Aplikasi
1.  **Keterbatasan Sumber Data (Masih Statis):** Informasi tempat wisata dan butir soal kuis masih disimpan secara lokal (*hardcoded*) dalam file data Dart (`wisata_data.dart`). Belum terhubung dengan basis data cloud (seperti Firebase Firestore atau Web API) yang memungkinkan pembaruan data secara dinamis tanpa perlu memperbarui aplikasi.
2.  **Fitur Peta Belum Terintegrasi Penuh (Embedded):** Peta interaktif belum dirender secara langsung di dalam aplikasi (misal menggunakan *Google Maps SDK* atau *Flutter Map*), melainkan masih dialihkan ke aplikasi Google Maps eksternal.
3.  **Simulasi Transaksi Tanpa Integrasi Pembayaran:** Proses pemesanan tiket masih bersifat simulasi murni, belum terintegrasi dengan Payment Gateway riil (seperti Midtrans) atau sistem e-wallet untuk pembayaran tiket sungguhan.

---

## 13. Metode Pengembangan Aplikasi
Aplikasi ini dikembangkan menggunakan metode **SDLC (Software Development Life Cycle)** dengan model **Waterfall** yang terstruktur secara linier. Model ini sangat cocok untuk pengerjaan proyek akademik semesteran karena tahapannya yang jelas dan sistematis:

```mermaid
graph TD
    A[1. Analisis Kebutuhan / Requirements] --> B[2. Perancangan Sistem & Desain UI/UX]
    B --> C[3. Implementasi / Pengkodean Flutter]
    C --> D[4. Pengujian / Testing & Debugging]
    D --> E[5. Integrasi & Deployment]
    style A fill:#D1E7DD,stroke:#0F6E4F,stroke-width:2px
    style B fill:#D1E7DD,stroke:#0F6E4F,stroke-width:2px
    style C fill:#D1E7DD,stroke:#0F6E4F,stroke-width:2px
    style D fill:#D1E7DD,stroke:#0F6E4F,stroke-width:2px
    style E fill:#D1E7DD,stroke:#0F6E4F,stroke-width:2px
```

*   **Tahap 1: Analisis Kebutuhan (Requirements Analysis):** Mengumpulkan informasi mengenai destinasi populer di Bekasi, kebutuhan pengguna akan navigasi rute, serta konsep kuis sebagai media interaktif.
*   **Tahap 2: Perancangan Sistem & UI/UX (Design):** Merancang arsitektur aplikasi (pemisahan layer UI, model data, dan servis lokal) serta mendesain konsep antarmuka pengguna (wireframe, skema warna hijau `#0F6E4F`, dan tata letak halaman).
*   **Tahap 3: Implementasi (Coding):** Menulis kode program menggunakan Flutter dan Dart untuk mewujudkan seluruh halaman, widget pendukung, layout responsif, serta service penyimpanan lokal (`SharedPreferences`).
*   **Tahap 4: Pengujian (Testing):** Melakukan pengujian fungsionalitas tombol, filter kategori, alur kuis, penyimpanan poin, dan simulasi pemesanan tiket untuk memastikan tidak terjadi bug atau kegagalan navigasi.
*   **Tahap 5: Integrasi & Deployment:** Merapikan struktur folder project, melakukan build aplikasi ke format APK untuk siap diinstalkan ke smartphone Android dosen penguji.

---

## 14. Perancangan Fitur (Use Case Diagram)
Berikut adalah gambaran interaksi antara **Pengguna (User)** dengan sistem aplikasi **Bekasi Explore** melalui Use Case Diagram:

```mermaid
usecaseDiagram
    actor Pengguna as "Pengguna (Wisatawan/Pelajar)"
    
    package Aplikasi_Bekasi_Explore {
        usecase UC_Cari_Wisata as "Mencari Destinasi Wisata"
        usecase UC_Filter_Kategori as "Memfilter Kategori Wisata"
        usecase UC_Detail_Wisata as "Melihat Detail & Deskripsi Wisata"
        usecase UC_Favorit as "Menandai Favorit Destinasi"
        usecase UC_Pesan_Tiket as "Simulasi Pemesanan Tiket"
        usecase UC_Rute_Map as "Mencari Rute (Google Maps)"
        usecase UC_Kuis as "Mengerjakan Kuis Bekasi Challenge"
        usecase UC_Poin as "Mendapatkan Poin & Update Profil"
    }

    Pengguna --> UC_Cari_Wisata
    Pengguna --> UC_Filter_Kategori
    Pengguna --> UC_Detail_Wisata
    Pengguna --> UC_Favorit
    Pengguna --> UC_Pesan_Tiket
    Pengguna --> UC_Rute_Map
    Pengguna --> UC_Kuis
    
    UC_Detail_Wisata <.. UC_Pesan_Tiket : <<extend>>
    UC_Kuis ..> UC_Poin : <<include>>
```

**Penjelasan Aktor & Use Case:**
*   **Aktor Pengguna:** Memiliki akses ke seluruh menu di dalam aplikasi.
*   **Use Case:**
    *   *Mencari Destinasi & Memfilter Kategori:* Membantu menyortir informasi tempat wisata di halaman Home/Kategori.
    *   *Melihat Detail Wisata:* Pengguna melihat gambar, nilai rating, deskripsi tempat. Dari sini pengguna dapat memilih untuk *Pemesanan Tiket* (Hubungan Extend).
    *   *Menandai Favorit:* Menyimpan wisata terpilih ke daftar pribadi pengguna.
    *   *Mencari Rute (Map):* Mengalihkan koordinat wisata ke aplikasi peta untuk navigasi jalan.
    *   *Mengerjakan Kuis:* Pengguna menjawab soal-soal, dan secara otomatis sistem akan menghitung perolehan poin serta memperbarui status profil pengguna (Hubungan Include).

---

## 15. Perancangan Visual Design (Wireframe & Prototype)

### a. Desain Wireframe & Layout Komponen Halaman

Berikut merupakan representasi tata letak komponen visual utama pada layar aplikasi (*Wireframe Layout*):

#### 1. Halaman Home (Dashboard)
```
┌────────────────────────────────────────┐
│  [=] Drawer       Bekasi Explore   (O) │ <-- Header (Title & Profile Avatar)
│                                        │
│  Explore Bekasi!                       │ <-- Greeting Text
│  "Bekasi kite KEREN, nyok..."          │
│                                        │
│  ┌─────────────────────────┐  ┌──────┐ │
│  │ 🔍 Mau kemana nih kite? │  │ [::] │ │ <-- Search Bar + Filter Button
│  └─────────────────────────┘  └──────┘ │
│                                        │
│  [ Alam ]   [ Kuliner ]   [ Budaya ]   │ <-- Category Chips (Horizontal Scroll)
│                                        │
│  Destinasi Rekomendasi    Lihat Semua  │
│  ┌──────────────┐ ┌──────────────┐     │
│  │ [Gambar] (♥) │ │ [Gambar] (♥) │     │ <-- Featured Cards (Horizontal Scroll)
│  │ Curug Parigi │ │ Hutan Bambu  │     │     dengan Favorite Button overlay
│  └──────────────┘ └──────────────┘     │
│  ┌───────────────────────────────────┐ │
│  │ Quiz of Bekasi                    │ │
│  │ Seberapa Bekasi Lo?    [ Mulai ]  │ │ <-- Quiz Promo Widget (Gradient Green)
│  └───────────────────────────────────┘ │
│  ┌─────────────────┐ ┌───────────────┐ │
│  │   [Map Icon]    │ │ [Ticket Icon] │ │ <-- Shortcut Cards (Maps & My Tickets)
│  │      Maps       │ │  Ticket Saya  │ │
│  └─────────────────┘ └───────────────┘ │
│                                        │
│  [Home]      [Map]     [Quiz]   [Prof] │ <-- Bottom Navigation Bar (Deep Green)
└────────────────────────────────────────┘
```

#### 2. Halaman Kuis (Bekasi Challenge)
```
┌────────────────────────────────────────┐
│  [X] Close                Skor: [ 200] │ <-- Header Kuis
│                                        │
│         [ GAMBAR IMMERSIVE ]           │
│        [ LOKASI WISATA BEKASI ]        │ <-- Immersive Latar Belakang Gambar
│                                        │
│            BEKASI CHALLENGE            │
│  "Curug mana di Bekasi yang dijuluki   │ <-- Teks Soal Kuis
│         sebagai Mini Niagara?"         │
│                                        │
│  ██████████░░░░░░░░░░░░░░░░░░░░░  40%  │ <-- Progress Bar Kuis Dinamis
│                                        │
│  ┌───────────────────────────────────┐ │
│  │ (A) Curug Cigamea                 │ │
│  ├───────────────────────────────────┤ │
│  │ (B) Curug Parigi        [✓] Hijau │ │ <-- Pilihan Jawaban dengan Visual Feedback
│  ├───────────────────────────────────┤ │
│  │ (C) Curug Cilember                │ │
│  ├───────────────────────────────────┤ │
│  │ (D) Curug Bidadari                │ │
│  └───────────────────────────────────┘ │
│  ┌───────────────────────────────────┐ │
│  │              LANJUT               │ │ <-- Tombol Navigasi Soal (Aktif setelah pilih)
│  └───────────────────────────────────┘ │
└────────────────────────────────────────┘
```

#### 3. Halaman Detail Wisata (Draggable Bottom Sheet)
```
┌────────────────────────────────────────┐
│  (<) Back                              │ <-- Tombol Kembali mengambang
│                                        │
│          [ COVER IMAGE ]               │ <-- Foto Utama Destinasi
│                                        │
│ ┌────────────────────────────────────┐ │
│ │               [====]               │ │ <-- Drag Indicator (Bottom Sheet)
│ │                                    │ │
│ │ Curug Parigi                       │ │ <-- Nama Destinasi Wisata
│ │ 📍 Bantargebang, Kota Bekasi       │ │ <-- Lokasi
│ │ ⭐ 4.6                             │ │ <-- Rating
│ │                                    │ │
│ │ Deskripsi                          │ │
│ │ Air terjun unik yang dijuluki      │ │ <-- Paragraf Deskripsi Wisata
│ │ Niagara Mini di perbatasan Bekasi. │ │
│ │                                    │ │
│ │ ┌────────────────────────────────┐ │ │
│ │ │      Pesan Tiket Sekarang      │ │ │ <-- Tombol Interaktif Pemesanan Tiket
│ │ └────────────────────────────────┘ │ │
│ └────────────────────────────────────┘ │
└────────────────────────────────────────┘
```

### b. Alur Prototype & Transisi Antarmuka
Aplikasi ini menerapkan konsep transisi modern untuk menjamin kepuasan pengguna (*UX Delight*):
1.  **Dinamika Bottom Sheet:** Pada halaman detail, lembar informasi didesain menggunakan `DraggableScrollableSheet` sehingga pengguna dapat menarik layar informasi ke atas untuk memperluas teks deskripsi, atau menutupnya kembali ke bawah untuk fokus melihat keindahan foto destinasi.
2.  **Sistem Feedback Kuis:** Ketika pengguna menekan salah satu opsi di halaman kuis, sistem tidak memuat halaman baru tetapi secara instan mengubah warna kartu opsi (Animasi Fade-in warna Hijau/Red) lengkap dengan penggantian huruf pilihan (A, B, C, D) menjadi ikon centang atau silang, memberikan kepastian informasional yang interaktif bagi pengguna.
3.  **Responsivitas Navigasi Bawah (Bottom Navigation Bar):** Menu bawah terintegrasi penuh ke dalam `MainPage` dengan transisi pergantian halaman instan yang menjaga state scroll tetap tersimpan di memori perangkat, menghasilkan perpindahan menu yang responsif dan hemat daya baterai.
