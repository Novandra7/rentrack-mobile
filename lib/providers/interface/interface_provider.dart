import 'package:flutter/widgets.dart';

abstract class InterfaceProvider with ChangeNotifier {
  List<dynamic> data = [];
  bool isLoading = false;
  String? errorMessage;
  String? userToken;

  Future<dynamic> fetchItems();

  Future<void> fetchData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      var result = await fetchItems();
      data = result is List ? result : [result];
    } catch (error) {
      errorMessage = 'Failed to fetch data: $error';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void initialize(String token) {
    if (userToken != token) {
      userToken = token;
      fetchData();
    }
  }
}
