// lib/screens/daftar_dosen_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/dosen.dart';
import 'detail_dosen_screen.dart';
import 'kelola_dosen_screen.dart';
import 'login_screen.dart'; // <--- IMPORT BARU UNTUK LOGIN SCREEN

class DaftarProfilDosenScreen extends StatelessWidget {
  const DaftarProfilDosenScreen({super.key});

  // Fungsi untuk kembali ke halaman Login/Logout
  void _logout(BuildContext context) {
    // Navigasi ke halaman Login dan menghapus semua rute sebelumnya
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Profil Dosen'),
        backgroundColor: Colors.teal.shade700,
        // ==========================================================
        // TAMBAHKAN TOMBOL LOGOUT/KEMBALI KE LOGIN DI APP BAR
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), // Ikon Logout
            color: Colors.white,
            onPressed: () => _logout(context),
            tooltip: 'Kembali ke Login',
          ),
          const SizedBox(width: 8), // Sedikit ruang di kanan
        ],
        // ==========================================================
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Dosen>('dosenBox').listenable(),
        builder: (context, Box<Dosen> box, _) {
          final dosenList = box.values.toList();

          if (dosenList.isEmpty) {
            return const Center(
              child: Text('Belum ada data dosen. Silakan kelola data.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: dosenList.length,
            itemBuilder: (context, index) {
              final dosen = dosenList[index];

              final bool hasProfilePic =
                  dosen.pathFotoProfil != null &&
                  File(dosen.pathFotoProfil!).existsSync();

              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  // 2. Padding vertikal diperbesar untuk memberi ruang
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),

                  // 1. CircleAvatar diperbesar
                  leading: CircleAvatar(
                    radius: 30, // <--- UKURAN FOTO DIBESARKAN
                    backgroundColor: Colors.teal.shade100,
                    backgroundImage: hasProfilePic
                        ? FileImage(File(dosen.pathFotoProfil!))
                        : null,
                    child: !hasProfilePic
                        ? Icon(
                            Icons.person,
                            color: Colors.teal.shade700,
                            size: 30,
                          ) // Ukuran ikon disesuaikan
                        : null,
                  ),

                  // 3. Font Title diperbesar
                  title: Text(
                    dosen.namaLengkapGelar,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ), // <--- FONT DIBESARKAN
                  ),

                  // 4. Font Subtitle sedikit diperbesar
                  subtitle: Text(
                    dosen.fakultasProgramStudi,
                    style: TextStyle(fontSize: 14),
                  ),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailDosenScreen(dosen: dosen),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const KelolaDosenScreen()),
          );
        },
        label: const Text(
          'Kelola Data Dosen',
          style: TextStyle(color: Colors.white),
        ),
        icon: const Icon(Icons.people, color: Colors.white),
        backgroundColor: Colors.teal.shade700,
      ),
    );
  }
}
