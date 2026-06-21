# SpaceNews Core

SpaceNews Core adalah project Flutter untuk tugas remedial PAB dengan tema Advanced International News Portal. Aplikasi memakai Spaceflight News API, Firebase Authentication, Firebase Firestore, dan SharedPreferences untuk session lokal.

## Fitur yang Sudah Dibuat

1. Splash Screen
   - Delay tepat 3 detik.
   - Menampilkan logo aplikasi.
   - Menampilkan CircularProgressIndicator.
   - Mengecek session dari Firebase Authentication dan SharedPreferences.

2. Halaman Daftar
   - Logo.
   - Nama.
   - Email.
   - Password.
   - Button `Daftar`.
   - Button `Apakah sudah punya akun? Login`.

3. Halaman Forgot Password
   - Email.
   - Button `Send to email`.
   - Menggunakan fitur reset password Firebase Authentication.

4. Halaman Login
   - Logo.
   - Email.
   - Password.
   - Button `Forgot Password?`.
   - Button `Login`.

5. Welcome Page
   - Teks `Welcome to SpaceNews Core Application`.
   - Gambar ilustrasi jurnalisme dari internet.
   - Button masuk ke halaman utama.

6. Home Page
   - Menggunakan Scaffold.
   - Terhubung dengan BottomNavigationBar melalui `NavigationBar` Material 3.
   - Menu aktif: Home, Favorite, Notification, Profile.
   - Menampilkan banner Headline News.
   - Menampilkan daftar berita dinamis dari API.
   - Kartu berita bisa ditekan dan membawa objek artikel ke Detail Page.

7. Detail Page
   - Layout vertikal dan dapat digulir.
   - Menampilkan foto berita ukuran besar.
   - Menampilkan judul lengkap.
   - Menampilkan media penerbit.
   - Menampilkan ringkasan atau `summary`.
   - Icon hati pada AppBar.
   - Icon berubah merah saat artikel tersimpan sebagai favorite.
   - Data favorite disimpan ke collection `favorites` di Firebase Firestore.

8. Halaman Favorite
   - Menampilkan daftar favorite dari collection `favorites` secara real-time.
   - Data difilter berdasarkan user yang sedang login.

9. Halaman Notification
   - Menampilkan daftar feed pemberitahuan secara urut.

10. Halaman Profile
   - Menampilkan foto profil.
   - Menampilkan Nama Lengkap.
   - Menampilkan Email.
   - Menampilkan Akun Instagram.
   - Data berasal dari collection `users` di Firebase Firestore.
   - Tombol `Log Out` membersihkan session, sign-out Firebase, dan menghapus stack halaman ke Register.

## Struktur Folder

```text
spacenews_core/
├── assets/images/logo_spacenews.png
├── android/app/src/main/AndroidManifest.xml
├── firestore.rules
├── lib/
│   ├── constants/
│   │   ├── app_assets.dart
│   │   └── app_colors.dart
│   ├── models/
│   │   ├── app_user_model.dart
│   │   ├── article_model.dart
│   │   └── favorite_model.dart
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── forgot_password_screen.dart
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── favorite/favorite_screen.dart
│   │   ├── home/detail_screen.dart
│   │   ├── home/home_screen.dart
│   │   ├── notification/notification_screen.dart
│   │   ├── profile/profile_screen.dart
│   │   ├── main_navigation_screen.dart
│   │   ├── splash_screen.dart
│   │   └── welcome_screen.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── favorite_service.dart
│   │   ├── news_service.dart
│   │   ├── session_service.dart
│   │   └── user_service.dart
│   ├── widgets/
│   │   ├── app_logo.dart
│   │   ├── custom_text_field.dart
│   │   ├── empty_state.dart
│   │   ├── error_retry.dart
│   │   ├── news_card.dart
│   │   └── primary_button.dart
│   ├── firebase_options.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Package yang Dipakai

```yaml
firebase_core: ^4.10.0
firebase_auth: ^6.5.2
cloud_firestore: ^6.6.0
shared_preferences: ^2.5.5
http: ^1.6.0
cached_network_image: ^3.4.1
intl: ^0.20.2
flutter_lints: ^6.0.0
```

## Cara Menjalankan Project

### 1. Buat project Flutter kosong

Jalankan perintah berikut:

```bash
flutter create spacenews_core
cd spacenews_core
```

### 2. Salin isi folder dari ZIP ini

Timpa folder dan file berikut ke project Flutter yang baru dibuat:

```text
lib/
assets/
pubspec.yaml
analysis_options.yaml
firestore.rules
```

Untuk Android, pastikan file ini memiliki permission internet:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### 3. Install dependency

```bash
flutter pub get
```

### 4. Hubungkan ke Firebase

Install Firebase CLI dan FlutterFire CLI:

```bash
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Perintah `flutterfire configure` akan membuat file asli:

```text
lib/firebase_options.dart
```

File placeholder yang ada di project ini wajib diganti dengan hasil konfigurasi Firebase dari akun Anda.

### 5. Aktifkan Firebase Authentication

Di Firebase Console:

1. Masuk ke Authentication.
2. Pilih Sign-in method.
3. Aktifkan Email/Password.
4. Simpan.

### 6. Buat Firestore Database

Di Firebase Console:

1. Masuk ke Firestore Database.
2. Klik Create database.
3. Pilih mode production atau test sementara.
4. Buat database.
5. Masukkan rules dari file `firestore.rules`.

### 7. Jalankan aplikasi

```bash
flutter run
```

## Desain Database Firestore

### Collection `users`

Path:

```text
users/{uid}
```

Field:

```text
uid: string
name: string
email: string
instagram: string
photoUrl: string
createdAt: timestamp
updatedAt: timestamp
```

Contoh:

```json
{
  "uid": "abc123",
  "name": "Chelsea",
  "email": "chelsea@mail.com",
  "instagram": "@spacenews.core",
  "photoUrl": "https://...",
  "createdAt": "serverTimestamp",
  "updatedAt": "serverTimestamp"
}
```

### Collection `favorites`

Path:

```text
favorites/{uid_articleId}
```

Field:

```text
articleId: string
title: string
url: string
imageUrl: string
newsSite: string
summary: string
publishedAt: string
updatedAt: string
featured: boolean
userId: string
createdAt: timestamp
```

Contoh:

```json
{
  "articleId": "12345",
  "title": "NASA Updates Artemis Mission",
  "url": "https://...",
  "imageUrl": "https://...",
  "newsSite": "NASA Spaceflight",
  "summary": "Article summary...",
  "userId": "abc123",
  "createdAt": "serverTimestamp"
}
```

## Alur Aplikasi

```text
Splash Screen
   ↓
Cek Firebase User + SharedPreferences
   ↓
Jika belum login → Register Screen
Jika sudah login → Main Navigation
   ↓
Register/Login berhasil
   ↓
Welcome Page atau Home Page
   ↓
Home mengambil berita dari Spaceflight News API
   ↓
Klik artikel
   ↓
Detail Page
   ↓
Klik hati
   ↓
Simpan/hapus favorite di Firestore
   ↓
Favorite Page membaca data real-time
```

## Catatan Penting

- Logo di project ini adalah placeholder buatan sendiri agar aman dari plagiasi. Jika dosen meminta logo dari Freepik, Anda bisa mengganti file `assets/images/logo_spacenews.png` dengan gambar dari Freepik memakai keyword `E-COMMERCE` sesuai instruksi soal.
- Aplikasi tidak akan terkoneksi Firebase sebelum file `firebase_options.dart` diganti dengan hasil `flutterfire configure`.
- API berita yang digunakan ada di `lib/services/news_service.dart`.
- Collection Firestore yang dipakai sesuai soal, yaitu `favorites`.
- Data favorite tetap diberi field `userId` agar favorite milik setiap akun tidak tercampur.

## Perintah GitHub

```bash
git init
git add .
git commit -m "Initial commit SpaceNews Core"
git branch -M main
git remote add origin https://github.com/USERNAME/spacenews_core.git
git push -u origin main
```

Ganti `USERNAME` dengan username GitHub Anda.
