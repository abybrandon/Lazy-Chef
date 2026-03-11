import 'package:hive/hive.dart';

part 'fridge_model.g.dart';

@HiveType(typeId: 1) // TypeId 1 karena 0 udah dipakai User
class FridgeModel extends HiveObject {
  @HiveField(0)
  String userEmail; // Biar tahu ini punya siapa

  @HiveField(1)
  String ingredientName;

  @HiveField(2)
  String icon;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  DateTime expiryDate;

  @HiveField(5)
  String category;

  FridgeModel({
    required this.userEmail,
    required this.ingredientName,
    required this.icon,
    required this.quantity,
    required this.expiryDate,
    required this.category,
  });
}