// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosen.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DosenAdapter extends TypeAdapter<Dosen> {
  @override
  final int typeId = 0;

  @override
  Dosen read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Dosen(
      namaLengkapGelar: fields[0] as String,
      nip: fields[1] as String,
      email: fields[2] as String,
      fakultasProgramStudi: fields[3] as String,
      kodeProdi: fields[4] as String,
      pathFotoProfil: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Dosen obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.namaLengkapGelar)
      ..writeByte(1)
      ..write(obj.nip)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.fakultasProgramStudi)
      ..writeByte(4)
      ..write(obj.kodeProdi)
      ..writeByte(5)
      ..write(obj.pathFotoProfil);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DosenAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
