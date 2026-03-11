import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String email;

  @HiveField(2)
  String password;

  @HiveField(3)
  int level;

  @HiveField(4)
  String gelar;

  @HiveField(5)
  int xp;

  @HiveField(6)
  String? profileImagePath; // Field baru untuk simpan path foto dari galeri

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    this.level = 1,
    this.gelar = "Koki Amatir",
    this.xp = 0,
    this.profileImagePath,
  });
}