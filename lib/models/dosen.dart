// lib/models/dosen.dart
import 'package:hive/hive.dart';

part 'dosen.g.dart'; // <--- GARIS KRITIS 1: Harus ada!

@HiveType(typeId: 0) // <--- GARIS KRITIS 2: Harus ada!
class Dosen extends HiveObject {
  @HiveField(0)
  late String namaLengkapGelar;

  @HiveField(1)
  late String nip;

  @HiveField(2)
  late String email;

  @HiveField(3)
  late String fakultasProgramStudi;

  @HiveField(4)
  late String kodeProdi;

  @HiveField(5)
  late String? pathFotoProfil;

  Dosen({
    required this.namaLengkapGelar,
    required this.nip,
    required this.email,
    required this.fakultasProgramStudi,
    required this.kodeProdi,
    this.pathFotoProfil,
  });
}
