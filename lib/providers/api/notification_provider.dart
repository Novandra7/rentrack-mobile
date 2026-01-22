import 'dart:convert';
import 'package:rentrack/constant/constants.dart';
import 'package:rentrack/models/notification_model.dart';
import 'package:rentrack/providers/interface/interface_provider.dart';
import 'package:rentrack/services/api_service.dart';
import 'package:http/http.dart' as http;

class NotificationProvider extends InterfaceProvider {
  @override
  Future<dynamic> fetchItems() async {
    try {
      final value = await ApiService(token: userToken!).fetchNotifications();
      // return value;
      return value
          .map<NotificationModel>((item) => NotificationModel.fromJson(item))
          .toList();
    } catch (error) {
      errorMessage = error.toString();
      return [];
    }
  }

  addData(NotificationModel item) {
    data.add(item);
    notifyListeners();
  }

  removeData(String id) {
    data.removeWhere((element) => element.id == id);
    deletedData(id);
    notifyListeners();
  }

  deletedData(String id) async {
    final url = Uri.http(ApiConfig.baseUrl, 'api/V1/delete-notification');
    final response = await http.post(url, body: {"id": id});
    if (response.statusCode != 200)
      return Future.error(jsonDecode(response.body));
  }
}
