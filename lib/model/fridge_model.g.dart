// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fridge_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FridgeModelAdapter extends TypeAdapter<FridgeModel> {
  @override
  final int typeId = 1;

  @override
  FridgeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FridgeModel(
      userEmail: fields[0] as String,
      ingredientName: fields[1] as String,
      icon: fields[2] as String,
      quantity: fields[3] as int,
      expiryDate: fields[4] as DateTime,
      category: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FridgeModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.userEmail)
      ..writeByte(1)
      ..write(obj.ingredientName)
      ..writeByte(2)
      ..write(obj.icon)
      ..writeByte(3)
      ..write(obj.quantity)
      ..writeByte(4)
      ..write(obj.expiryDate)
      ..writeByte(5)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FridgeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
