// lib/screens/kelola_dosen_screen.dart
import 'dart:io'; // Pastikan ini ada
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/dosen.dart';
import 'tambah_dosen_screen.dart';
import 'edit_dosen_screen.dart';

class KelolaDosenScreen extends StatelessWidget {
  const KelolaDosenScreen({super.key});

  void _hapusDosen(BuildContext context, Dosen dosen) {
    // ... (Fungsi _hapusDosen tidak diubah)
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Yakin ingin menghapus ${dosen.namaLengkapGelar}?'),
        actions: <Widget>[
          TextButton(
            child: const Text('Batal'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
            onPressed: () {
              dosen.delete(); // Menghapus dari Hive
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Dosen berhasil dihapus!')),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Dosen'),
        backgroundColor: Colors.teal.shade700,
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Dosen>('dosenBox').listenable(),
        builder: (context, Box<Dosen> box, _) {
          final dosenList = box.values.toList();
          if (dosenList.isEmpty) {
            return const Center(
              child: Text('Tekan tombol + untuk menambah dosen.'),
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
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ), // Padding vertikal ditambah
                  // UBAH BAGIAN LEADING INI: UKURAN DIBESARKAN
                  leading: CircleAvatar(
                    radius: 30, // <--- DIBESARKAN: Dari 24 menjadi 30
                    backgroundColor: Colors.teal.shade100,
                    // Jika ada foto profil, gunakan FileImage
                    backgroundImage: hasProfilePic
                        ? FileImage(File(dosen.pathFotoProfil!))
                        : null,
                    child:
                        !hasProfilePic // Jika tidak ada foto, tampilkan ikon default
                        ? Icon(
                            Icons.person,
                            color: Colors.teal.shade700,
                            size: 30,
                          ) // Ukuran ikon disesuaikan
                        : null,
                  ),

                  // UBAH BAGIAN TITLE INI: FONT DIBESARKAN
                  title: Text(
                    dosen.namaLengkapGelar,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ), // <--- DIBESARKAN: Dari default 16 menjadi 18
                  ),

                  // UBAH BAGIAN SUBTITLE INI:
                  subtitle: Text(
                    dosen.fakultasProgramStudi,
                    style: TextStyle(fontSize: 14), // Sedikit diperbesar
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Tombol Edit
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditDosenScreen(dosen: dosen),
                            ),
                          );
                        },
                      ),
                      // Tombol Hapus
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _hapusDosen(context, dosen),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'addDosen',
        onPressed: () {
          // Tombol untuk menambah dosen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TambahDosenScreen()),
          );
        },
        backgroundColor: Colors.teal.shade700,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
