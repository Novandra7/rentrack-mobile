import 'package:flutter/material.dart';
import 'package:rentrack/models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void logOut() {
    _user = null;
    notifyListeners();
  }

  void updateUser({String? name, String? username, String? email}) {
    if (_user != null) {
      if (name != null) _user!.name = name;
      if (username != null) _user!.username = username;
      if (email != null) _user!.email = email;

      notifyListeners();
    }
  }
}
