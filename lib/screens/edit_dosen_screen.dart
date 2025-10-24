// lib/screens/edit_dosen_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../models/dosen.dart';

class EditDosenScreen extends StatefulWidget {
  final Dosen dosen;

  const EditDosenScreen({super.key, required this.dosen});

  @override
  State<EditDosenScreen> createState() => _EditDosenScreenState();
}

class _EditDosenScreenState extends State<EditDosenScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _nipController;
  late TextEditingController _emailController;
  late TextEditingController _fakultasController;
  late TextEditingController _kodeProdiController;
  String? _currentImagePath;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(
      text: widget.dosen.namaLengkapGelar,
    );
    _nipController = TextEditingController(text: widget.dosen.nip);
    _emailController = TextEditingController(text: widget.dosen.email);
    _fakultasController = TextEditingController(
      text: widget.dosen.fakultasProgramStudi,
    );
    _kodeProdiController = TextEditingController(text: widget.dosen.kodeProdi);
    _currentImagePath = widget.dosen.pathFotoProfil;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nipController.dispose();
    _emailController.dispose();
    _fakultasController.dispose();
    _kodeProdiController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = p.basename(pickedFile.path);
      final uniqueFileName =
          '${DateTime.now().millisecondsSinceEpoch}_$fileName';
      final localFile = await File(
        pickedFile.path,
      ).copy('${appDir.path}/$uniqueFileName');

      setState(() {
        _currentImagePath = localFile.path;
      });
    }
  }

  void _simpanPerubahan() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Perbarui objek dosen yang sudah ada
      widget.dosen.namaLengkapGelar = _namaController.text;
      widget.dosen.nip = _nipController.text;
      widget.dosen.email = _emailController.text;
      widget.dosen.fakultasProgramStudi = _fakultasController.text;
      widget.dosen.kodeProdi = _kodeProdiController.text;
      widget.dosen.pathFotoProfil = _currentImagePath;

      widget.dosen.save(); // Simpan perubahan ke Hive

      Navigator.pop(context);
      Navigator.pop(
        context,
      ); // Kembali dua kali (dari Edit ke Detail, lalu ke Kelola)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data dosen berhasil diperbarui!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Data Dosen'),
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
              controller: _namaController,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.credit_card,
              label: 'NIP',
              controller: _nipController,
              keyboardType: TextInputType.number,
              readOnly: true, // NIP biasanya tidak bisa diubah
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.email,
              label: 'Email (Contoh: nama@univ.ac.id)',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.location_city,
              label: 'Fakultas / Program Studi',
              controller: _fakultasController,
            ),
            const SizedBox(height: 15),

            _buildTextFormField(
              icon: Icons.code,
              label: 'Kode Prodi (Contoh: TI)',
              controller: _kodeProdiController,
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: _simpanPerubahan,
              icon: const Icon(Icons.save, color: Colors.white),
              label: const Text(
                'SIMPAN PERUBAHAN',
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
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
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
                _currentImagePath != null &&
                    File(_currentImagePath!).existsSync()
                ? FileImage(File(_currentImagePath!)) as ImageProvider
                : null,
            child:
                _currentImagePath == null ||
                    !File(_currentImagePath!).existsSync()
                ? Icon(Icons.person, size: 50, color: Colors.teal.shade700)
                : null,
          ),
          TextButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Ubah Foto Profil (Opsional)'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _currentImagePath = null;
              });
            },
            child: const Text(
              'Hapus Foto',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
