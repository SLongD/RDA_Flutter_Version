
// models/user_model.dart
import 'package:hive/hive.dart';



@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  String username;

  @HiveField(1)
  String? email;

  @HiveField(2)
  String? firstName;

  @HiveField(3)
  String? lastName;

  @HiveField(4)
  String? image;

  @HiveField(5)
  String? password;

  @HiveField(6)
  String? role;

  @HiveField(7)
  String id;

  UserModel({
    required this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.image,
    this.password,
    this.role,
    required this.id
  });
}

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    return UserModel(
      username: reader.readString(),
      email: reader.readString(),
      firstName: reader.readString(),
      lastName: reader.readString(),
      image: reader.readString(),
      password: reader.readString(),
      role: reader.readString(),
      id: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeString(obj.username);
    writer.writeString(obj.email ?? '');
    writer.writeString(obj.firstName ?? '');
    writer.writeString(obj.lastName ?? '');
    writer.writeString(obj.image ?? '');
    writer.writeString(obj.password ?? '');
    writer.writeString(obj.role ?? '');
    writer.writeString(obj.id);
  }
}