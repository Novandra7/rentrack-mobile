import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:rentrack/constant/constants.dart';
import 'package:rentrack/models/user_model.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/services/fcm_services.dart';

class AuthService {
  static Future<UserModel> login(
    String username,
    String password,
    BuildContext context,
  ) async {
    final url = Uri.http(ApiConfig.baseUrl, 'api/V1/verify');
    final response = await http.post(
      url,
      body: {"username": username, "password": password},
    );

    if (response.statusCode == 200) {
      FcmServices fcmServices = FcmServices(
        notificationProvider: context.read<NotificationProvider>(),
      );
      final userData = jsonDecode(response.body)['data']['user'];
      final token = jsonDecode(response.body)['data']['token'];
      UserModel user = UserModel.fromJson(userData, token);
      fcmServices.setFcmToken(user.id, user.token);
      return user;
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error["message"]);
    }
  }
}
