import 'package:rentrack/models/work_unit_model.dart';

class UserModel {
  final String id;
  String name;
  String username;
  String email;
  final WorkUnitModel? workUnit;
  final String token;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    this.workUnit,
    required this.token,
  });

  factory UserModel.fromJson(json, token) {
    return UserModel(
      id: json['id'].toString(),
      name: json['name'],
      username: json['username'],
      email: json['email'],
      workUnit: json['workunit'] != null
          ? WorkUnitModel.fromJson(json['workunit'])
          : null,
      token: token,
    );
  }
}
