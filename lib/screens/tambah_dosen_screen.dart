// lib/screens/tambah_dosen_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../models/dosen.dart';

class TambahDosenScreen extends StatefulWidget {
  const TambahDosenScreen({super.key});

  @override
  State<TambahDosenScreen> createState() => _TambahDosenScreenState();
}

class _TambahDosenScreenState extends State<TambahDosenScreen> {
  final _formKey = GlobalKey<FormState>();
  String _namaLengkapGelar = '';
  String _nip = '';
  String _email = '';
  String _fakultasProgramStudi = '';
  String _kodeProdi = '';
  String? _pickedImagePath;

  // Fungsi untuk memilih gambar
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Menyimpan file ke direktori aplikasi secara lokal (persistensi)
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = p.basename(pickedFile.path);
      final uniqueFileName =
          '${DateTime.now().millisecondsSinceEpoch}_$fileName';
      final localFile = await File(
        pickedFile.path,
      ).copy('${appDir.path}/$uniqueFileName');

      setState(() {
        _pickedImagePath = localFile.path;
      });
    }
  }

  void _simpanDosen() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newDosen = Dosen(
        namaLengkapGelar: _namaLengkapGelar,
        nip: _nip,
        email: _email,
        fakultasProgramStudi: _fakultasProgramStudi,
        kodeProdi: _kodeProdi,
        pathFotoProfil: _pickedImagePath,
      );

      // Menyimpan ke Hive Box
      Hive.box<Dosen>('dosenBox').add(newDosen);

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dosen baru berhasil ditambahkan!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Dosen Baru'),
        backgroundColor: Colors.teal.shade700,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildProfileImagePicker(),
            const SizedBox(height: 20),

            _buildTextFormField(
              icon: Icons.person,
              label: 'Nama Lengkap & Gelar (Contoh: Dr. Budi Santoso)',
              onSaved: (value) => _namaLengkapGelar = value!,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.credit_card,
              label: 'NIP',
              onSaved: (value) => _nip = value!,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.email,
              label: 'Email (Contoh: nama@univ.ac.id)',
              onSaved: (value) => _email = value!,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.location_city,
              label: 'Fakultas / Program Studi',
              onSaved: (value) => _fakultasProgramStudi = value!,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.code,
              label: 'Kode Prodi (Contoh: TI)',
              onSaved: (value) => _kodeProdi = value!,
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: _simpanDosen,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                'TAMBAH DOSEN',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade700,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required IconData icon,
    required String label,
    required FormFieldSetter<String> onSaved,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.teal.shade700),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.teal.shade700, width: 2),
        ),
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Kolom ini tidak boleh kosong';
        }
        return null;
      },
      onSaved: onSaved,
    );
  }

  Widget _buildProfileImagePicker() {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey.shade200,
            backgroundImage:
                _pickedImagePath != null && File(_pickedImagePath!).existsSync()
                ? FileImage(File(_pickedImagePath!)) as ImageProvider
                : null,
            child:
                _pickedImagePath == null ||
                    !File(_pickedImagePath!).existsSync()
                ? Icon(Icons.person, size: 50, color: Colors.teal.shade700)
                : null,
          ),
          TextButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Pilih Foto Profil (Opsional)'),
          ),
        ],
      ),
    );
  }
}
