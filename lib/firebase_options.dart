// File ini hanya placeholder agar struktur project lengkap.
// Jalankan `flutterfire configure` lalu ganti file ini dengan hasil konfigurasi Firebase asli.
// Dokumentasi resmi: https://firebase.google.com/docs/flutter/setup

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError('Platform belum dikonfigurasi untuk Firebase.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAcAZ8trw-uTf6BPTrD906ZUjkKfhFG_gI',
    appId: '1:488445688170:web:f77364d8d56c33c43e0d13',
    messagingSenderId: '488445688170',
    projectId: 'praktikum-pab-remidi',
    authDomain: 'praktikum-pab-remidi.firebaseapp.com',
    storageBucket: 'praktikum-pab-remidi.firebasestorage.app',
    measurementId: 'G-X5ZSFRZL8K',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB3h_qmvNU0ONUv5jKASmQwMQBLgFDGTcw',
    appId: '1:488445688170:android:bcdbbe6b63f1c9ff3e0d13',
    messagingSenderId: '488445688170',
    projectId: 'praktikum-pab-remidi',
    storageBucket: 'praktikum-pab-remidi.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDit0fvHk8_dRONCvnx_I6u0H5I58IEYPw',
    appId: '1:488445688170:ios:bf0a7c1c14944c2b3e0d13',
    messagingSenderId: '488445688170',
    projectId: 'praktikum-pab-remidi',
    storageBucket: 'praktikum-pab-remidi.firebasestorage.app',
    iosBundleId: 'com.example.praktikumPabRemidi',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDit0fvHk8_dRONCvnx_I6u0H5I58IEYPw',
    appId: '1:488445688170:ios:bf0a7c1c14944c2b3e0d13',
    messagingSenderId: '488445688170',
    projectId: 'praktikum-pab-remidi',
    storageBucket: 'praktikum-pab-remidi.firebasestorage.app',
    iosBundleId: 'com.example.praktikumPabRemidi',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAcAZ8trw-uTf6BPTrD906ZUjkKfhFG_gI',
    appId: '1:488445688170:web:f506edcaa334bb503e0d13',
    messagingSenderId: '488445688170',
    projectId: 'praktikum-pab-remidi',
    authDomain: 'praktikum-pab-remidi.firebaseapp.com',
    storageBucket: 'praktikum-pab-remidi.firebasestorage.app',
    measurementId: 'G-S6HHJSJH7P',
  );
}
