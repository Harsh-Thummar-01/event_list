import 'dart:convert';

import 'package:event_list_task/features/auth/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDbHelper {
  factory LocalDbHelper() {
    return _localDbHelper;
  }

  LocalDbHelper._internal();

  static final LocalDbHelper _localDbHelper = LocalDbHelper._internal();

  SharedPreferences? _prefs;

  Future<void> init() async => _prefs = await SharedPreferences.getInstance();

  SharedPreferences get localDB => _prefs!;

  set user(UserModel? value) {
    if (value == null) {
      _prefs?.remove('user');
    } else {
      _prefs?.setString('user', jsonEncode(value.toJson()));
    }
  }

  UserModel? get user {
    final jsonString = _prefs?.getString('user');

    if (jsonString == null || jsonString.isEmpty) {
      return null;
    }

    return UserModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
  }

  void clearUserData() {
    _prefs?.remove('user');
  }
}
