import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rentrack/constant/constants.dart';
import 'package:rentrack/models/response_model.dart';

class ApiService {
  final String? token;

  ApiService({required this.token});

  static Uri buildUri(String endPoint) => Uri.http(ApiConfig.baseUrl, endPoint);

  Future<T> _getRequest<T>(String endpoint) async {
    var url = buildUri(endpoint);
    var response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      var responseBody = ResponseModel.fromJson(jsonDecode(response.body));
      return responseBody.data;
    } else {
      return Future.error(jsonDecode(response.body)['message']);
    }
  }

  static buildFileUrl(String fileName) {
    return Uri.http(
      ApiConfig.baseUrl,
      '/api/V1/filehub/attachment/$fileName',
    ).toString();
  }

  Future<dynamic> fetchVehicleActive() => _getRequest("api/V1/vehicle-active");

  Future<dynamic> fetchActiveRentalValue() =>
      _getRequest("api/V1/active-rental");

  Future<dynamic> fetchEndContractThisYear() =>
      _getRequest("api/V1/end-contract");

  Future<dynamic> fetchAverageDuration() =>
      _getRequest("api/V1/average-duration");

  Future<dynamic> fetchVehicleRent() => _getRequest("api/V1/rental-detail");

  Future<dynamic> fetchNotifications() =>
      _getRequest("api/V1/fetch-notifications");

  Future<void> setFcmToken(String id, String fcmToken) async {
    final url = buildUri('api/V1/set-token/$id');

    final response = await http.put(
      url,
      headers: {"Authorization": "Bearer $token"},
      body: {"fcm_token": fcmToken},
    );

    if (response.statusCode == 200) {
      print("Token berhasil dikirim: $fcmToken");
    } else {
      return Future.error(jsonDecode(response.body)['message']);
    }
  }

  Future<void> updateProfile(
    String id,
    String name,
    String username,
    String email,
    String workUnitId,
  ) async {
    final url = buildUri('api/V1/update-profile/$id');

    final response = await http.post(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
      body: {
        "name": name,
        "username": username,
        "email": email,
        "work_unit_id": workUnitId,
      },
    );

    if (response.statusCode == 200) {
      print("Profile berhasil diubah");
      print(jsonDecode(response.body)['data']);
    } else {
      return Future.error(jsonDecode(response.body)['message']);
    }
  }
}
