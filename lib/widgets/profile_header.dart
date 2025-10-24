// lib/widgets/profile_header.dart
import 'dart:io';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final String nama;
  final String? imagePath;

  const ProfileHeader({super.key, required this.nama, this.imagePath});

  @override
  Widget build(BuildContext context) {
    // Menampilkan gambar profil dari path lokal atau placeholder
    final ImageProvider? profileImage =
        imagePath != null && File(imagePath!).existsSync()
        ? FileImage(File(imagePath!))
        : null;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Background Image (Logo UIN)
        // BAGIAN INI YANG MEMBUAT LATAR BELAKANG GAMBAR GEDUNG UIN
        Container(
          height: 200, // Tinggi header
          decoration: const BoxDecoration(
            image: DecorationImage(
              // PASTIKAN NAMA FILE DAN EKSTENSI BENAR DI SINI!
              // Contoh: 'assets/logo_uin.jpg' jika nama file Anda logo_uin.jpg
              image: AssetImage('assets/uin.jpeg'),
              fit: BoxFit.cover, // Gambar akan mengisi seluruh area container
            ),
          ),
        ),
        // Overlay untuk membuat teks lebih jelas di atas gambar latar
        Container(
          height: 200,
          color: Colors.black.withOpacity(0.3), // Opacity 30% hitam
        ),
        // Foto Profil dan Nama Dosen
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 48,
                backgroundImage: profileImage,
                child: profileImage == null
                    ? Icon(Icons.person, size: 50, color: Colors.teal.shade700)
                    : null,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              nama,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    blurRadius: 3.0,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
