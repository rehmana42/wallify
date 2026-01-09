import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Userprovider with ChangeNotifier {
  String? _token;
  String? get token => _token;
  bool _loading = false;
  bool get loading => _loading;

  //set loading

  void setLoading(bool value) {
    _loading = value;
    // notifyListeners();
  }

  Userprovider() {
    getToken();
  }
  Future<void> setToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("token", token);
    _token = token;
    notifyListeners();
  }

  Future<void> getToken() async {
    final pref = await SharedPreferences.getInstance();
    _token = pref.getString("token");
    notifyListeners();
  }

  Future<void> clearToken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove("token");
    _token = null;
    notifyListeners();
  }
}
