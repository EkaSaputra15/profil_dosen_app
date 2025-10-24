// lib/main.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'models/dosen.dart';
// Ini meng-import DosenAdapter secara tidak langsung melalui 'part' di dosen.dart
import 'screens/daftar_dosen_screen.dart';
import 'screens/login_screen.dart'; // <--- TAMBAHKAN INI

void main() async {
  // Pastikan binding Flutter sudah diinisialisasi
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive
  final appDocumentDir = await getApplicationDocumentsDirectory();
  // Menggunakan Hive.initFlutter untuk inisialisasi di Flutter
  await Hive.initFlutter(appDocumentDir.path);

  // Daftarkan Adapter untuk Model Dosen
  // DosenAdapter() ada di file dosen.g.dart yang sudah digenerate
  Hive.registerAdapter(DosenAdapter());

  // Buka Box untuk penyimpanan data
  await Hive.openBox<Dosen>('dosenBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Menggunakan super.key (perbaikan warning)

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Profil Dosen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: AppBarTheme(
          color: Colors.teal.shade700,
          foregroundColor: Colors.white,
        ),
      ),
      // UBAH DI SINI: Ganti DaftarProfilDosenScreen() dengan LoginScreen()
      home: const LoginScreen(), // <--- APLIKASI DIMULAI DARI HALAMAN LOGIN
    );
  }
}
