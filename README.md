# 🛍️ ShopEase - Aplikasi Toko Online

ShopEase adalah aplikasi toko online sederhana yang dibangun menggunakan **Flutter** sebagai bagian dari Latihan Responsi Praktikum Mobile Programming. Aplikasi ini mengambil data produk dari API Eksternal (dummyjson.com) dan menggunakan Hive sebagai penyimpanan lokal (local storage) untuk fitur keranjang belanja.

## 📂 Struktur Folder Project

Seluruh source code aplikasi berada di dalam folder `lib/`. Berikut adalah penjelasan detail mengenai struktur foldernya:

```text
lib/
├── main.dart                          # Entry point aplikasi, inisialisasi Hive, dan Splash Router (pengecekan session login)
├── models/                            # Folder berisi model data (Blueprint/Class)
│   ├── cart_item_model.dart           # Model untuk item di dalam keranjang belanja (mendukung Hive)
│   ├── cart_item_model.g.dart         # File TypeAdapter Hive yang di-generate untuk model CartItem
│   └── product_model.dart             # Model untuk mapping data produk dari JSON API DummyJSON
├── screens/                           # Folder berisi file UI/tampilan halaman aplikasi (Views)
│   ├── cart_screen.dart               # Halaman Keranjang Belanja (menampilkan item per user & total harga)
│   ├── detail_screen.dart             # Halaman Detail Produk (gambar, info harga diskon, tombol add to cart & qty)
│   ├── home_screen.dart               # Halaman Utama (menampilkan daftar produk dari API, dan badge keranjang)
│   ├── login_screen.dart              # Halaman Login (validasi username & password NIM)
│   ├── main_screen.dart               # Halaman pembungkus Bottom Navigation Bar (Home & Profile)
│   └── profile_screen.dart            # Halaman Profil (info user login & tombol logout)
├── services/                          # Folder berisi logic bisnis untuk integrasi data (Controllers/Services)
│   ├── api_service.dart               # Service untuk melakukan HTTP GET request ke dummyjson.com
│   ├── auth_service.dart              # Service autentikasi login & logout menggunakan SharedPreferences
│   └── cart_service.dart              # Service CRUD keranjang belanja ke local storage menggunakan Hive
└── widgets/                           # Folder berisi reusable komponen UI
    └── product_card.dart              # Widget kartu produk yang digunakan di Home Screen
```

## ✨ Fitur Aplikasi

- **Login & Session Management**: User dapat login dengan username bebas dan password berupa NIM. Session disimpan dengan `SharedPreferences` sehingga tidak perlu login ulang saat aplikasi ditutup.
- **Daftar Produk**: Menampilkan list produk secara dinamis dari API `https://dummyjson.com/products`.
- **Detail Produk**: Menampilkan detail lengkap produk, harga coret (diskon), dan pemilihan kuantitas barang.
- **Keranjang Belanja (Per-User)**: Item yang dimasukkan ke keranjang disimpan secara lokal di device menggunakan `Hive`. Data keranjang bersifat *per-user*, artinya keranjang user A akan berbeda dengan user B pada perangkat yang sama.
- **Manajemen Keranjang**: Fitur hapus item dari keranjang (swipe to delete atau klik tombol) dan perhitungan total harga secara otomatis.
- **Profil User**: Menampilkan informasi username yang sedang login dan fitur Logout.

## 🛠️ Library (Dependencies) yang Digunakan

- `http`: Untuk melakukan request jaringan ke eksternal API.
- `hive` & `hive_flutter`: Database NoSQL lokal yang sangat cepat untuk menyimpan data keranjang belanja.
- `shared_preferences`: Untuk menyimpan session login secara persisten.
- `google_fonts`: Untuk menggunakan font kustom modern (Poppins).

## 🚀 Cara Menjalankan Project

1. Pastikan Anda sudah menginstal Flutter SDK.
2. Clone repository ini.
3. Buka terminal di direktori project dan jalankan perintah berikut untuk mengunduh semua library:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi di emulator atau device fisik:
   ```bash
   flutter run
   ```
