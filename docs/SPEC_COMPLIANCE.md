# Kesesuaian Project dengan Soal

| No | Ketentuan Soal | Implementasi di Project |
|---|---|---|
| 1 | Splash Screen delay 3 detik | `lib/screens/splash_screen.dart` memakai `Future.delayed(Duration(seconds: 3))` |
| 2 | Register: logo, nama, email, password, Daftar, link Login | `lib/screens/auth/register_screen.dart` |
| 3 | Forgot Password: email dan Send to email | `lib/screens/auth/forgot_password_screen.dart` |
| 4 | Login: logo, email, password, Forgot Password, Login | `lib/screens/auth/login_screen.dart` |
| 5 | Welcome Page dengan teks sambutan dan gambar internet | `lib/screens/welcome_screen.dart` |
| 6 | Home dengan BottomNavigationBar 4 menu | `lib/screens/main_navigation_screen.dart` |
| 7 | Home menampilkan Headline News dan kumpulan berita dinamis | `lib/screens/home/home_screen.dart` |
| 8 | Klik kartu berita menuju Detail Page membawa objek artikel | `HomeScreen._openDetail()` dan `DetailScreen(article: article)` |
| 9 | Detail menampilkan foto, judul, media, summary | `lib/screens/home/detail_screen.dart` |
| 10 | Icon hati menyimpan ID dan judul ke Firestore `favorites` | `lib/services/favorite_service.dart` |
| 11 | Favorite real-time dari Firestore | `lib/screens/favorite/favorite_screen.dart` memakai `StreamBuilder` |
| 12 | Notification feed urut | `lib/screens/notification/notification_screen.dart` |
| 13 | Profile data user aktif dari Firestore | `lib/screens/profile/profile_screen.dart` dan `lib/services/user_service.dart` |
| 14 | Log Out hapus session dan kembali ke Daftar | `ProfileScreen._logout()` |
| 15 | API Spaceflight News API limit 20 | `lib/services/news_service.dart` |
