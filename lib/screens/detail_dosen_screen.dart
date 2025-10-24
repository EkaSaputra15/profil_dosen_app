// lib/screens/detail_dosen_screen.dart
import 'package:flutter/material.dart';
import '../models/dosen.dart';
import '../widgets/profile_header.dart';

class DetailDosenScreen extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenScreen({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil Dosen'),
        backgroundColor: Colors.teal.shade700,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Bagian Header Profil
            ProfileHeader(
              nama: dosen.namaLengkapGelar,
              imagePath: dosen.pathFotoProfil,
            ),
            const SizedBox(height: 20),

            // Detail Data Dosen
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildDetailCard(
                    Icons.school,
                    'Fakultas / Program Studi',
                    dosen.fakultasProgramStudi,
                  ),
                  _buildDetailCard(Icons.code, 'Kode Prodi', dosen.kodeProdi),
                  _buildDetailCard(Icons.credit_card, 'NIP', dosen.nip),
                  _buildDetailCard(Icons.email, 'Email Kontak', dosen.email),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(IconData icon, String title, String subtitle) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.teal.shade700, size: 28),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
