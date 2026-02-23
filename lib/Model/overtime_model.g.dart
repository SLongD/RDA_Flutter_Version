// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OvertimeModelAdapter extends TypeAdapter<OvertimeModel> {
  @override
  final int typeId = 3;

  @override
  OvertimeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OvertimeModel(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String,
      requestDate: fields[3] as String,
      status: fields[4] as String,
      startTime: fields[6] as String,
      endTime: fields[7] as String,
      duration: fields[8] as String,
      user: fields[9] as UserModel?,
      createdAt: fields[10] as String,
      updatedAt: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OvertimeModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.requestDate)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.requestTime)
      ..writeByte(6)
      ..write(obj.startTime)
      ..writeByte(7)
      ..write(obj.endTime)
      ..writeByte(8)
      ..write(obj.duration)
      ..writeByte(9)
      ..write(obj.user)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OvertimeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
